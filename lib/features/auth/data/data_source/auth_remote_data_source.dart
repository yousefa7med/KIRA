import 'package:dio/dio.dart';
import 'package:kira/core/network/api_endpoints.dart';
import 'package:kira/features/auth/data/models/login_params.dart';
import 'package:kira/features/auth/data/models/login_response.dart';
import 'package:kira/features/auth/data/models/refresh_token_response.dart';
import 'package:kira/features/auth/data/models/signup_params.dart';

abstract class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<LoginResponse> login(LoginParams params);
  Future<RefreshTokenResponse> refreshToken(String refreshToken);
  Future<Map<String, dynamic>> signup(SignupParams user);
  Future<Map<String, dynamic>> requestChangePasswordOTP(String email);
  Future<Map<String, dynamic>> resendOtp(String email);
  // Future<Map<String, dynamic>> changePassword(String email);
  Future<String> validateOtp(String email, String otpCode);

  //   Future<Map<String, dynamic>> loginWithGoogle();
  //   Future<Map<String, dynamic>> registerWithGoogle();
}

class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  @override
  final Dio dio;

  AuthRemoteDataSourceImp({required this.dio});

  @override
  Future<LoginResponse> login(LoginParams params) async {
    final jsonResponse = await dio.post(
      ApiEndpoints.login,
      data: params.toJson(),
    );
    final response = LoginResponse.fromJson(jsonResponse.data);

    return response;
  }

  // @override
  //   Future<Map<String, dynamic>> loginWithGoogle() async {}

  // @override
  //  Future<Map<String, dynamic>> registerWithGoogle()async {}

  @override
  Future<Map<String, dynamic>> signup(SignupParams params) async {
    final response = await dio.post(
      ApiEndpoints.register,
      data: params.toJson(),
    );
    return response.data;
  }

  @override
  Future<String> validateOtp(String email, String otpCode) async {
    final response = await dio.post(
      ApiEndpoints.validateOTP,
      data: {"email": email, "code": otpCode},
    );
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> requestChangePasswordOTP(String email) async {
    final response = await dio.post(
      ApiEndpoints.forgetPassword,
      data: {"email": email},
    );

    return response.data;
  }

  // @override
  // Future<Map<String, dynamic>> changePassword(String email) {
  //   final response=await dio.post(ApiEndpoints.resetPassword);

  // }

  @override
  Future<Map<String, dynamic>> resendOtp(String email) async {
    final response = await dio.post(
      ApiEndpoints.resendOTP,
      data: {"email": email},
    );
    return response.data;
  }

  @override
  Future<RefreshTokenResponse> refreshToken(String refreshToken) async {
    final response = await dio.post(
      ApiEndpoints.refreshToken,
      data: {"refreshToken": refreshToken},
    );
    return RefreshTokenResponse.fromJson(response.data);
  }
}
