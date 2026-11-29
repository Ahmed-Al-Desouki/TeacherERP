class LoginRequestModel {
  final String email;
  final String password;
  final String deviceId;
  final String deviceInfo;

  LoginRequestModel({
    required this.email,
    required this.password,
    required this.deviceId,
    this.deviceInfo = 'Mobile App',
  });

  Map<String, Object?> toJson() => {
    'email': email,
    'password': password,
    'deviceId': deviceId,
    'deviceInfo': deviceInfo,
  };
}

class LoginResponseModel {
  final String accessToken;
  final String refreshToken;
  final String expiryDate;
  final bool requiresProfileCompletion;
  final bool requiresPasswordSetup;
  final String timeZoneId;

  LoginResponseModel({
    required this.accessToken,
    required this.refreshToken,
    required this.expiryDate,
    required this.requiresProfileCompletion,
    required this.requiresPasswordSetup,
    required this.timeZoneId,
  });

  factory LoginResponseModel.fromJson(Map<String, Object?> json) {
    String requiredString(String key) {
      final value = json[key];
      if (value is String && value.isNotEmpty) return value;
      throw FormatException('Missing or invalid $key.');
    }

    bool boolOrFalse(String key) {
      final value = json[key];
      if (value == null) return false;
      if (value is bool) return value;
      throw FormatException('Invalid $key.');
    }

    return LoginResponseModel(
      accessToken: requiredString('accessToken'),
      refreshToken: requiredString('refreshToken'),
      expiryDate: requiredString('expiryDate'),
      requiresProfileCompletion: boolOrFalse('requiresProfileCompletion'),
      requiresPasswordSetup: boolOrFalse('requiresPasswordSetup'),
      timeZoneId: json['timeZoneId'] is String
          ? json['timeZoneId']! as String
          : 'UTC',
    );
  }
}
