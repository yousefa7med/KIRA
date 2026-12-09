class LoginResponse {
  final String? acccessToken;
  final String? fullName;
  final bool? isProfileComplete;
  final String? phoneNumber;
  final String? refreshToken;
  final String? userId;

  LoginResponse({
    this.acccessToken,
    this.fullName,
    this.isProfileComplete,
    this.phoneNumber,
    this.refreshToken,
    this.userId,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      acccessToken: json['acccessToken'],
      fullName: json['fullName'],
      isProfileComplete: json['isProfileComplete'],
      phoneNumber: json['phoneNumber'],
      refreshToken: json['refreshToken'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'acccessToken': acccessToken,
      'fullName': fullName,
      'isProfileComplete': isProfileComplete,
      'phoneNumber': phoneNumber,
      'refreshToken': refreshToken,
      'userId': userId,
    };
  }
}
