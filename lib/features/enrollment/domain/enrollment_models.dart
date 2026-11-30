import '../../../core/utils/pagination.dart';

typedef EnrollmentJson = Map<String, Object?>;

EnrollmentJson requireEnrollmentJson(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected an enrollment response object.');
}

String _string(EnrollmentJson json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing enrollment response field: $key');
}

String? _optionalString(EnrollmentJson json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid enrollment response field: $key');
}

DateTime _dateTime(EnrollmentJson json, String key) {
  final value = json[key];
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed.toUtc();
  }
  throw FormatException('Invalid enrollment timestamp field: $key');
}

enum EnrollmentRequestType {
  join('Join'),
  transfer('Transfer');

  const EnrollmentRequestType(this.wireValue);
  final String wireValue;

  static EnrollmentRequestType fromWire(String value) =>
      EnrollmentRequestType.values.firstWhere(
        (type) => type.wireValue == value,
        orElse: () => throw FormatException('Unknown request type: $value'),
      );
}

enum EnrollmentRequestStatus {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected'),
  cancelled('Cancelled');

  const EnrollmentRequestStatus(this.wireValue);
  final String wireValue;

  static EnrollmentRequestStatus fromWire(String value) =>
      EnrollmentRequestStatus.values.firstWhere(
        (status) => status.wireValue == value,
        orElse: () => throw FormatException('Unknown request status: $value'),
      );
}

class StudentEnrollment {
  const StudentEnrollment({
    required this.id,
    required this.groupId,
    required this.groupName,
    required this.teacherId,
    required this.teacherName,
    required this.subject,
    required this.enrolledAtUtc,
  });

  final String id;
  final String groupId;
  final String groupName;
  final String teacherId;
  final String teacherName;
  final String? subject;
  final DateTime enrolledAtUtc;

  factory StudentEnrollment.fromJson(EnrollmentJson json) => StudentEnrollment(
    id: _string(json, 'enrollmentId'),
    groupId: _string(json, 'groupId'),
    groupName: _string(json, 'groupName'),
    teacherId: _string(json, 'teacherId'),
    teacherName: _string(json, 'teacherName'),
    subject: _optionalString(json, 'subject'),
    enrolledAtUtc: _dateTime(json, 'enrolledAt'),
  );
}

class StudentEnrollmentRequest {
  const StudentEnrollmentRequest({
    required this.id,
    required this.groupId,
    required this.groupName,
    required this.teacherId,
    required this.imageUrl,
    required this.type,
    required this.status,
    required this.requestedAtUtc,
    required this.decisionNote,
  });

  final String id;
  final String groupId;
  final String groupName;
  final String teacherId;
  final String? imageUrl;
  final EnrollmentRequestType type;
  final EnrollmentRequestStatus status;
  final DateTime requestedAtUtc;
  final String? decisionNote;

  bool get isPending => status == EnrollmentRequestStatus.pending;

  factory StudentEnrollmentRequest.fromJson(EnrollmentJson json) =>
      StudentEnrollmentRequest(
        id: _string(json, 'id'),
        groupId: _string(json, 'groupId'),
        groupName: _string(json, 'groupName'),
        teacherId: _string(json, 'teacherId'),
        imageUrl: _optionalString(json, 'profileImageUrl'),
        type: EnrollmentRequestType.fromWire(_string(json, 'type')),
        status: EnrollmentRequestStatus.fromWire(_string(json, 'status')),
        requestedAtUtc: _dateTime(json, 'requestedAt'),
        decisionNote: _optionalString(json, 'decisionNote'),
      );
}

class StaffEnrollmentRequest {
  const StaffEnrollmentRequest({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.imageUrl,
    required this.groupId,
    required this.groupName,
    required this.type,
    required this.status,
    required this.requestedAtUtc,
    required this.currentGroupName,
  });

  final String id;
  final String studentId;
  final String studentName;
  final String? imageUrl;
  final String groupId;
  final String groupName;
  final EnrollmentRequestType type;
  final EnrollmentRequestStatus status;
  final DateTime requestedAtUtc;
  final String? currentGroupName;

  bool get isPending => status == EnrollmentRequestStatus.pending;

  factory StaffEnrollmentRequest.fromJson(EnrollmentJson json) =>
      StaffEnrollmentRequest(
        id: _string(json, 'id'),
        studentId: _string(json, 'studentId'),
        studentName: _string(json, 'studentName'),
        imageUrl: _optionalString(json, 'profileImageUrl'),
        groupId: _string(json, 'groupId'),
        groupName: _string(json, 'groupName'),
        type: EnrollmentRequestType.fromWire(_string(json, 'type')),
        status: EnrollmentRequestStatus.fromWire(_string(json, 'status')),
        requestedAtUtc: _dateTime(json, 'requestedAt'),
        currentGroupName: _optionalString(json, 'currentGroupName'),
      );
}

class EnrollmentPage<T> {
  const EnrollmentPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalCount;

  bool get hasMore => page * pageSize < totalCount;

  factory EnrollmentPage.fromJson(
    EnrollmentJson json,
    T Function(EnrollmentJson) parseItem,
  ) {
    final rawItems = json['items'];
    final page = json['page'];
    final pageSize = json['pageSize'];
    final totalCount = json['totalCount'];
    if (rawItems is! List<Object?> ||
        page is! int ||
        pageSize is! int ||
        totalCount is! int ||
        page < 1 ||
        pageSize < 1 ||
        totalCount < 0) {
      throw const FormatException('Invalid enrollment page.');
    }
    return EnrollmentPage(
      items: List.unmodifiable(
        rawItems.map((item) => parseItem(requireEnrollmentJson(item))),
      ),
      page: page,
      pageSize: pageSize,
      totalCount: totalCount,
    );
  }

  PageResult<T> toPageResult() => PageResult<T>(
    items: items,
    page: page,
    hasMore: hasMore,
    totalCount: totalCount,
  );
}

class MyEnrollmentsResult {
  const MyEnrollmentsResult({
    required this.enrollments,
    required this.requests,
  });

  final List<StudentEnrollment> enrollments;
  final EnrollmentPage<StudentEnrollmentRequest> requests;

  factory MyEnrollmentsResult.fromJson(EnrollmentJson json) {
    final rawEnrollments = json['enrollments'];
    final rawRequests = json['requests'];
    if (rawEnrollments is! List<Object?> || rawRequests is! Map) {
      throw const FormatException('Invalid student enrollments response.');
    }
    return MyEnrollmentsResult(
      enrollments: List.unmodifiable(
        rawEnrollments.map(
          (item) => StudentEnrollment.fromJson(requireEnrollmentJson(item)),
        ),
      ),
      requests: EnrollmentPage<StudentEnrollmentRequest>.fromJson(
        requireEnrollmentJson(rawRequests),
        StudentEnrollmentRequest.fromJson,
      ),
    );
  }
}
