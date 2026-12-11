class RefreshTokenResponse {
  final String accessToken;
  final String refreshToken;
  final String userId;

  RefreshTokenResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
  });

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponse(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'userId': userId,
    };
  }
}
