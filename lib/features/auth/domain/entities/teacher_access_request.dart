enum TeacherAccessRequestStatus { pending, approved, rejected, expired }

class TeacherRequestOtpChallenge {
  const TeacherRequestOtpChallenge({
    required this.email,
    required this.expiresInSeconds,
    required this.resendAvailableInSeconds,
  });

  final String email;
  final int expiresInSeconds;
  final int resendAvailableInSeconds;
}

class TeacherRequestCredential {
  const TeacherRequestCredential({
    required this.token,
    required this.expiresAtUtc,
  });

  final String token;
  final DateTime expiresAtUtc;
}

class TeacherRequestStatus {
  const TeacherRequestStatus({
    required this.status,
    required this.expiresAtUtc,
    this.decisionNote,
  });

  final TeacherAccessRequestStatus status;
  final DateTime expiresAtUtc;
  final String? decisionNote;
}

class TeacherRequestPreview {
  const TeacherRequestPreview({
    required this.fullName,
    required this.email,
    required this.subject,
    required this.expiresAtUtc,
    this.note,
  });

  final String fullName;
  final String email;
  final String subject;
  final String? note;
  final DateTime expiresAtUtc;
}

class TeacherRequestApproval {
  const TeacherRequestApproval({
    required this.fullName,
    required this.email,
    required this.isActivated,
  });

  final String fullName;
  final String email;
  final bool isActivated;
}
