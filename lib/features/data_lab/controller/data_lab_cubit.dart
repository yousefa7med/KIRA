import 'dart:async';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/data_lab/data/models/time_line_step.dart';
import 'package:kira/features/data_lab/data/models/upload_data_param.dart';
import 'package:kira/features/data_lab/repository/data_lab_repository.dart';

part 'data_lab_state.dart';

class DataLabCubit extends Cubit<DataLabState> {
  final DataLabRepository _repository;

  DataLabCubit({required this._repository}) : super(DataLabInitial());
  PlatformFile? file;
  PlatformFile? logo;

  UploadDataParam? params;
  StreamSubscription<Result<TimelineStep>>? _progressSubscription;

  Future<String?> pickFile() async {
    file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls', 'csv'],
    );
    if (file == null) {
      emit(FilePickingError(msg: "خطأ في تحديد الملف"));
      return null;
    }
    final fileSize = file!.lengthSync() ?? await file!.length();
    if (fileSize! > 20 * 1024 * 1024) {
      emit(FilePickingError(msg: "حجم الملف بحجم اقصي 10 mb"));
      file = null;
      return null;
    }

    return file!.name.split("/").last;
  }

  Future<String?> pickCompanyLogo() async {
    file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp', 'svg'],
    );

    if (logo == null) {
      emit(FilePickingError(msg: "لم يتم تحديد صورة"));
      return null;
    }

    final fileSize = await logo!.length();

    if (fileSize! > 5 * 1024 * 1024) {
      emit(FilePickingError(msg: "الحد الأقصى لحجم الصورة 5 MB"));
      logo = null;
      return null;
    }

    return logo!.path;
  }

  Future<bool> chooseKpisAndLogo() async {
    final multipartFile = MultipartFile.fromBytes(await logo!.readAsBytes());
    final formData = FormData.fromMap({"file": multipartFile, "kpis": params});
    final result = await _repository.chooseKpisAndLogo(formData);

    switch (result) {
      case Success<bool>():
        return result.data;

      case Error<bool>():
        emit(DataUploadingError(msg: result.failure.message));
        return false;
    }
  }

  Future<bool> uploadData() async {
    final multipartFile = MultipartFile.fromBytes(await file!.readAsBytes());
    final formData = FormData.fromMap({"file": multipartFile, "param": params});
    final result = await _repository.uploadData(formData);

    switch (result) {
      case Success<bool>():
        return result.data;

      case Error<bool>():
        emit(DataUploadingError(msg: result.failure.message));
        return false;
    }
  }

  void startTrackingAIProgress(String jobID) {
    _progressSubscription?.cancel();

    _progressSubscription = _repository
        .getAIProgress(jobID)
        .listen(
          (result) {
            switch (result) {
              case Success<TimelineStep>():
                if (state is AiTimeLineUpdated) {
                  emit(
                    AiTimeLineUpdated(
                      timeLineList: [
                        ...((state as AiTimeLineUpdated).timeLineList),
                        result.data,
                      ],
                    ),
                  );
                } else if (state is AiTimeLineError) {
                  emit(
                    AiTimeLineUpdated(
                      timeLineList: [
                        ...((state as AiTimeLineError).timeLineList),
                        result.data,
                      ],
                    ),
                  );
                }
              case Error<TimelineStep>():
                emit(
                  AiTimeLineError(
                    timeLineList: ((state as AiTimeLineError).timeLineList),
                    errMsg: result.failure.message,
                  ),
                );
            }
          },
          onDone: () {
            _progressSubscription?.cancel();
            emit(AiProgressDone());
          },
        );
  }

  @override
  Future<void> close() {
    _progressSubscription?.cancel();
    return super.close();
  }
}
