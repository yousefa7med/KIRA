
class ResetPasswordOtpArguments {
  final String email;
  final int remainingSeconds;

  ResetPasswordOtpArguments({this.remainingSeconds = 60, required this.email});
}
