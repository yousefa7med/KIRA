class ResetPasswordOtpArguments {
  final String newPassword;
  // final String email;
  final int remainingSeconds;

  ResetPasswordOtpArguments({
    required this.newPassword,
    this.remainingSeconds = 0,
    // required this.email,
  });
}
