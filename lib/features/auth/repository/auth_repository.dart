import 'package:dio/dio.dart';
import 'package:kira/core/config/arguments/reset_password_otp_arguments.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/helper/network_helper.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:kira/features/auth/data/models/login_params.dart';
import 'package:kira/features/auth/data/models/signup_params.dart';

abstract class AuthRepository {
  Future<Result<Map<String, dynamic>>> login(LoginParams params);
  Future<Result<Map<String, dynamic>>> signup(SignupParams user);
  Future<Result<SendOtpArguments>> requestChangePasswordOTP(String email);
  Future<Result<int>> resendOtp(String email);
  Future<Result<String>> verifyOtp(String email, String otpCode);

  // Future<Result<Map<String, dynamic>>> loginWithGoogle();
  // Future<Result<Map<String, dynamic>>> registerWithGoogle();
}

class AuthRepositoryImp implements AuthRepository {
  final AuthRemoteDataSource dataSource;

  AuthRepositoryImp({required this.dataSource});
  @override
  Future<Result<Map<String, dynamic>>> login(LoginParams params) async {
    try {
      final response = await dataSource.login(params);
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
      final response = await dataSource.signup(params);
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
      final response = await dataSource.requestChangePasswordOTP(email);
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
      final response = await dataSource.validateOtp(email, otpCode);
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
      final response = await dataSource.resendOtp(email);
      return Success(response["retryAfterSeconds"] as int);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }
}
