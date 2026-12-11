class SignupParams {
  final String birthDate;
  final String businessDomain;
  final String companyName;
  final String email;
  final String fullName;
  final String industry;
  final List<String> interests;
  final String jobTitle;
  final String password;
  final String phoneNumber;

  SignupParams({
    required this.birthDate,
    required this.businessDomain,
    required this.companyName,
    required this.email,
    required this.fullName,
    required this.industry,
    required this.interests,
    required this.jobTitle,
    required this.password,
    required this.phoneNumber,
  });


  Map<String, dynamic> toJson() {
    return {
      'birthDate': birthDate,
      'businessDomain': businessDomain,
      'companyName': companyName,
      'email': email,
      'fullName': fullName,
      'industry': industry,
      'interests': interests,
      'jobTitle': jobTitle,
      'password': password,
      'phoneNumber': phoneNumber,
    };
  }

  SignupParams copyWith({
    List<String>? interests,
    String? birthDate,
    String? businessDomain,
    String? companyName,
    String? email,
    String? fullName,
    String? industry,
    String? jobTitle,
    String? password,
    String? phoneNumber,
  }) {
    return SignupParams(
      birthDate: birthDate ?? this.birthDate,
      businessDomain: businessDomain ?? this.businessDomain,
      companyName: companyName ?? this.companyName,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      industry: industry ?? this.industry,
      interests: interests ?? this.interests,
      jobTitle: jobTitle ?? this.jobTitle,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
