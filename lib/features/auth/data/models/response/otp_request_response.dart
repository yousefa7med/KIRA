class OtpRequestResponse {
  final int retryAfterSeconds;
  final bool sent;

  OtpRequestResponse({required this.retryAfterSeconds, required this.sent});

  factory OtpRequestResponse.fromJson(Map<String, dynamic> json) {
    return OtpRequestResponse(
      retryAfterSeconds: json['retryAfterSeconds'],
      sent: json['sent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'retryAfterSeconds': retryAfterSeconds, 'sent': sent};
  }

  OtpRequestResponse copyWith({bool? sent, int? retryAfterSeconds}) {
    return OtpRequestResponse(
      retryAfterSeconds: retryAfterSeconds ?? this.retryAfterSeconds,
      sent: sent ?? this.sent,
    );
  }
}
