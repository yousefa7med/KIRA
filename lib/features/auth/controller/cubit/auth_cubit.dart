import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/auth/data/models/paramaters/login_params.dart';
import 'package:kira/features/auth/data/models/paramaters/reset_password_params.dart';
import 'package:kira/features/auth/data/models/paramaters/signup_params.dart';
import 'package:kira/features/auth/data/models/paramaters/validate_otp_params.dart';
import 'package:kira/features/auth/data/models/response/otp_request_response.dart';
import 'package:kira/features/auth/repository/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit({required this._authRepository}) : super(AuthInitial());
  late SignupParams? signupParams;
  Future<bool> login(LoginParams params) async {
    emit(AuthActionState(activeAction: AuthAction.login));
    final result = await _authRepository.login(params);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return true;
      case Error():
        emit(
          AuthFailure(
            activeAction: AuthAction.idle,
            message: result.failure.message,
          ),
        );
        return false;
    }
  }

  Future<bool> signup() async {
    emit(AuthActionState(activeAction: AuthAction.signup));
    final result = await _authRepository.signup(signupParams!);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return true;

      case Error():
        emit(
          AuthFailure(
            activeAction: AuthAction.idle,
            message: result.failure.message,
          ),
        );
        return false;
    }
  }

  Future<OtpRequestResponse?> requestChangePasswordOTP(String email) async {
    emit(AuthActionState(activeAction: AuthAction.requestOtp));
    final result = await _authRepository.requestChangePasswordOTP(email);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return result.data;
      case Error():
        emit(
          AuthFailure(
            activeAction: AuthAction.idle,
            message: result.failure.message,
          ),
        );
        return null;
    }
  }

  Future<OtpRequestResponse?> resendOtp(String email) async {
    emit(state.copyWith(activeAction: AuthAction.resendOtp));
    final result = await _authRepository.resendOtp(email);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return result.data;
      case Error():
        emit(AuthActionState(activeAction: AuthAction.idle));
    }
    return null;
  }

  Future<String?> validateOtp(ValidateOtpParams param) async {
    emit(state.copyWith(activeAction: AuthAction.validateOtp));

    final result = await _authRepository.validateOtp(param);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return result.data;
      case Error():
        emit(
          AuthFailure(
            activeAction: AuthAction.idle,
            message: result.failure.message,
          ),
        );
        return null;
    }
  }

  Future<bool> resetPassword(ResetPasswordParams params) async {
    emit(state.copyWith(activeAction: AuthAction.resetPassword));

    final result = await _authRepository.resetPassword(params);
    switch (result) {
      case Success():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return result.data;
      case Error():
        emit(
          AuthFailure(
            activeAction: AuthAction.idle,
            message: result.failure.message,
          ),
        );
        return false;
    }
  }

  Future<bool> signinWithGoogle() async {
    emit(state.copyWith(activeAction: AuthAction.googleLogin));

    await Future.delayed(const Duration(seconds: 2), () {});
    emit(state.copyWith(activeAction: AuthAction.idle));

    return true;
  }
}
