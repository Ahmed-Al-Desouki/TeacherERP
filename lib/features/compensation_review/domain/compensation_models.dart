class PendingCompensation {
  const PendingCompensation({
    required this.recordId,
    required this.studentId,
    required this.studentName,
    required this.profileImageUrl,
    required this.sessionId,
    required this.groupName,
    required this.sessionStart,
    required this.compensatesSessionStart,
    required this.compensatesGroupName,
    required this.recordedAt,
  });

  final String recordId;
  final String studentId;
  final String studentName;
  final String? profileImageUrl;
  final String sessionId;
  final String groupName;
  final DateTime sessionStart;
  final DateTime? compensatesSessionStart;
  final String? compensatesGroupName;
  final DateTime recordedAt;
}

class CompensationPage {
  const CompensationPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<PendingCompensation> items;
  final int page;
  final int pageSize;
  final int totalCount;
}
