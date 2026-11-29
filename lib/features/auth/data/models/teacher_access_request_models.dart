import '../../domain/entities/teacher_access_request.dart';

class SubmitTeacherRequestModel {
  const SubmitTeacherRequestModel({
    required this.fullName,
    required this.email,
    required this.subject,
    this.note,
  });

  final String fullName;
  final String email;
  final String subject;
  final String? note;

  Map<String, Object?> toJson() => {
    'fullName': fullName,
    'email': email,
    'subject': subject,
    if (note != null && note!.trim().isNotEmpty) 'note': note!.trim(),
  };
}

class VerifyTeacherRequestModel {
  const VerifyTeacherRequestModel({required this.email, required this.otpCode});

  final String email;
  final String otpCode;

  Map<String, Object?> toJson() => {'email': email, 'otpCode': otpCode};
}

class TeacherRequestTokenModel {
  const TeacherRequestTokenModel(this.token);

  final String token;

  Map<String, Object?> toJson() => {'token': token};
}

class RejectTeacherRequestModel extends TeacherRequestTokenModel {
  const RejectTeacherRequestModel(super.token, {this.reason});

  final String? reason;

  @override
  Map<String, Object?> toJson() => {
    ...super.toJson(),
    if (reason != null && reason!.trim().isNotEmpty) 'reason': reason!.trim(),
  };
}

class TeacherRequestOtpChallengeModel {
  const TeacherRequestOtpChallengeModel(this.challenge);

  final TeacherRequestOtpChallenge challenge;

  factory TeacherRequestOtpChallengeModel.fromJson(Map<String, Object?> json) {
    final email = json['email'];
    final expires = json['expiresInSeconds'];
    final resend = json['resendAvailableInSeconds'];
    if (email is! String || expires is! int || resend is! int) {
      throw const FormatException('Invalid teacher request OTP response.');
    }
    return TeacherRequestOtpChallengeModel(
      TeacherRequestOtpChallenge(
        email: email,
        expiresInSeconds: expires,
        resendAvailableInSeconds: resend,
      ),
    );
  }
}

class TeacherRequestCredentialModel {
  const TeacherRequestCredentialModel(this.credential);

  final TeacherRequestCredential credential;

  factory TeacherRequestCredentialModel.fromJson(Map<String, Object?> json) {
    final token = json['token'];
    final expiresAt = json['expiresAtUtc'];
    if (token is! String || expiresAt is! String) {
      throw const FormatException('Invalid teacher request QR response.');
    }
    final parsedDate = DateTime.tryParse(expiresAt);
    if (token.isEmpty || parsedDate == null) {
      throw const FormatException('Invalid teacher request QR response.');
    }
    return TeacherRequestCredentialModel(
      TeacherRequestCredential(
        token: token,
        expiresAtUtc: parsedDate.toUtc(),
      ),
    );
  }
}

class TeacherRequestStatusModel {
  const TeacherRequestStatusModel(this.status);

  final TeacherRequestStatus status;

  factory TeacherRequestStatusModel.fromJson(Map<String, Object?> json) {
    final rawStatus = json['status'];
    final expiresAt = json['expiresAtUtc'];
    final note = json['decisionNote'];
    if (rawStatus is! String ||
        expiresAt is! String ||
        (note != null && note is! String)) {
      throw const FormatException('Invalid teacher request status response.');
    }
    final parsedStatus = switch (rawStatus.toLowerCase()) {
      'pending' => TeacherAccessRequestStatus.pending,
      'approved' => TeacherAccessRequestStatus.approved,
      'rejected' => TeacherAccessRequestStatus.rejected,
      'expired' => TeacherAccessRequestStatus.expired,
      _ => throw const FormatException('Unknown teacher request status.'),
    };
    final parsedDate = DateTime.tryParse(expiresAt);
    if (parsedDate == null) {
      throw const FormatException('Invalid teacher request expiration.');
    }
    return TeacherRequestStatusModel(
      TeacherRequestStatus(
        status: parsedStatus,
        expiresAtUtc: parsedDate.toUtc(),
        decisionNote: note as String?,
      ),
    );
  }
}

class TeacherRequestPreviewModel {
  const TeacherRequestPreviewModel(this.preview);

  final TeacherRequestPreview preview;

  factory TeacherRequestPreviewModel.fromJson(Map<String, Object?> json) {
    final fullName = json['fullName'];
    final email = json['email'];
    final subject = json['subject'];
    final note = json['note'];
    final expiresAt = json['expiresAtUtc'];
    if (fullName is! String ||
        email is! String ||
        subject is! String ||
        expiresAt is! String ||
        (note != null && note is! String)) {
      throw const FormatException('Invalid teacher request preview response.');
    }
    final parsedDate = DateTime.tryParse(expiresAt);
    if (parsedDate == null) {
      throw const FormatException('Invalid teacher request expiration.');
    }
    return TeacherRequestPreviewModel(
      TeacherRequestPreview(
        fullName: fullName,
        email: email,
        subject: subject,
        note: note as String?,
        expiresAtUtc: parsedDate.toUtc(),
      ),
    );
  }
}

class TeacherRequestApprovalModel {
  const TeacherRequestApprovalModel(this.approval);

  final TeacherRequestApproval approval;

  factory TeacherRequestApprovalModel.fromJson(Map<String, Object?> json) {
    final fullName = json['fullName'];
    final email = json['email'];
    final isActivated = json['isActivated'];
    if (fullName is! String || email is! String || isActivated is! bool) {
      throw const FormatException('Invalid teacher approval response.');
    }
    return TeacherRequestApprovalModel(
      TeacherRequestApproval(
        fullName: fullName,
        email: email,
        isActivated: isActivated,
      ),
    );
  }
}
