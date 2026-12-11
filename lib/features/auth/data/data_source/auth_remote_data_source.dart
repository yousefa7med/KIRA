import 'package:dio/dio.dart';
import 'package:kira/core/network/api_endpoints.dart';
import 'package:kira/core/network/google_sign_in_service/google_sign_in_service.dart';
import 'package:kira/features/auth/data/models/paramaters/login_params.dart';
import 'package:kira/features/auth/data/models/paramaters/reset_password_params.dart';
import 'package:kira/features/auth/data/models/paramaters/signup_params.dart';
import 'package:kira/features/auth/data/models/paramaters/validate_otp_params.dart';
import 'package:kira/features/auth/data/models/response/google_login_response.dart';
import 'package:kira/features/auth/data/models/response/otp_request_response.dart';
import 'package:kira/features/auth/data/models/response/login_response.dart';

abstract class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<LoginResponse> login(LoginParams params);
  Future<String> signup(SignupParams params);
  Future<OtpRequestResponse> requestChangePasswordOTP(String email);
  Future<OtpRequestResponse> resendOtp(String email);
  Future<String> validateOtp(ValidateOtpParams param);
  Future<bool> resetPassword(ResetPasswordParams params);
  Future<GoogleLoginResponse> loginWithGoogle();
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

  @override
  Future<String> signup(SignupParams params) async {
    print(params.toJson());
    final response = await dio.post(
      ApiEndpoints.register,
      data: params.toJson(),
    );
    return response.data;
  }

  @override
  Future<OtpRequestResponse> requestChangePasswordOTP(String email) async {
    final response = await dio.post(
      ApiEndpoints.forgetPassword,
      data: {"email": email},
    );

    return OtpRequestResponse.fromJson(response.data);
  }

  @override
  Future<OtpRequestResponse> resendOtp(String email) async {
    final response = await dio.post(
      ApiEndpoints.resendOTP,
      data: {"email": email},
    );
    return OtpRequestResponse.fromJson(response.data);
  }

  @override
  Future<String> validateOtp(ValidateOtpParams param) async {
    final response = await dio.post(
      ApiEndpoints.validateOTP,
      data: param.toJson(),
    );
    return response.data;
  }

  @override
  Future<bool> resetPassword(ResetPasswordParams params) async {
    final response = await dio.post(
      ApiEndpoints.resetPassword,
      data: params.toJson(),
    );
    return response.data;
  }

  @override
  Future<GoogleLoginResponse> loginWithGoogle() async {
    final idToken = await GoogleAuthService().getIdToken();

    if (idToken == null) {
      // throw GoogleSignInCancelledException();
    }

    final response = await dio.post(
      ApiEndpoints.googleSignIn, // عدّل حسب الباك اند
      data: {"idToken": idToken},
    );

    return GoogleLoginResponse.fromJson(response.data);
  }
}
