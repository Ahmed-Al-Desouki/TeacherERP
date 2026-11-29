import '../../../core/utils/pagination.dart';

typedef AdministrationJsonMap = Map<String, Object?>;

enum AdministrationDirectoryMode { teachers, centers }

AdministrationJsonMap administrationRequireMap(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected an administration response object.');
}

String _string(AdministrationJsonMap json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing administration response field: $key');
}

String? _optionalString(AdministrationJsonMap json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid administration response field: $key');
}

double? _optionalDouble(AdministrationJsonMap json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is num) return value.toDouble();
  throw FormatException('Invalid administration coordinate: $key');
}

int? _optionalInt(AdministrationJsonMap json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is int) return value;
  throw FormatException('Invalid administration number: $key');
}

DateTime _dateTime(AdministrationJsonMap json, String key) {
  final value = _string(json, key);
  final date = DateTime.tryParse(value);
  if (date == null) throw FormatException('Invalid administration date: $key');
  return date.toUtc();
}

class AdminTeacherRequest {
  const AdminTeacherRequest({
    required this.id,
    required this.fullName,
    required this.email,
    required this.subject,
    required this.note,
    required this.status,
    required this.createdAtUtc,
    required this.expiresAtUtc,
    required this.reviewedAtUtc,
  });

  final String id;
  final String fullName;
  final String email;
  final String subject;
  final String? note;
  final String status;
  final DateTime createdAtUtc;
  final DateTime expiresAtUtc;
  final DateTime? reviewedAtUtc;

  bool get isPending => status == 'Pending';

  factory AdminTeacherRequest.fromJson(AdministrationJsonMap json) {
    final reviewed = json['reviewedAtUtc'];
    DateTime? reviewedAt;
    if (reviewed != null) {
      if (reviewed is! String || DateTime.tryParse(reviewed) == null) {
        throw const FormatException('Invalid reviewed timestamp.');
      }
      reviewedAt = DateTime.parse(reviewed).toUtc();
    }
    return AdminTeacherRequest(
      id: _string(json, 'id'),
      fullName: _string(json, 'fullName'),
      email: _string(json, 'email'),
      subject: _string(json, 'subject'),
      note: _optionalString(json, 'note'),
      status: _string(json, 'status'),
      createdAtUtc: _dateTime(json, 'createdAt'),
      expiresAtUtc: _dateTime(json, 'expiresAtUtc'),
      reviewedAtUtc: reviewedAt,
    );
  }
}

class AdminTeacher {
  const AdminTeacher({
    required this.userId,
    required this.tenantId,
    required this.fullName,
    required this.email,
    required this.isActivated,
    this.tenantStatus,
    this.subject,
  });

  final String userId;
  final String tenantId;
  final String fullName;
  final String email;
  final bool isActivated;
  final String? tenantStatus;
  final String? subject;

  factory AdminTeacher.fromJson(AdministrationJsonMap json) => AdminTeacher(
    userId: _string(json, 'userId'),
    tenantId: _string(json, 'tenantId'),
    fullName: _string(json, 'fullName'),
    email: _string(json, 'email'),
    isActivated: json['isActivated'] is bool
        ? json['isActivated']! as bool
        : throw const FormatException('Invalid teacher activation state.'),
    tenantStatus: _optionalString(json, 'tenantStatus'),
    subject: _optionalString(json, 'subject'),
  );
}

class AdminCenter {
  const AdminCenter({
    required this.id,
    required this.name,
    required this.ownerUserId,
    this.ownerName,
    this.address,
    this.latitude,
    this.longitude,
    this.geofenceRadiusMeters,
    this.activeTeacherCount,
  });

  final String id;
  final String name;
  final String ownerUserId;
  final String? ownerName;
  final String? address;
  final double? latitude;
  final double? longitude;
  final int? geofenceRadiusMeters;
  final int? activeTeacherCount;

  factory AdminCenter.fromJson(AdministrationJsonMap json) => AdminCenter(
    id: _string(json, 'id'),
    name: _string(json, 'name'),
    ownerUserId: _string(json, 'ownerUserId'),
    ownerName: _optionalString(json, 'ownerName'),
    address: _optionalString(json, 'address'),
    latitude: _optionalDouble(json, 'latitude'),
    longitude: _optionalDouble(json, 'longitude'),
    geofenceRadiusMeters: _optionalInt(json, 'geofenceRadiusMeters'),
    activeTeacherCount: _optionalInt(json, 'activeTeacherCount'),
  );
}

class AdminCenterTeacher {
  const AdminCenterTeacher({
    required this.userId,
    required this.tenantId,
    required this.fullName,
    required this.email,
    required this.status,
    required this.origin,
    required this.isActivated,
  });

  final String userId;
  final String tenantId;
  final String fullName;
  final String email;
  final String status;
  final String origin;
  final bool isActivated;

  factory AdminCenterTeacher.fromJson(AdministrationJsonMap json) =>
      AdminCenterTeacher(
        userId: _string(json, 'userId'),
        tenantId: _string(json, 'tenantId'),
        fullName: _string(json, 'fullName'),
        email: _string(json, 'email'),
        status: _string(json, 'status'),
        origin: _string(json, 'origin'),
        isActivated: json['isActivated'] is bool
            ? json['isActivated']! as bool
            : throw const FormatException('Invalid teacher activation state.'),
      );
}

PageResult<T> _parsePage<T>(
  Object? value,
  T Function(AdministrationJsonMap json) parse,
) {
  final json = administrationRequireMap(value);
  final rawItems = json['items'];
  final page = json['page'];
  final pageSize = json['pageSize'];
  final totalCount = json['totalCount'];
  if (rawItems is! List<Object?> ||
      page is! int ||
      pageSize is! int ||
      totalCount is! int) {
    throw const FormatException('Invalid administration page response.');
  }
  return PageResult<T>(
    items: rawItems
        .map((item) => parse(administrationRequireMap(item)))
        .toList(growable: false),
    page: page,
    hasMore: page * pageSize < totalCount,
  );
}

PageResult<AdminTeacher> parseAdminTeachers(Object? value) =>
    _parsePage(value, AdminTeacher.fromJson);

PageResult<AdminCenter> parseAdminCenters(Object? value) =>
    _parsePage(value, AdminCenter.fromJson);

List<AdminCenterTeacher> parseAdminCenterTeachers(Object? value) {
  if (value is! List<Object?>) {
    throw const FormatException('Invalid center teachers list.');
  }
  return value
      .map(
        (item) => AdminCenterTeacher.fromJson(administrationRequireMap(item)),
      )
      .toList(growable: false);
}

PageResult<AdminTeacherRequest> parseAdminTeacherRequests(Object? value) {
  final json = administrationRequireMap(value);
  final rawItems = json['items'];
  final page = json['page'];
  final pageSize = json['pageSize'];
  final totalCount = json['totalCount'];
  if (rawItems is! List<Object?> ||
      page is! int ||
      pageSize is! int ||
      totalCount is! int) {
    throw const FormatException('Invalid paged teacher request response.');
  }
  final items = rawItems
      .map(
        (item) => AdminTeacherRequest.fromJson(administrationRequireMap(item)),
      )
      .toList(growable: false);
  return PageResult<AdminTeacherRequest>(
    items: items,
    page: page,
    hasMore: page * pageSize < totalCount,
  );
}
