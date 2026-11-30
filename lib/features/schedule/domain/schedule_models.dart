import '../../../core/utils/pagination.dart';

typedef ScheduleJson = Map<String, Object?>;

ScheduleJson requireScheduleJson(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return value.map<String, Object?>(
      (key, value) => MapEntry(key.toString(), value),
    );
  }
  throw const FormatException('Expected a schedule response object.');
}

String _requiredString(ScheduleJson json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing schedule response field: $key');
}

String? _optionalString(ScheduleJson json, String key) {
  final value = json[key];
  if (value == null || value is String) return value as String?;
  throw FormatException('Invalid schedule response field: $key');
}

bool _requiredBool(ScheduleJson json, String key) {
  final value = json[key];
  if (value is bool) return value;
  throw FormatException('Missing schedule response field: $key');
}

int _requiredInt(ScheduleJson json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing schedule response field: $key');
}

DateTime _requiredUtcDateTime(ScheduleJson json, String key) {
  final value = json[key];
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed.toUtc();
  }
  throw FormatException('Invalid schedule timestamp field: $key');
}

class ScheduleSession {
  const ScheduleSession({
    required this.id,
    required this.groupId,
    required this.groupName,
    required this.startTime,
    required this.endTime,
    required this.isCancelled,
    required this.slotId,
    required this.cancelReason,
    required this.isModified,
  });

  final String id;
  final String groupId;
  final String groupName;
  final DateTime startTime;
  final DateTime endTime;
  final bool isCancelled;
  final String? slotId;
  final String? cancelReason;
  final bool isModified;

  factory ScheduleSession.fromJson(ScheduleJson json) => ScheduleSession(
    id: _requiredString(json, 'id'),
    groupId: _requiredString(json, 'groupId'),
    groupName: _requiredString(json, 'groupName'),
    startTime: _requiredUtcDateTime(json, 'startTime'),
    endTime: _requiredUtcDateTime(json, 'endTime'),
    isCancelled: _requiredBool(json, 'isCancelled'),
    slotId: _optionalString(json, 'slotId'),
    cancelReason: _optionalString(json, 'cancelReason'),
    isModified: _requiredBool(json, 'isModified'),
  );
}

class ScheduleSessionResult {
  const ScheduleSessionResult({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.isCancelled,
    required this.cancelReason,
  });

  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final bool isCancelled;
  final String? cancelReason;

  factory ScheduleSessionResult.fromJson(ScheduleJson json) =>
      ScheduleSessionResult(
        id: _requiredString(json, 'id'),
        startTime: _requiredUtcDateTime(json, 'startTime'),
        endTime: _requiredUtcDateTime(json, 'endTime'),
        isCancelled: _requiredBool(json, 'isCancelled'),
        cancelReason: _optionalString(json, 'cancelReason'),
      );
}

class BulkScheduleResult {
  const BulkScheduleResult({required this.affected, required this.skipped});

  final int affected;
  final int skipped;

  factory BulkScheduleResult.fromJson(ScheduleJson json) => BulkScheduleResult(
    affected: _requiredInt(json, 'affected'),
    skipped: _requiredInt(json, 'skipped'),
  );
}

class SchedulePage {
  const SchedulePage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  final List<ScheduleSession> items;
  final int page;
  final int pageSize;
  final int totalCount;

  PageResult<ScheduleSession> toPageResult() => PageResult<ScheduleSession>(
    items: items,
    page: page,
    hasMore: page * pageSize < totalCount,
    totalCount: totalCount,
  );

  factory SchedulePage.fromJson(ScheduleJson json) {
    final rawItems = json['items'];
    if (rawItems is! List<Object?>) {
      throw const FormatException('Invalid paged schedule results.');
    }
    return SchedulePage(
      items: List.unmodifiable(
        rawItems.map(
          (item) => ScheduleSession.fromJson(requireScheduleJson(item)),
        ),
      ),
      page: _requiredInt(json, 'page'),
      pageSize: _requiredInt(json, 'pageSize'),
      totalCount: _requiredInt(json, 'totalCount'),
    );
  }
}
