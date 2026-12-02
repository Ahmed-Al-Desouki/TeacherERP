class AuditEntry {
  const AuditEntry({
    required this.id,
    required this.action,
    required this.actorUserId,
    required this.actorName,
    required this.targetUserId,
    required this.targetName,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String action;
  final String? actorUserId;
  final String? actorName;
  final String? targetUserId;
  final String? targetName;
  final String? reason;
  final DateTime createdAt;
}

class AuditPage {
  const AuditPage({
    required this.items,
    required this.page,
    required this.totalCount,
  });

  final List<AuditEntry> items;
  final int page;
  final int totalCount;
  bool get hasMore => items.length < totalCount;
}
