import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/home/data/models/report_details.dart';
import 'package:kira/features/home/repository/home_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this._homeRepo}) : super(HomeCubitInitial());

  final HomeRepository _homeRepo;

  Future<void> getReportDetails(String userId) async {
    emit(ReportDetailsLoading());
    final result = await _homeRepo.getReportDetails(userId);
    switch (result) {
      case Success():
        emit(ReportDetailsSuccess(reports: result.data));
      case Error():
        switch (result.failure) {
          case ServerFailure() || NetworkFailure():
            emit(HomeConnectionError(failure: result.failure));

          case ApiFailure() || AuthorizationFailure():
            emit(ReportDetailsErrorMsg(msg: result.failure.message));
        }
    }
  }
}
