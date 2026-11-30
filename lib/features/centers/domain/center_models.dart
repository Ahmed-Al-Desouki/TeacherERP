import '../../../core/utils/pagination.dart';
import '../../groups_students/domain/groups_students_models.dart';

typedef CenterJsonMap = Map<String, Object?>;

CenterJsonMap centerRequireJsonMap(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a center response object.');
}

String _requiredString(CenterJsonMap json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing center response field: $key');
}

bool _requiredBool(CenterJsonMap json, String key) {
  final value = json[key];
  if (value is bool) return value;
  throw FormatException('Missing center response field: $key');
}

int _requiredInt(CenterJsonMap json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing center response field: $key');
}

DateTime _requiredUtcDateTime(CenterJsonMap json, String key) {
  final value = json[key];
  if (value is! String) throw FormatException('Missing timestamp field: $key');
  final parsed = DateTime.tryParse(value);
  if (parsed == null) throw FormatException('Invalid timestamp field: $key');
  return parsed.toUtc();
}

double? _optionalDouble(CenterJsonMap json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is num) return value.toDouble();
  throw FormatException('Invalid coordinate field: $key');
}

String? _optionalString(CenterJsonMap json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid center response field: $key');
}

class CenterProfile {
  const CenterProfile({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.geofenceRadiusMeters,
    required this.isOwner,
  });

  final String id;
  final String name;
  final String? address;
  final double? latitude;
  final double? longitude;
  final int geofenceRadiusMeters;
  final bool isOwner;

  factory CenterProfile.fromJson(CenterJsonMap json) => CenterProfile(
    id: _requiredString(json, 'id'),
    name: _requiredString(json, 'name'),
    address: _optionalString(json, 'address'),
    latitude: _optionalDouble(json, 'latitude'),
    longitude: _optionalDouble(json, 'longitude'),
    geofenceRadiusMeters: _requiredInt(json, 'geofenceRadiusMeters'),
    isOwner: _requiredBool(json, 'isOwner'),
  );
}

class CenterWriteRequest {
  const CenterWriteRequest({
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.geofenceRadiusMeters,
  });

  final String name;
  final String? address;
  final double latitude;
  final double longitude;
  final int geofenceRadiusMeters;

  CenterJsonMap toJson() => {
    'name': name.trim(),
    'address': address?.trim().isEmpty == true ? null : address?.trim(),
    'latitude': latitude,
    'longitude': longitude,
    'geofenceRadiusMeters': geofenceRadiusMeters,
  };
}

enum CenterJoinRequestStatus {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected'),
  cancelled('Cancelled');

  const CenterJoinRequestStatus(this.wireValue);
  final String wireValue;

  static CenterJoinRequestStatus fromWire(String value) {
    for (final status in values) {
      if (status.wireValue == value) return status;
    }
    throw FormatException('Unknown center request status: $value');
  }
}

class CenterJoinRequest {
  const CenterJoinRequest({
    required this.id,
    required this.centerId,
    required this.centerName,
    required this.teacherTenantId,
    required this.teacherName,
    required this.teacherEmail,
    required this.subject,
    required this.status,
    required this.createdAtUtc,
    required this.lastNotifiedAtUtc,
    required this.reviewedAtUtc,
    required this.decisionNote,
  });

  final String id;
  final String centerId;
  final String centerName;
  final String teacherTenantId;
  final String teacherName;
  final String? teacherEmail;
  final String? subject;
  final CenterJoinRequestStatus status;
  final DateTime createdAtUtc;
  final DateTime lastNotifiedAtUtc;
  final DateTime? reviewedAtUtc;
  final String? decisionNote;

  factory CenterJoinRequest.fromJson(CenterJsonMap json) {
    final reviewedAt = json['reviewedAtUtc'];
    DateTime? parsedReviewedAt;
    if (reviewedAt != null) {
      if (reviewedAt is! String || DateTime.tryParse(reviewedAt) == null) {
        throw const FormatException('Invalid center request review timestamp.');
      }
      parsedReviewedAt = DateTime.parse(reviewedAt).toUtc();
    }
    return CenterJoinRequest(
      id: _requiredString(json, 'id'),
      centerId: _requiredString(json, 'centerId'),
      centerName: _requiredString(json, 'centerName'),
      teacherTenantId: _requiredString(json, 'teacherTenantId'),
      teacherName: _requiredString(json, 'teacherName'),
      teacherEmail: _optionalString(json, 'teacherEmail'),
      subject: _optionalString(json, 'subject'),
      status: CenterJoinRequestStatus.fromWire(_requiredString(json, 'status')),
      createdAtUtc: _requiredUtcDateTime(json, 'createdAtUtc'),
      lastNotifiedAtUtc: _requiredUtcDateTime(json, 'lastNotifiedAtUtc'),
      reviewedAtUtc: parsedReviewedAt,
      decisionNote: _optionalString(json, 'decisionNote'),
    );
  }
}

class CenterDirectoryItem {
  const CenterDirectoryItem({
    required this.centerId,
    required this.name,
    required this.address,
    required this.teachers,
  });

  final String centerId;
  final String name;
  final String? address;
  final List<CenterDirectoryTeacher> teachers;

  factory CenterDirectoryItem.fromJson(CenterJsonMap json) {
    final teachers = json['teachers'];
    if (teachers is! List<Object?>) {
      throw const FormatException('Invalid center directory teachers.');
    }
    return CenterDirectoryItem(
      centerId: _requiredString(json, 'centerId'),
      name: _requiredString(json, 'name'),
      address: _optionalString(json, 'address'),
      teachers: teachers
          .map(
            (item) =>
                CenterDirectoryTeacher.fromJson(centerRequireJsonMap(item)),
          )
          .toList(growable: false),
    );
  }
}

class CenterDirectoryTeacher {
  const CenterDirectoryTeacher({
    required this.teacherId,
    required this.name,
    this.imageUrl,
    required this.subject,
  });

  final String teacherId;
  final String name;
  final String? imageUrl;
  final String? subject;

  factory CenterDirectoryTeacher.fromJson(CenterJsonMap json) =>
      CenterDirectoryTeacher(
        teacherId: _requiredString(json, 'teacherId'),
        name: _requiredString(json, 'name'),
        imageUrl: _optionalString(json, 'profileImageUrl'),
        subject: _optionalString(json, 'subject'),
      );
}

class DirectoryCenterInfo {
  const DirectoryCenterInfo({
    required this.id,
    required this.name,
    required this.address,
  });

  final String id;
  final String name;
  final String? address;

  factory DirectoryCenterInfo.fromJson(CenterJsonMap json) =>
      DirectoryCenterInfo(
        id: _requiredString(json, 'id'),
        name: _requiredString(json, 'name'),
        address: _optionalString(json, 'address'),
      );
}

class DirectoryGroup {
  const DirectoryGroup({
    required this.groupId,
    required this.name,
    required this.gradeLevel,
    required this.grade,
    required this.centerId,
    required this.room,
    required this.capacity,
    required this.availableSeats,
    required this.slots,
  });

  final String groupId;
  final String name;
  final String gradeLevel;
  final SchoolGrade? grade;
  final String centerId;
  final String? room;
  final int? capacity;
  final int? availableSeats;
  final List<GroupSlot> slots;

  factory DirectoryGroup.fromJson(CenterJsonMap json) {
    final rawGrade = json['grade'];
    final rawSlots = json['slots'];
    if (rawGrade != null &&
        rawGrade is! Map &&
        rawGrade is! Map<String, Object?>) {
      throw const FormatException('Invalid directory group grade.');
    }
    if (rawSlots is! List<Object?>) {
      throw const FormatException('Invalid directory group schedule.');
    }
    return DirectoryGroup(
      groupId: _requiredString(json, 'groupId'),
      name: _requiredString(json, 'name'),
      gradeLevel: _requiredString(json, 'gradeLevel'),
      grade: rawGrade == null
          ? null
          : SchoolGrade.fromJson(centerRequireJsonMap(rawGrade)),
      centerId: _requiredString(json, 'centerId'),
      room: _optionalString(json, 'room'),
      capacity: _optionalNullableInt(json, 'capacity'),
      availableSeats: _optionalNullableInt(json, 'availableSeats'),
      slots: rawSlots
          .map(
            (slot) => GroupSlot.fromJson(
              requireGroupStudentJson(centerRequireJsonMap(slot)),
            ),
          )
          .toList(growable: false),
    );
  }
}

int? _optionalNullableInt(CenterJsonMap json, String key) {
  final value = json[key];
  if (value == null || value is int) return value as int?;
  throw FormatException('Invalid directory group field: $key');
}

class TeacherDirectoryProfile {
  const TeacherDirectoryProfile({
    required this.teacherId,
    required this.name,
    required this.profileImageUrl,
    required this.subject,
    required this.timeZoneId,
    required this.centers,
    required this.groups,
  });

  final String teacherId;
  final String name;
  final String? profileImageUrl;
  final String? subject;
  final String timeZoneId;
  final List<DirectoryCenterInfo> centers;
  final PageResult<DirectoryGroup> groups;

  factory TeacherDirectoryProfile.fromJson(CenterJsonMap json) {
    final rawCenters = json['centers'];
    final rawGroups = json['groups'];
    if (rawCenters is! List<Object?>) {
      throw const FormatException('Invalid teacher directory centers.');
    }
    final groups = CenterPagedItems<DirectoryGroup>.fromJson(
      centerRequireJsonMap(rawGroups),
      DirectoryGroup.fromJson,
    );
    return TeacherDirectoryProfile(
      teacherId: _requiredString(json, 'teacherId'),
      name: _requiredString(json, 'name'),
      profileImageUrl: _optionalString(json, 'profileImageUrl'),
      subject: _optionalString(json, 'subject'),
      timeZoneId: _requiredString(json, 'timeZoneId'),
      centers: rawCenters
          .map(
            (center) =>
                DirectoryCenterInfo.fromJson(centerRequireJsonMap(center)),
          )
          .toList(growable: false),
      groups: toPageResult(groups),
    );
  }
}

class CenterInvitation {
  const CenterInvitation({required this.token, required this.expiresAtUtc});

  final String token;
  final DateTime expiresAtUtc;

  factory CenterInvitation.fromJson(CenterJsonMap json) => CenterInvitation(
    token: _requiredString(json, 'token'),
    expiresAtUtc: _requiredUtcDateTime(json, 'expiresAtUtc'),
  );
}

class CenterPagedItems<T> {
  const CenterPagedItems({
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

  factory CenterPagedItems.fromJson(
    CenterJsonMap json,
    T Function(CenterJsonMap) parseItem,
  ) {
    final rawItems = json['items'];
    if (rawItems is! List<Object?>) {
      throw const FormatException('Invalid center results list.');
    }
    return CenterPagedItems<T>(
      items: rawItems
          .map((item) => parseItem(centerRequireJsonMap(item)))
          .toList(growable: false),
      page: _requiredInt(json, 'page'),
      pageSize: _requiredInt(json, 'pageSize'),
      totalCount: _requiredInt(json, 'totalCount'),
    );
  }
}

PageResult<T> toPageResult<T>(CenterPagedItems<T> page) =>
    PageResult<T>(items: page.items, page: page.page, hasMore: page.hasMore);
