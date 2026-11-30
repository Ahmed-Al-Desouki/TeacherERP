import '../../../core/utils/pagination.dart';

typedef GroupStudentJson = Map<String, Object?>;

GroupStudentJson requireGroupStudentJson(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a group or student object.');
}

String _requiredString(GroupStudentJson json, String key) {
  final value = json[key];
  if (value is String) return value;
  throw FormatException('Missing string field: $key');
}

String? _optionalString(GroupStudentJson json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid string field: $key');
}

int _requiredInt(GroupStudentJson json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing integer field: $key');
}

int? _optionalInt(GroupStudentJson json, String key) {
  final value = json[key];
  if (value == null || value is int) return value as int?;
  throw FormatException('Invalid integer field: $key');
}

double? _optionalPrice(GroupStudentJson json, String key) {
  final value = json[key];
  if (value == null || value is num) return (value as num?)?.toDouble();
  throw FormatException('Invalid price field: $key');
}

bool _requiredBool(GroupStudentJson json, String key) {
  final value = json[key];
  if (value is bool) return value;
  throw FormatException('Missing boolean field: $key');
}

DateTime? _optionalDate(GroupStudentJson json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed;
  }
  throw FormatException('Invalid date field: $key');
}

enum EducationStage {
  primary('Primary'),
  preparatory('Preparatory'),
  secondary('Secondary');

  const EducationStage(this.wireValue);
  final String wireValue;

  static EducationStage fromWire(String value) {
    for (final item in EducationStage.values) {
      if (item.wireValue == value) return item;
    }
    throw FormatException('Unknown education stage: $value');
  }
}

class SchoolGrade {
  const SchoolGrade({required this.stage, required this.number});

  final EducationStage stage;
  final int number;

  String get label => '${stage.wireValue} $number';

  GroupStudentJson toJson() => {'stage': stage.wireValue, 'number': number};

  factory SchoolGrade.fromJson(GroupStudentJson json) => SchoolGrade(
    stage: EducationStage.fromWire(_requiredString(json, 'stage')),
    number: _requiredInt(json, 'number'),
  );
}

enum Weekday {
  sunday('Sunday'),
  monday('Monday'),
  tuesday('Tuesday'),
  wednesday('Wednesday'),
  thursday('Thursday'),
  friday('Friday'),
  saturday('Saturday');

  const Weekday(this.wireValue);
  final String wireValue;

  static Weekday fromWire(String value) {
    for (final item in Weekday.values) {
      if (item.wireValue == value) return item;
    }
    throw FormatException('Unknown weekday: $value');
  }
}

int _parseTime(String value) {
  final parts = value.split(':');
  if (parts.length < 2) throw const FormatException('Invalid session time.');
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null || hour > 23 || minute > 59) {
    throw const FormatException('Invalid session time.');
  }
  return hour * 60 + minute;
}

String _formatTime(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}:00';

class GroupSlot {
  const GroupSlot({
    this.id,
    required this.day,
    required this.startMinutes,
    required this.durationMinutes,
  });

  final String? id;
  final Weekday day;
  final int startMinutes;
  final int durationMinutes;

  GroupStudentJson toRequestJson() => {
    'day': day.wireValue,
    'startTime': _formatTime(startMinutes),
    'durationMinutes': durationMinutes,
  };

  factory GroupSlot.fromJson(GroupStudentJson json) => GroupSlot(
    id: _optionalString(json, 'id'),
    day: Weekday.fromWire(_requiredString(json, 'day')),
    startMinutes: _parseTime(_requiredString(json, 'startTime')),
    durationMinutes: _requiredInt(json, 'durationMinutes'),
  );
}

class GroupWriteRequest {
  const GroupWriteRequest({
    required this.name,
    required this.grade,
    required this.centerId,
    required this.room,
    required this.capacity,
    required this.whatsAppGroupLink,
    required this.slots,
    required this.perSessionPrice,
    required this.monthlyPrice,
  });

  final String name;
  final SchoolGrade grade;
  final String centerId;
  final String? room;
  final int? capacity;
  final String? whatsAppGroupLink;
  final List<GroupSlot> slots;
  final double? perSessionPrice;
  final double? monthlyPrice;

  GroupStudentJson toJson({bool confirmRoomConflicts = false}) => {
    'name': name.trim(),
    'grade': grade.toJson(),
    'centerId': centerId,
    'room': _clean(room),
    'capacity': capacity,
    'whatsAppGroupLink': _clean(whatsAppGroupLink),
    'slots': slots.map((slot) => slot.toRequestJson()).toList(),
    'confirmRoomConflicts': confirmRoomConflicts,
    'perSessionPrice': perSessionPrice,
    'monthlyPrice': monthlyPrice,
  };

  static String? _clean(String? value) =>
      value?.trim().isEmpty == true ? null : value?.trim();
}

class GroupProfile {
  const GroupProfile({
    required this.id,
    required this.name,
    required this.gradeLevel,
    required this.grade,
    required this.centerId,
    required this.room,
    required this.capacity,
    required this.perSessionPrice,
    required this.monthlyPrice,
    required this.whatsAppGroupLink,
    required this.isActive,
    required this.slots,
  });

  final String id;
  final String name;
  final String gradeLevel;
  final SchoolGrade? grade;
  final String centerId;
  final String? room;
  final int? capacity;
  final double? perSessionPrice;
  final double? monthlyPrice;
  final String? whatsAppGroupLink;
  final bool isActive;
  final List<GroupSlot> slots;

  factory GroupProfile.fromJson(GroupStudentJson json) {
    final rawGrade = json['grade'];
    final rawSlots = json['slots'];
    if (rawGrade != null && rawGrade is! Map) {
      throw const FormatException('Invalid group grade.');
    }
    if (rawSlots is! List<Object?>) {
      throw const FormatException('Invalid group schedule.');
    }
    return GroupProfile(
      id: _requiredString(json, 'id'),
      name: _requiredString(json, 'name'),
      gradeLevel: _requiredString(json, 'gradeLevel'),
      grade: rawGrade == null
          ? null
          : SchoolGrade.fromJson(requireGroupStudentJson(rawGrade)),
      centerId: _requiredString(json, 'centerId'),
      room: _optionalString(json, 'room'),
      capacity: _optionalInt(json, 'capacity'),
      perSessionPrice: _optionalPrice(json, 'perSessionPrice'),
      monthlyPrice: _optionalPrice(json, 'monthlyPrice'),
      whatsAppGroupLink: _optionalString(json, 'whatsAppGroupLink'),
      isActive: _requiredBool(json, 'isActive'),
      slots: List.unmodifiable(
        rawSlots.map(
          (item) => GroupSlot.fromJson(requireGroupStudentJson(item)),
        ),
      ),
    );
  }
}

enum StudentMembershipStatus {
  active('Active'),
  suspended('Suspended'),
  blacklisted('Blacklisted');

  const StudentMembershipStatus(this.wireValue);
  final String wireValue;

  static StudentMembershipStatus fromWire(String value) {
    for (final item in StudentMembershipStatus.values) {
      if (item.wireValue == value) return item;
    }
    throw FormatException('Unknown student status: $value');
  }
}

class StudentProfile {
  const StudentProfile({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.status,
    required this.consecutiveAbsences,
    required this.groupId,
    required this.groupName,
    required this.enrolledAt,
  });

  final String id;
  final String name;
  final String? imageUrl;
  final StudentMembershipStatus status;
  final int consecutiveAbsences;
  final String? groupId;
  final String? groupName;
  final DateTime? enrolledAt;

  factory StudentProfile.fromJson(GroupStudentJson json) => StudentProfile(
    id: _requiredString(json, 'studentId'),
    name: _requiredString(json, 'fullName'),
    imageUrl: _optionalString(json, 'profileImageUrl'),
    status: StudentMembershipStatus.fromWire(_requiredString(json, 'status')),
    consecutiveAbsences: _requiredInt(json, 'consecutiveAbsences'),
    groupId: _optionalString(json, 'groupId'),
    groupName: _optionalString(json, 'groupName'),
    enrolledAt: _optionalDate(json, 'enrolledAt'),
  );
}

class StudentActiveGroup {
  const StudentActiveGroup({
    required this.id,
    required this.name,
    required this.enrolledAt,
  });

  final String id;
  final String name;
  final DateTime enrolledAt;

  factory StudentActiveGroup.fromJson(GroupStudentJson json) {
    final enrolledAt = _optionalDate(json, 'enrolledAt');
    if (enrolledAt == null) {
      throw const FormatException('Missing enrollment date.');
    }
    return StudentActiveGroup(
      id: _requiredString(json, 'groupId'),
      name: _requiredString(json, 'groupName'),
      enrolledAt: enrolledAt,
    );
  }
}

class StudentDetails {
  const StudentDetails({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.email,
    required this.phoneNumber,
    required this.status,
    required this.consecutiveAbsences,
    required this.gender,
    required this.dateOfBirth,
    required this.guardianName,
    required this.guardianPhone,
    required this.guardianRelation,
    required this.profileCompletionPercentage,
    required this.activeGroups,
  });

  final String id;
  final String name;
  final String? imageUrl;
  final String? email;
  final String? phoneNumber;
  final StudentMembershipStatus status;
  final int consecutiveAbsences;
  final String? gender;
  final DateTime? dateOfBirth;
  final String? guardianName;
  final String? guardianPhone;
  final String? guardianRelation;
  final int profileCompletionPercentage;
  final List<StudentActiveGroup> activeGroups;

  factory StudentDetails.fromJson(GroupStudentJson json) {
    final rawGroups = json['activeGroups'];
    if (rawGroups is! List<Object?>) {
      throw const FormatException('Invalid active student groups.');
    }
    return StudentDetails(
      id: _requiredString(json, 'studentId'),
      name: _requiredString(json, 'fullName'),
      imageUrl: _optionalString(json, 'profileImageUrl'),
      email: _optionalString(json, 'email'),
      phoneNumber: _optionalString(json, 'phoneNumber'),
      status: StudentMembershipStatus.fromWire(
        _requiredString(json, 'membershipStatus'),
      ),
      consecutiveAbsences: _requiredInt(json, 'consecutiveAbsences'),
      gender: _optionalString(json, 'gender'),
      dateOfBirth: _optionalDate(json, 'dateOfBirth'),
      guardianName: _optionalString(json, 'guardianName'),
      guardianPhone: _optionalString(json, 'guardianPhoneNumber'),
      guardianRelation: _optionalString(json, 'guardianRelation'),
      profileCompletionPercentage: _requiredInt(
        json,
        'profileCompletionPercentage',
      ),
      activeGroups: List.unmodifiable(
        rawGroups.map(
          (item) => StudentActiveGroup.fromJson(requireGroupStudentJson(item)),
        ),
      ),
    );
  }
}

class GroupJoinCodes {
  const GroupJoinCodes({
    required this.groupId,
    required this.staticEnabled,
    required this.staticCode,
    required this.staticJoinUrl,
    required this.dynamicEnabled,
    required this.dynamicCode,
    required this.dynamicJoinUrl,
    required this.dynamicExpiresInSeconds,
    required this.dynamicExpiresAtUtc,
  });

  final String groupId;
  final bool staticEnabled;
  final String? staticCode;
  final String? staticJoinUrl;
  final bool dynamicEnabled;
  final String? dynamicCode;
  final String? dynamicJoinUrl;
  final int? dynamicExpiresInSeconds;
  final DateTime? dynamicExpiresAtUtc;

  factory GroupJoinCodes.fromJson(GroupStudentJson json) => GroupJoinCodes(
    groupId: _requiredString(json, 'groupId'),
    staticEnabled: _requiredBool(json, 'staticEnabled'),
    staticCode: _optionalString(json, 'staticCode'),
    staticJoinUrl: _optionalString(json, 'staticJoinUrl'),
    dynamicEnabled: _requiredBool(json, 'dynamicEnabled'),
    dynamicCode: _optionalString(json, 'dynamicCode'),
    dynamicJoinUrl: _optionalString(json, 'dynamicJoinUrl'),
    dynamicExpiresInSeconds: _optionalInt(json, 'dynamicExpiresInSeconds'),
    dynamicExpiresAtUtc: _optionalDate(json, 'dynamicExpiresAtUtc')?.toUtc(),
  );
}

class GroupStudentPage<T> {
  const GroupStudentPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalCount;

  PageResult<T> toPageResult() => PageResult<T>(
    items: items,
    page: page,
    hasMore: page * pageSize < totalCount,
  );

  factory GroupStudentPage.fromJson(
    GroupStudentJson json,
    T Function(GroupStudentJson) parseItem,
  ) {
    final rawItems = json['items'];
    if (rawItems is! List<Object?>) {
      throw const FormatException('Invalid paged results.');
    }
    return GroupStudentPage<T>(
      items: List.unmodifiable(
        rawItems.map((item) => parseItem(requireGroupStudentJson(item))),
      ),
      page: _requiredInt(json, 'page'),
      pageSize: _requiredInt(json, 'pageSize'),
      totalCount: _requiredInt(json, 'totalCount'),
    );
  }
}
