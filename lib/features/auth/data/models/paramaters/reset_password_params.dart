class ResetPasswordParams {
  final String confirmPassword;
  final String email;
  final String newPassword;
  final String resetToken;

  ResetPasswordParams({
    required this.confirmPassword,
    required this.email,
    required this.newPassword,
    required this.resetToken,
  });

  factory ResetPasswordParams.fromJson(Map<String, dynamic> json) {
    return ResetPasswordParams(
      confirmPassword: json['confirmPassword'],
      email: json['email'],
      newPassword: json['newPassword'],
      resetToken: json['resetToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'confirmPassword': confirmPassword,
      'email': email,
      'newPassword': newPassword,
      'resetToken': resetToken,
    };
  }

  ResetPasswordParams copyWith({
    String? confirmPassword,
    String? email,
    String? newPassword,
    String? resetToken,
  }) {
    return ResetPasswordParams(
      confirmPassword: confirmPassword ?? this.confirmPassword,
      email: email ?? this.email,
      newPassword: newPassword ?? this.newPassword,
      resetToken: resetToken ?? this.resetToken,
    );
  }
}
