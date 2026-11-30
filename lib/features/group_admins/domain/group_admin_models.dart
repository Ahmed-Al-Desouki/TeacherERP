import '../../../core/utils/pagination.dart';

typedef GroupAdminJson = Map<String, Object?>;

GroupAdminJson requireGroupAdminJson(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a group-admin response object.');
}

String _requiredString(GroupAdminJson json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing group-admin response field: $key');
}

String? _optionalString(GroupAdminJson json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid group-admin response field: $key');
}

DateTime? _optionalDateTime(GroupAdminJson json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is! String) {
    throw FormatException('Invalid group-admin timestamp field: $key');
  }
  final parsed = DateTime.tryParse(value);
  if (parsed == null) {
    throw FormatException('Invalid group-admin timestamp field: $key');
  }
  return parsed.toUtc();
}

bool _requiredBool(GroupAdminJson json, String key) {
  final value = json[key];
  if (value is bool) return value;
  throw FormatException('Missing group-admin response field: $key');
}

int _requiredInt(GroupAdminJson json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing group-admin response field: $key');
}

PageResult<T> groupAdminPage<T>(
  Object? payload,
  T Function(GroupAdminJson json) parse,
) {
  final json = requireGroupAdminJson(payload);
  final rawItems = json['items'];
  if (rawItems is! List<Object?>) {
    throw const FormatException('Missing group-admin page items.');
  }
  final page = _requiredInt(json, 'page');
  final pageSize = _requiredInt(json, 'pageSize');
  final totalValue = json['totalCount'];
  if (totalValue != null && totalValue is! int) {
    throw const FormatException('Invalid group-admin page total count.');
  }
  final totalCount = totalValue as int?;
  return PageResult<T>(
    items: rawItems.map((item) => parse(requireGroupAdminJson(item))).toList(),
    page: page,
    hasMore: totalCount != null && page * pageSize < totalCount,
    totalCount: totalCount,
  );
}

class GroupAdminContext {
  const GroupAdminContext({
    required this.isGroupAdmin,
    required this.groupId,
    required this.groupName,
  });

  final bool isGroupAdmin;
  final String? groupId;
  final String? groupName;

  factory GroupAdminContext.fromJson(GroupAdminJson json) {
    final isAdmin = _requiredBool(json, 'isGroupAdmin');
    return GroupAdminContext(
      isGroupAdmin: isAdmin,
      groupId: _optionalString(json, 'groupId'),
      groupName: _optionalString(json, 'groupName'),
    );
  }
}

class GroupAdminStudent {
  const GroupAdminStudent({
    required this.studentId,
    required this.fullName,
    required this.profileImageUrl,
    required this.since,
  });

  final String studentId;
  final String fullName;
  final String? profileImageUrl;
  final DateTime? since;

  factory GroupAdminStudent.fromJson(GroupAdminJson json) => GroupAdminStudent(
    studentId: _requiredString(json, 'studentId'),
    fullName: _requiredString(json, 'fullName'),
    profileImageUrl: _optionalString(json, 'profileImageUrl'),
    since: _optionalDateTime(json, 'since'),
  );
}

class GroupAttendanceRecord {
  const GroupAttendanceRecord({
    required this.recordId,
    required this.studentId,
    required this.studentName,
    required this.profileImageUrl,
    required this.status,
    required this.scannedVia,
    required this.recordedAt,
    required this.compensatesSessionId,
  });

  final String recordId;
  final String studentId;
  final String studentName;
  final String? profileImageUrl;
  final String status;
  final String scannedVia;
  final DateTime recordedAt;
  final String? compensatesSessionId;

  factory GroupAttendanceRecord.fromJson(GroupAdminJson json) {
    final status = _requiredString(json, 'status');
    final scannedVia = _requiredString(json, 'scannedVia');
    final recordedAt = _optionalDateTime(json, 'recordedAt');
    if (recordedAt == null) {
      throw const FormatException('Missing attendance record timestamp.');
    }
    return GroupAttendanceRecord(
      recordId: _requiredString(json, 'recordId'),
      studentId: _requiredString(json, 'studentId'),
      studentName: _requiredString(json, 'studentName'),
      profileImageUrl: _optionalString(json, 'profileImageUrl'),
      status: status,
      scannedVia: scannedVia,
      recordedAt: recordedAt,
      compensatesSessionId: _optionalString(json, 'compensatesSessionId'),
    );
  }
}

class GroupAttendanceResult {
  const GroupAttendanceResult({
    required this.outcome,
    required this.sessionId,
    required this.groupName,
    required this.status,
    required this.studentId,
    required this.recordId,
  });

  final String outcome;
  final String? sessionId;
  final String? groupName;
  final String? status;
  final String? studentId;
  final String? recordId;

  factory GroupAttendanceResult.fromJson(GroupAdminJson json) =>
      GroupAttendanceResult(
        outcome: _requiredString(json, 'outcome'),
        sessionId: _optionalString(json, 'sessionId'),
        groupName: _optionalString(json, 'groupName'),
        status: _optionalString(json, 'status'),
        studentId: _optionalString(json, 'studentId'),
        recordId: _optionalString(json, 'recordId'),
      );
}

enum GroupAdminChangeType {
  appoint('Appoint'),
  remove('Remove');

  const GroupAdminChangeType(this.wireValue);
  final String wireValue;
}

class GroupAdminChangeResult {
  const GroupAdminChangeResult({
    required this.applied,
    required this.requestId,
  });

  final bool applied;
  final String? requestId;

  factory GroupAdminChangeResult.fromJson(GroupAdminJson json) =>
      GroupAdminChangeResult(
        applied: _requiredBool(json, 'applied'),
        requestId: _optionalString(json, 'requestId'),
      );
}

class GroupAdminRequestItem {
  const GroupAdminRequestItem({
    required this.id,
    required this.groupId,
    required this.groupName,
    required this.studentId,
    required this.studentName,
    required this.type,
    required this.status,
    required this.requestedByUserId,
    required this.requestedByName,
    required this.createdAt,
    required this.decisionNote,
  });

  final String id;
  final String groupId;
  final String groupName;
  final String studentId;
  final String studentName;
  final String type;
  final String status;
  final String requestedByUserId;
  final String? requestedByName;
  final DateTime createdAt;
  final String? decisionNote;

  factory GroupAdminRequestItem.fromJson(GroupAdminJson json) {
    final createdAt = _optionalDateTime(json, 'createdAt');
    if (createdAt == null) {
      throw const FormatException('Missing group-admin request timestamp.');
    }
    return GroupAdminRequestItem(
      id: _requiredString(json, 'id'),
      groupId: _requiredString(json, 'groupId'),
      groupName: _requiredString(json, 'groupName'),
      studentId: _requiredString(json, 'studentId'),
      studentName: _requiredString(json, 'studentName'),
      type: _requiredString(json, 'type'),
      status: _requiredString(json, 'status'),
      requestedByUserId: _requiredString(json, 'requestedByUserId'),
      requestedByName: _optionalString(json, 'requestedByName'),
      createdAt: createdAt,
      decisionNote: _optionalString(json, 'decisionNote'),
    );
  }
}

enum GroupAdminRequestStatus {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected');

  const GroupAdminRequestStatus(this.wireValue);
  final String wireValue;
}
