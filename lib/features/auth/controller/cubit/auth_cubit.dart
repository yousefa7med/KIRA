import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/network/utils/result.dart';
import 'package:kira/features/auth/data/models/paramaters/login_params.dart';
import 'package:kira/features/auth/data/models/paramaters/signup_params.dart';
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

  Future<SendOtpArguments?> requestChangePasswordOTP(String email) async {
    emit(AuthActionState(activeAction: AuthAction.changePassword));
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

  Future<bool> validateOtp(String email, String otpCode) async {
    emit(state.copyWith(activeAction: AuthAction.vetifyOtp));

    final result = await _authRepository.verifyOtp(email, otpCode);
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

  Future<bool> signinWithGoogle() async {
    emit(state.copyWith(activeAction: AuthAction.googleLogin));

    await Future.delayed(const Duration(seconds: 2), () {});
    emit(state.copyWith(activeAction: AuthAction.idle));

    return true;
  }

  Future<int?> resendOtp(String email) async {
    emit(state.copyWith(activeAction: AuthAction.resendOtp));
    final result = await _authRepository.resendOtp(email);
    switch (result) {
      case Success<int>():
        emit(AuthActionState(activeAction: AuthAction.idle));
        return result.data;
      case Error<int>():
        emit(AuthActionState(activeAction: AuthAction.idle));
    }
    return null;
  }
}
