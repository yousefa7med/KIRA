class LoginParams {
  final String email;
  final String password;
  final bool rememberMe;

  LoginParams({
    required this.email,
    required this.password,
    required this.rememberMe,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "rememberMe": rememberMe,
  };
}
