import '../../domain/entities/password_reset_challenge.dart';
import '../../domain/entities/password_reset_token.dart';

class EmailActionRequestModel {
  const EmailActionRequestModel(this.email);

  final String email;

  Map<String, Object?> toJson() => {'email': email};
}

class VerifyResetOtpRequestModel {
  const VerifyResetOtpRequestModel({
    required this.email,
    required this.otpCode,
  });

  final String email;
  final String otpCode;

  Map<String, Object?> toJson() => {'email': email, 'otpCode': otpCode};
}

class ResetPasswordRequestModel {
  const ResetPasswordRequestModel({
    required this.email,
    required this.resetToken,
    required this.newPassword,
  });

  final String email;
  final String resetToken;
  final String newPassword;

  Map<String, Object?> toJson() => {
    'email': email,
    'resetToken': resetToken,
    'newPassword': newPassword,
  };
}

class ChangePasswordRequestModel {
  const ChangePasswordRequestModel({
    required this.currentPassword,
    required this.newPassword,
  });

  final String currentPassword;
  final String newPassword;

  Map<String, Object?> toJson() => {
    'currentPassword': currentPassword,
    'newPassword': newPassword,
  };
}

class NewPasswordRequestModel {
  const NewPasswordRequestModel(this.newPassword);

  final String newPassword;

  Map<String, Object?> toJson() => {'newPassword': newPassword};
}

class PasswordResetChallengeModel {
  const PasswordResetChallengeModel({
    required this.expiresInSeconds,
    required this.resendAvailableInSeconds,
  });

  final int expiresInSeconds;
  final int resendAvailableInSeconds;

  factory PasswordResetChallengeModel.fromJson(Map<String, Object?> json) {
    final expiresInSeconds = json['expiresInSeconds'];
    final resendAvailableInSeconds = json['resendAvailableInSeconds'];
    if (expiresInSeconds is! int ||
        expiresInSeconds < 0 ||
        resendAvailableInSeconds is! int ||
        resendAvailableInSeconds < 0) {
      throw const FormatException('Invalid password reset challenge.');
    }
    return PasswordResetChallengeModel(
      expiresInSeconds: expiresInSeconds,
      resendAvailableInSeconds: resendAvailableInSeconds,
    );
  }

  PasswordResetChallenge toEntity() => PasswordResetChallenge(
    expiresInSeconds: expiresInSeconds,
    resendAvailableInSeconds: resendAvailableInSeconds,
  );
}

class PasswordResetTokenModel {
  const PasswordResetTokenModel({
    required this.resetToken,
    required this.expiresInSeconds,
  });

  final String resetToken;
  final int expiresInSeconds;

  factory PasswordResetTokenModel.fromJson(Map<String, Object?> json) {
    final resetToken = json['resetToken'];
    final expiresInSeconds = json['expiresInSeconds'];
    if (resetToken is! String ||
        resetToken.isEmpty ||
        resetToken.length > 128 ||
        expiresInSeconds is! int ||
        expiresInSeconds < 0) {
      throw const FormatException('Invalid password reset token.');
    }
    return PasswordResetTokenModel(
      resetToken: resetToken,
      expiresInSeconds: expiresInSeconds,
    );
  }

  PasswordResetToken toEntity() =>
      PasswordResetToken(value: resetToken, expiresInSeconds: expiresInSeconds);
}
