import 'package:dio/dio.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/helper/network_helper.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/data_lab/data/data_source/data_lab_data_source.dart';

class DataLabRepository {
  final DataLabDataSource _dataSource;

  DataLabRepository({required this._dataSource});

  Future<Result<bool>> uploadData(FormData formData) async {
    try {
      final result = await _dataSource.uploadData(formData);
      return Success(result == result);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }
}
