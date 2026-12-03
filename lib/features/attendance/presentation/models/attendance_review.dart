class AttendancePaymentCoverage {
  const AttendancePaymentCoverage({
    required this.isCovered,
    required this.status,
    required this.amountDue,
    required this.perSessionPrice,
    required this.monthlyPrice,
    required this.canCollectPerSession,
    required this.canCollectMonthlySubscription,
  });

  factory AttendancePaymentCoverage.fromJson(Object? value) {
    final json = value is Map<Object?, Object?>
        ? Map<String, Object?>.from(value)
        : const <String, Object?>{};
    double? number(Object? value) => value is num ? value.toDouble() : null;
    return AttendancePaymentCoverage(
      isCovered: json['isCovered'] == true,
      status: json['status']?.toString() ?? 'Unpaid',
      amountDue: number(json['amountDue']) ?? 0,
      perSessionPrice: number(json['perSessionPrice']),
      monthlyPrice: number(json['monthlyPrice']),
      canCollectPerSession: json['canCollectPerSession'] == true,
      canCollectMonthlySubscription:
          json['canCollectMonthlySubscription'] == true,
    );
  }

  final bool isCovered;
  final String status;
  final double amountDue;
  final double? perSessionPrice;
  final double? monthlyPrice;
  final bool canCollectPerSession;
  final bool canCollectMonthlySubscription;
}

class AttendanceReview {
  AttendanceReview({required this.code, required this.data})
    : selectedGroupId = data['suggestedGroupId']?.toString();

  String? code;
  Map<String, Object?> data;
  String? selectedGroupId;
  String? confirmedGroupName;
  String? sessionId;
  String? recordId;
  String? result;
  String? errorMessage;
  String? cashAttemptKey;
  String? cashAttemptType;
  double? cashAttemptAmount;
  bool cashCollected = false;
  bool accepted = false;
  bool rejected = false;
  bool compensationResolved = false;
  bool? compensationApproved;

  bool get canConfirm =>
      (data['canConfirm'] == true || cashCollected) && !accepted && !rejected;
  bool get canCollectCash => data['canCollectCash'] == true;
  bool get isOtherGroupSession => data['isOtherGroupSession'] == true;
  bool get hasCompensableSession => data['hasCompensableSession'] == true;
  bool get alreadyRecorded => data['alreadyRecorded'] == true;
  String? get blockReasonCode => data['blockReasonCode']?.toString();
  String? get studentName => data['studentName']?.toString();
  String? get profileImageUrl => data['profileImageUrl']?.toString();
  String? get membershipStatus => data['membershipStatus']?.toString();
  String? get currentGroupName => data['currentGroupName']?.toString();
  String? get centerName => sessions.firstOrNull?['centerName']?.toString();
  String? get studentId => data['studentId']?.toString();
  int? get consecutiveAbsences => data['consecutiveAbsences'] as int?;
  bool get hasPendingEnrollmentRequest =>
      data['hasPendingEnrollmentRequest'] == true;

  List<Map<String, Object?>> get sessions {
    final raw = data['runningSessions'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<Object?, Object?>>()
        .map(Map<String, Object?>.from)
        .toList(growable: false);
  }

  Map<String, Object?>? get selectedSession {
    for (final session in sessions) {
      if (session['groupId']?.toString() == selectedGroupId) return session;
    }
    return null;
  }

  AttendancePaymentCoverage? get paymentCoverage => selectedSession == null
      ? null
      : AttendancePaymentCoverage.fromJson(selectedSession!['paymentCoverage']);

  String? get selectedGroupName =>
      selectedSession?['groupName']?.toString() ?? confirmedGroupName;
}
