class ActivateAssistantRequestModel {
  final String email;
  final String otpCode;
  final String deviceId;
  final String deviceInfo;

  const ActivateAssistantRequestModel({
    required this.email,
    required this.otpCode,
    required this.deviceId,
    required this.deviceInfo,
  });

  Map<String, Object?> toJson() => {
    'email': email,
    'otpCode': otpCode,
    'deviceId': deviceId,
    'deviceInfo': deviceInfo,
  };
}

class GoogleSignInRequestModel {
  final String idToken;
  final String deviceId;
  final String deviceInfo;

  const GoogleSignInRequestModel({
    required this.idToken,
    required this.deviceId,
    required this.deviceInfo,
  });

  Map<String, Object?> toJson() => {
    'idToken': idToken,
    'deviceId': deviceId,
    'deviceInfo': deviceInfo,
  };
}
