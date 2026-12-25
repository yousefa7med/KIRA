import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/data_lab/data/models/upload_data_param.dart';
import 'package:kira/features/data_lab/repository/data_lab_repository.dart';

part 'data_lab_state.dart';

class DataLabCubit extends Cubit<DataLabState> {
  final DataLabRepository _repository;

  DataLabCubit({required this._repository}) : super(DataLabInitial());
  PlatformFile? file;
  UploadDataParam? params;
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

    emit(FilePickingSuccess());
    log(file!.path ?? "ddfd");
    return file!.name.split("/").last;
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
}
