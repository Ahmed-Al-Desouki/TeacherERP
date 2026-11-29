class VerifyOtpRequestModel {
  final String email;
  final String otpCode;

  VerifyOtpRequestModel({required this.email, required this.otpCode});

  Map<String, Object?> toJson() => {'email': email, 'otpCode': otpCode};
}
