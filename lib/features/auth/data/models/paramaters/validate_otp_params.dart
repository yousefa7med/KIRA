class ValidateOtpParams {
  final String code;
  final String email;

  ValidateOtpParams({required this.code, required this.email});

  factory ValidateOtpParams.fromJson(Map<String, dynamic> json) {
    return ValidateOtpParams(code: json['code'], email: json['email']);
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'email': email};
  }

  ValidateOtpParams copyWith({String? code, String? email}) {
    return ValidateOtpParams(
      code: code ?? this.code,
      email: email ?? this.email,
    );
  }
}
