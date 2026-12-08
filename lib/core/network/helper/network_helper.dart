import 'package:dio/dio.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/utils/result.dart';

abstract class NetworkHelper {
  static Future<bool> isConnected() async {
    return await InternetConnection().hasInternetAccess;
  }

  static Failure dioExceptionMapper(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure(
          'تعذر الاتصال بالسيرفر، تحقق من اتصال الإنترنت',
        );

      case DioExceptionType.badResponse:
        return _mapStatusCode(exception.response);

      case DioExceptionType.cancel:
        return const ApiFailure('تم إلغاء الطلب');

      case DioExceptionType.badCertificate:
        return const NetworkFailure('تعذر إنشاء اتصال آمن بالسيرفر');

      default:
        return const ApiFailure('حدث خطأ غير متوقع');
    }
  }

  static Failure _mapStatusCode(Response? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;

    final detail = _extractMessage(data);

    switch (statusCode) {
      case 400:
        return AuthorizationFailure(detail ?? 'البيانات المدخلة غير صحيحة');

      case 401:
        return AuthorizationFailure(
          detail ?? 'البريد أو كلمة المرور غير صحيحة',
        );

      case 404:
        return ApiFailure(detail ?? 'البيانات المطلوبة غير موجودة');

      case 409:
        return AuthorizationFailure(detail ?? 'البيانات مسجلة بالفعل');

      case 423:
        return AuthorizationFailure(
          detail ?? 'الحساب مغلق مؤقتًا، حاول لاحقًا',
        );

      case 429:
        return AuthorizationFailure(
          detail ?? 'محاولات كثيرة، حاول مرة أخرى لاحقًا',
        );

      case 500:
        return ServerFailure(detail ?? 'حدث خطأ في السيرفر، حاول لاحقًا');

      case 502:
        return ServerFailure(detail ?? 'حدث خطأ في السيرفر، حاول لاحقًا');

      case 503:
        return ServerFailure(detail ?? 'حدث خطأ في السيرفر، حاول لاحقًا');

      case 504:
        return ServerFailure(detail ?? 'حدث خطأ في السيرفر، حاول لاحقًا');

      default:
        return ApiFailure(detail ?? 'حدث خطأ غير متوقع');
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return null;

    // ProblemDetails detail
    final detail = data['detail'];

    if (detail is String && detail.isNotEmpty) {
      return detail;
    }

    // ProblemDetails title
    final title = data['title'];

    if (title is String && title.isNotEmpty) {
      return title;
    }

    // Custom errors array
    final errors = data['errors'];

    if (errors is List && errors.isNotEmpty) {
      final firstError = errors.first;

      if (firstError is Map<String, dynamic>) {
        final description = firstError['description'];

        if (description is String && description.isNotEmpty) {
          return description;
        }
      }
    }

    return null;
  }

  // static Future<Result<T>> remoteFirstExecution<T>({
  //   required Future<T> Function() remoteCall,
  //   required Future<T> Function() localCall,
  //   Future<void> Function(T data)? onRemoteSuccess,
  // }) async {
  //   Future<Result<T>> getLocalData() async {
  //     try {
  //       return Success(await localCall());
  //     } catch (e) {
  //       return const Error(ApiFailure('لا توجد بيانات محفوظة متاحة'));
  //     }
  //   }

  //   try {
  //     if (!await isConnected()) {
  //       final localResult = await getLocalData();
  //       if (localResult is List) {
  //         if ((localResult as List).isEmpty) {
  //           const NetworkFailure(
  //             'تعذر الاتصال بالسيرفر، تحقق من اتصال الإنترنت',
  //           );
  //         }
  //         return localResult;
  //       } else {
  //         return localResult;
  //       }
  //     }

  //     try {
  //       final data = await remoteCall();

  //       if (onRemoteSuccess != null) {
  //         try {
  //           await onRemoteSuccess(data);
  //         } catch (_) {}
  //       }

  //       return Success(data);
  //     } on DioException catch (e) {
  //       final failure = dioExceptionMapper(e);
  //       switch (failure) {
  //         case ServerFailure() || NetworkFailure():
  //           return await getLocalData();

  //         case ApiFailure() || AuthorizationFailure():
  //           return Error(failure);
  //       }
  //     }
  //   } catch (e) {
  //     return const Error(ApiFailure('حدث خطأ غير متوقع'));
  //   }
  // }
}
