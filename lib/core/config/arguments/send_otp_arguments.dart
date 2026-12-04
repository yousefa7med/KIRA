class SendOtpArguments {
  final String email;
  final int remainingSeconds;

  SendOtpArguments({this.remainingSeconds = 60, required this.email});
}