import 'package:dio/dio.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/helper/network_helper.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/home/data/data_source/home_local_data_source.dart';
import 'package:kira/features/home/data/data_source/home_remote_data_source.dart';
import 'package:kira/features/home/data/models/report_details.dart';

abstract class HomeRepository {
  Future<Result<List<ReportDetails>>> getReportDetails(String userId);
}

class HomeRepositoryImp implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImp({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<List<ReportDetails>>> getReportDetails(String userId) async {
    Future<Result<List<ReportDetails>>> getLocalData({Failure? failure}) async {
      final localResult = await localDataSource.getReportDetails(userId);
      if (localResult.isEmpty) {
        return Error(
          failure ??
              const NetworkFailure(
                'تعذر الاتصال بالسيرفر، تحقق من اتصال الإنترنت',
              ),
        );
      } else {
        return Success(localResult);
      }
    }

    if (!await NetworkHelper.isConnected()) {
      return await getLocalData();
    }
    try {
      final result = await remoteDataSource.getReportDetails(userId);
      try {
        localDataSource.updateCache(result);
      } catch (_) {}

      return Success(result);
    } on DioException catch (e) {
      final failure = NetworkHelper.dioExceptionMapper(e);
      switch (failure) {
        case ServerFailure() || NetworkFailure():
          return await getLocalData(failure: failure);

        case ApiFailure() || AuthorizationFailure():
          return Error(failure);
      }
    }
  }
}
