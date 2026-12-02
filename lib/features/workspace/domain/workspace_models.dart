typedef JsonMap = Map<String, Object?>;

JsonMap requireJsonMap(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a JSON object.');
}

String requiredString(JsonMap json, String key) {
  final value = json[key];
  if (value is String) return value;
  throw FormatException('Missing string field: $key');
}

int requiredInt(JsonMap json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing integer field: $key');
}

double requiredDouble(JsonMap json, String key) {
  final value = json[key];
  if (value is num) return value.toDouble();
  throw FormatException('Missing numeric field: $key');
}

class TeacherWorkspace {
  const TeacherWorkspace({
    required this.id,
    required this.name,
    required this.role,
    required this.membershipStatus,
    required this.status,
  });

  final String id;
  final String name;
  final String role;
  final String membershipStatus;
  final String status;

  factory TeacherWorkspace.fromJson(JsonMap json) => TeacherWorkspace(
    id: requiredString(json, 'id'),
    name: requiredString(json, 'name'),
    role: requiredString(json, 'role'),
    membershipStatus: requiredString(json, 'membershipStatus'),
    status: requiredString(json, 'status'),
  );
}

class CenterWorkspace {
  const CenterWorkspace({
    required this.id,
    required this.name,
    required this.address,
    required this.geofenceRadiusMeters,
    required this.isOwner,
  });

  final String id;
  final String name;
  final String? address;
  final int geofenceRadiusMeters;
  final bool isOwner;

  factory CenterWorkspace.fromJson(JsonMap json) {
    final radius = json['geofenceRadiusMeters'];
    final isOwner = json['isOwner'];
    if (radius is! int || isOwner is! bool) {
      throw const FormatException('Invalid center workspace fields.');
    }
    final address = json['address'];
    return CenterWorkspace(
      id: requiredString(json, 'id'),
      name: requiredString(json, 'name'),
      address: address is String ? address : null,
      geofenceRadiusMeters: radius,
      isOwner: isOwner,
    );
  }
}

class TeacherWorkspaceSettings {
  const TeacherWorkspaceSettings({
    required this.isListedInSearch,
    required this.autoApproveJoinRequests,
    required this.autoApproveGroupAdminChanges,
  });

  final bool isListedInSearch;
  final bool autoApproveJoinRequests;
  final bool autoApproveGroupAdminChanges;

  factory TeacherWorkspaceSettings.fromJson(JsonMap json) =>
      TeacherWorkspaceSettings(
        isListedInSearch: _requiredBool(json, 'isListedInSearch'),
        autoApproveJoinRequests: _requiredBool(json, 'autoApproveJoinRequests'),
        autoApproveGroupAdminChanges: _requiredBool(
          json,
          'autoApproveGroupAdminChanges',
        ),
      );

  JsonMap toJson() => {
    'isListedInSearch': isListedInSearch,
    'autoApproveJoinRequests': autoApproveJoinRequests,
    'autoApproveGroupAdminChanges': autoApproveGroupAdminChanges,
  };
}

class TeacherWorkspaceProfile {
  const TeacherWorkspaceProfile({required this.name, this.subject});

  final String name;
  final String? subject;

  factory TeacherWorkspaceProfile.fromJson(JsonMap json) =>
      TeacherWorkspaceProfile(
        name: requiredString(json, 'name'),
        subject: json['subject'] is String ? json['subject']! as String : null,
      );

  JsonMap toJson() => {'name': name, 'subject': subject};
}

class AssistantTeamMember {
  const AssistantTeamMember({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.status,
    required this.hasFinancialDelegation,
    required this.isActivated,
    required this.joinedAt,
    required this.centerIds,
  });

  final String userId;
  final String fullName;
  final String email;
  final String status;
  final bool hasFinancialDelegation;
  final bool isActivated;
  final DateTime joinedAt;
  final List<String> centerIds;

  bool get isSuspended => status.toLowerCase() == 'suspended';

  factory AssistantTeamMember.fromJson(JsonMap json) {
    final status = requiredString(json, 'status');
    if (status != 'Active' && status != 'Suspended') {
      throw const FormatException('Invalid assistant status.');
    }
    final rawCenterIds = json['centerIds'];
    final centerIds = <String>[];
    if (rawCenterIds != null) {
      if (rawCenterIds is! List<Object?>) {
        throw const FormatException('Invalid assistant center assignments.');
      }
      for (final rawCenterId in rawCenterIds) {
        if (rawCenterId is! String) {
          throw const FormatException('Invalid assistant center assignment.');
        }
        centerIds.add(rawCenterId);
      }
    }
    return AssistantTeamMember(
      userId: requiredString(json, 'userId'),
      fullName: requiredString(json, 'fullName'),
      email: requiredString(json, 'email'),
      status: status,
      hasFinancialDelegation: _requiredBool(json, 'hasFinancialDelegation'),
      isActivated: _requiredBool(json, 'isActivated'),
      joinedAt: _requiredDateTime(json, 'joinedAt'),
      centerIds: List.unmodifiable(centerIds),
    );
  }
}

class AssistantCreationResult {
  const AssistantCreationResult({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.isActivated,
    required this.isExistingAccount,
  });

  final String userId;
  final String fullName;
  final String email;
  final bool isActivated;
  final bool isExistingAccount;

  factory AssistantCreationResult.fromJson(JsonMap json) =>
      AssistantCreationResult(
        userId: requiredString(json, 'userId'),
        fullName: requiredString(json, 'fullName'),
        email: requiredString(json, 'email'),
        isActivated: _requiredBool(json, 'isActivated'),
        isExistingAccount: _requiredBool(json, 'isExistingAccount'),
      );
}

enum AttendanceMode {
  staticGlobalQr('StaticGlobalQR'),
  dynamicScreenQr('DynamicScreenQR'),
  adminOnly('AdminOnly');

  const AttendanceMode(this.wireValue);
  final String wireValue;

  static AttendanceMode fromWire(String value) {
    for (final mode in AttendanceMode.values) {
      if (mode.wireValue == value) return mode;
    }
    throw FormatException('Unknown attendance mode: $value');
  }
}

class TeacherAttendanceSettings {
  const TeacherAttendanceSettings({
    required this.teacherId,
    required this.mode,
    required this.rejectMockLocations,
    required this.autoRegisterOnScan,
    required this.staticCode,
    required this.autoApproveGroupAdminScans,
  });

  final String teacherId;
  final AttendanceMode mode;
  final bool rejectMockLocations;
  final bool autoRegisterOnScan;
  final String? staticCode;
  final bool autoApproveGroupAdminScans;

  factory TeacherAttendanceSettings.fromJson(JsonMap json) {
    final code = json['staticCode'];
    if (code != null && code is! String) {
      throw const FormatException('Invalid static attendance code.');
    }
    return TeacherAttendanceSettings(
      teacherId: requiredString(json, 'teacherId'),
      mode: AttendanceMode.fromWire(requiredString(json, 'mode')),
      rejectMockLocations: _requiredBool(json, 'rejectMockLocations'),
      autoRegisterOnScan: _requiredBool(json, 'autoRegisterOnScan'),
      staticCode: code as String?,
      autoApproveGroupAdminScans: _requiredBool(
        json,
        'autoApproveGroupAdminScans',
      ),
    );
  }

  JsonMap toUpdateJson() => {
    'mode': mode.wireValue,
    'rejectMockLocations': rejectMockLocations,
    'autoRegisterOnScan': autoRegisterOnScan,
    'autoApproveGroupAdminScans': autoApproveGroupAdminScans,
  };
}

bool _requiredBool(JsonMap json, String key) {
  final value = json[key];
  if (value is bool) return value;
  throw FormatException('Missing boolean field: $key');
}

DateTime _requiredDateTime(JsonMap json, String key) {
  final value = json[key];
  if (value is! String) throw FormatException('Missing timestamp field: $key');
  final parsed = DateTime.tryParse(value);
  if (parsed == null) throw FormatException('Invalid timestamp field: $key');
  return parsed.toUtc();
}

class UpcomingSession {
  const UpcomingSession({
    required this.sessionId,
    required this.groupId,
    required this.groupName,
    required this.startTimeUtc,
    required this.endTimeUtc,
  });

  final String sessionId;
  final String groupId;
  final String groupName;
  final DateTime startTimeUtc;
  final DateTime endTimeUtc;

  factory UpcomingSession.fromJson(JsonMap json) => UpcomingSession(
    sessionId: requiredString(json, 'sessionId'),
    groupId: requiredString(json, 'groupId'),
    groupName: requiredString(json, 'groupName'),
    startTimeUtc: DateTime.parse(requiredString(json, 'startTimeUtc')),
    endTimeUtc: DateTime.parse(requiredString(json, 'endTimeUtc')),
  );
}

class RoleDashboard {
  const RoleDashboard({
    required this.metrics,
    required this.collectedAmount,
    required this.pendingPaymentAmount,
    required this.outstandingDebtCount,
    required this.outstandingDebtAmount,
    required this.outstandingCommissionAmount,
    required this.upcomingSessions,
    this.periodYear,
    this.periodMonth,
    this.generatedAt,
  });

  final Map<String, double> metrics;
  final double collectedAmount;
  final double pendingPaymentAmount;
  final int outstandingDebtCount;
  final double outstandingDebtAmount;
  final double outstandingCommissionAmount;
  final List<UpcomingSession> upcomingSessions;
  final int? periodYear;
  final int? periodMonth;
  final DateTime? generatedAt;

  factory RoleDashboard.teacher(JsonMap json) {
    final sessions = json['upcomingSessions'];
    if (sessions is! List<Object?>) {
      throw const FormatException('Invalid upcoming sessions.');
    }
    return RoleDashboard(
      periodYear: requiredInt(json, 'periodYear'),
      periodMonth: requiredInt(json, 'periodMonth'),
      generatedAt: DateTime.parse(requiredString(json, 'generatedAtUtc')),
      metrics: {
        'activeGroups': requiredInt(json, 'activeGroups').toDouble(),
        'activeStudents': requiredInt(json, 'activeStudents').toDouble(),
        'sessionsToday': requiredInt(json, 'sessionsToday').toDouble(),
        'pendingEnrollmentRequests': requiredInt(
          json,
          'pendingEnrollmentRequests',
        ).toDouble(),
        'pendingPaymentReviews': requiredInt(
          json,
          'pendingPaymentReviews',
        ).toDouble(),
      },
      collectedAmount: requiredDouble(json, 'collectedAmountThisMonth'),
      pendingPaymentAmount: requiredDouble(
        json,
        'pendingPaymentAmountThisMonth',
      ),
      outstandingDebtCount: requiredInt(json, 'outstandingDebtCount'),
      outstandingDebtAmount: requiredDouble(json, 'outstandingDebtAmount'),
      outstandingCommissionAmount: requiredDouble(
        json,
        'outstandingPlatformCommissionAmount',
      ),
      upcomingSessions: sessions
          .map((item) => UpcomingSession.fromJson(requireJsonMap(item)))
          .toList(growable: false),
    );
  }

  factory RoleDashboard.administrator(JsonMap json) => RoleDashboard(
    periodYear: requiredInt(json, 'periodYear'),
    periodMonth: requiredInt(json, 'periodMonth'),
    generatedAt: DateTime.parse(requiredString(json, 'generatedAtUtc')),
    metrics: {
      'activeTeachers': requiredInt(json, 'activeTeachers').toDouble(),
      'activeStudents': requiredInt(json, 'activeStudents').toDouble(),
      'centers': requiredInt(json, 'centers').toDouble(),
      'pendingTeacherRequests': requiredInt(
        json,
        'pendingTeacherRequests',
      ).toDouble(),
      'pendingCenterJoinRequests': requiredInt(
        json,
        'pendingCenterJoinRequests',
      ).toDouble(),
      'pendingPaymentReviews': requiredInt(
        json,
        'pendingPaymentReviews',
      ).toDouble(),
      'pendingPaymobAdjustments': requiredInt(
        json,
        'pendingPaymobAdjustments',
      ).toDouble(),
      'successfulPaymentsThisMonth': requiredInt(
        json,
        'successfulPaymentsThisMonth',
      ).toDouble(),
      'outstandingDebtCount': requiredInt(
        json,
        'outstandingDebtCount',
      ).toDouble(),
      'outstandingPlatformCommissionCount': requiredInt(
        json,
        'outstandingPlatformCommissionCount',
      ).toDouble(),
      'settledPlatformCommissionCount': requiredInt(
        json,
        'settledPlatformCommissionCount',
      ).toDouble(),
      'settledPlatformCommissionAmount': requiredDouble(
        json,
        'settledPlatformCommissionAmount',
      ),
    },
    collectedAmount: requiredDouble(json, 'collectedAmountThisMonth'),
    pendingPaymentAmount: requiredDouble(json, 'pendingPaymentAmountThisMonth'),
    outstandingDebtCount: requiredInt(json, 'outstandingDebtCount'),
    outstandingDebtAmount: requiredDouble(json, 'outstandingDebtAmount'),
    outstandingCommissionAmount: requiredDouble(
      json,
      'outstandingPlatformCommissionAmount',
    ),
    upcomingSessions: const [],
  );
}
