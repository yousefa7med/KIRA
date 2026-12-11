import 'package:dio/dio.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/config/arguments/reset_password_otp_arguments.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/helper/network_helper.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/auth/data/data_source/auth_local_data_source.dart';
import 'package:kira/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:kira/features/auth/data/models/login_params.dart';
import 'package:kira/features/auth/data/models/login_response.dart';
import 'package:kira/features/auth/data/models/signup_params.dart';

abstract class AuthRepository {
  Future<Result<LoginResponse>> login(LoginParams params);
  Future<Result<Map<String, dynamic>>> signup(SignupParams user);
  Future<Result<SendOtpArguments>> requestChangePasswordOTP(String email);
  Future<Result<int>> resendOtp(String email);
  Future<Result<void>> refreshToken();
  Future<Result<String>> verifyOtp(String email, String otpCode);

  // Future<Result<Map<String, dynamic>>> loginWithGoogle();
  // Future<Result<Map<String, dynamic>>> registerWithGoogle();
}

class AuthRepositoryImp implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImp({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<Result<LoginResponse>> login(LoginParams params) async {
    try {
      final response = await remoteDataSource.login(params);
      await localDataSource.saveTokens(
        accessToken: response.acccessToken,
        refreshToken: response.refreshToken,
      );
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<Map<String, dynamic>>> signup(SignupParams params) async {
    try {
      final response = await remoteDataSource.signup(params);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<SendOtpArguments>> requestChangePasswordOTP(
    String email,
  ) async {
    try {
      final response = await remoteDataSource.requestChangePasswordOTP(email);
      return Success(SendOtpArguments(email: email, remainingSeconds: 15));
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<String>> verifyOtp(String email, String otpCode) async {
    try {
      final response = await remoteDataSource.validateOtp(email, otpCode);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<int>> resendOtp(String email) async {
    try {
      final response = await remoteDataSource.resendOtp(email);
      return Success(response["retryAfterSeconds"] as int);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<int>> refreshToken() async {
    final refreshToken = await localDataSource.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      const Error(
        //! UnAuthenticatedFailure
        AuthorizationFailure(
          "انتهت صلاحية جلسة تسجيل الدخول، من فضلك سجّل الدخول مرة أخرى للمتابعة",
        ),
      );
    }
    try {
      final response = await remoteDataSource.refreshToken(refreshToken!);
      await localDataSource.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      return const Success(1);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await localDataSource.clearTokens();
      }
      return Error(NetworkHelper.dioExceptionMapper(e));
    }
  }
}
