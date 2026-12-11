import 'package:dio/dio.dart';

import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/network/helper/network_helper.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/auth/data/data_source/auth_local_data_source.dart';
import 'package:kira/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:kira/features/auth/data/models/paramaters/login_params.dart';
import 'package:kira/features/auth/data/models/paramaters/reset_password_params.dart';
import 'package:kira/features/auth/data/models/paramaters/signup_params.dart';
import 'package:kira/features/auth/data/models/paramaters/validate_otp_params.dart';
import 'package:kira/features/auth/data/models/response/google_login_response.dart';
import 'package:kira/features/auth/data/models/response/login_response.dart';
import 'package:kira/features/auth/data/models/response/otp_request_response.dart';

abstract class AuthRepository {
  Future<Result<LoginResponse>> login(LoginParams params);
  Future<Result<String>> signup(SignupParams params);
  Future<Result<OtpRequestResponse>> requestChangePasswordOTP(String email);
  Future<Result<OtpRequestResponse>> resendOtp(String email);
  Future<Result<String>> validateOtp(ValidateOtpParams param);
  Future<Result<bool>> resetPassword(ResetPasswordParams params);
  Future<Result<GoogleLoginResponse>> loginWithGoogle();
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
  Future<Result<String>> signup(SignupParams params) async {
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
  Future<Result<OtpRequestResponse>> requestChangePasswordOTP(
    String email,
  ) async {
    try {
      final response = await remoteDataSource.requestChangePasswordOTP(email);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<OtpRequestResponse>> resendOtp(String email) async {
    try {
      final response = await remoteDataSource.resendOtp(email);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<String>> validateOtp(ValidateOtpParams param) async {
    try {
      final response = await remoteDataSource.validateOtp(param);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<bool>> resetPassword(ResetPasswordParams params) async {
    try {
      final response = await remoteDataSource.resetPassword(params);
      return Success(response);
    } on DioException catch (e) {
      return Error(NetworkHelper.dioExceptionMapper(e));
    } catch (e) {
      return const Error(ApiFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Result<GoogleLoginResponse>> loginWithGoogle() {
    // TODO: implement loginWithGoogle
    throw UnimplementedError();
  }
}
