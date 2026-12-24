
class GoogleLoginResponse {
  final String name;
  factory GoogleLoginResponse.fromJson(Map<String,dynamic> json) => GoogleLoginResponse(name: "");

  GoogleLoginResponse({required this.name});
}
