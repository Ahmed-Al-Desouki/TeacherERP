import 'package:dio/dio.dart';
import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import 'package:smart_teacher_erp/core/networking/network_failure_utils.dart';
import 'package:smart_teacher_erp/core/storage/read_only_offline_cache.dart';
import 'package:smart_teacher_erp/core/storage/secure_storage_helper.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';

class StudentDashboardRemoteDataSource {
  StudentDashboardRemoteDataSource(this._api, this._cache);

  final ApiService _api;
  final ReadOnlyOfflineCache _cache;

  Future<StudentDashboardData> load({
    required String studentId,
    bool offlineOnly = false,
  }) async {
    final workspaceId = await SecureStorageHelper.getActiveTeacherId();
    if (workspaceId == null || workspaceId.isEmpty) {
      throw StateError('No active student workspace.');
    }
    CachedObject? cachedCard;
    CachedSchedule? cachedSessions;
    try {
      cachedCard = await _cache.readStudentCard(
        studentId: studentId,
        workspaceId: workspaceId,
      );
      cachedSessions = await _cache.readTodaySchedule(
        studentId: studentId,
        workspaceId: workspaceId,
      );
    } catch (_) {
      // Continue to the live API when local storage is unavailable.
    }
    if (offlineOnly) {
      if (cachedCard == null) throw StateError('No saved student card.');
      return _fromCache(cachedCard, cachedSessions);
    }
    try {
      final cardResponse = await _api.get(ApiConstants.myStudentCard);
      final cardMap = _asMap(cardResponse);
      final card = _parseCard(cardMap);
      try {
        await _cache.saveStudentCard(
          studentId: studentId,
          workspaceId: workspaceId,
          card: cardMap,
        );
        cachedCard = await _cache.readStudentCard(
          studentId: studentId,
          workspaceId: workspaceId,
        );
      } catch (_) {
        // Keep showing live card data if local storage is unavailable.
      }
      final results = await Future.wait<Object?>([
        _api.get(ApiConstants.myStudentSchedule),
        _api.get(
          ApiConstants.myStudentTimeline,
          queryParameters: _todayQuery(),
        ),
      ]);
      final schedule = _asMap(results[0]);
      final timeline = _asMap(results[1]);
      final sessions = _parseTodaySessions(timeline);
      final weeklySlots = _parseWeeklySlots(schedule);
      final todaySlots = weeklySlots
          .where((slot) => slot.day == DateTime.now().weekday % 7)
          .toList(growable: false);

      try {
        await _cache.saveTodaySchedule(
          studentId: studentId,
          workspaceId: workspaceId,
          sessions: sessions.map(_sessionJson).toList(growable: false),
        );
      } catch (_) {
        // Schedule cache is optional; use the live response for this session.
      }
      return StudentDashboardData(
        card: card,
        todaySessions: sessions,
        todaySlots: todaySlots,
        weeklySlots: weeklySlots,
        isOffline: false,
      );
    } on DioException catch (error) {
      if (!isNetworkUnavailable(error) || cachedCard == null) rethrow;
      return _fromCache(cachedCard, cachedSessions);
    }
  }

  StudentDashboardData _fromCache(
    CachedObject cachedCard,
    CachedSchedule? cachedSessions,
  ) => StudentDashboardData(
    card: _parseCard(cachedCard.value),
    todaySessions:
        cachedSessions?.sessions
            .map(_parseCachedSession)
            .toList(growable: false) ??
        const [],
    todaySlots: const [],
    weeklySlots: const [],
    isOffline: true,
  );

  Future<StudentTimelinePage> loadTimeline({
    required int page,
    required int pageSize,
  }) async {
    final now = DateTime.now();
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 90));
    final end = DateTime(
      now.year,
      now.month,
      now.day,
    ).add(const Duration(days: 90));
    final response = _asMap(
      await _api.get(
        ApiConstants.myStudentTimeline,
        queryParameters: {
          'from': start.toUtc().toIso8601String(),
          'to': end.toUtc().toIso8601String(),
          'page': page,
          'pageSize': pageSize,
        },
      ),
    );
    final rawItems = response['items'];
    final responsePage = response['page'];
    final responseSize = response['pageSize'];
    final total = response['totalCount'];
    if (rawItems is! List<Object?> ||
        responsePage is! int ||
        responseSize is! int ||
        total is! int) {
      throw const FormatException('Invalid student timeline response.');
    }
    return StudentTimelinePage(
      items: rawItems
          .map((raw) => _parseTimelineItem(_asMap(raw)))
          .toList(growable: false),
      page: responsePage,
      pageSize: responseSize,
      totalCount: total,
    );
  }

  StudentTimelineSessionItem _parseTimelineItem(Map<String, Object?> json) {
    final id = json['sessionId'];
    final group = json['groupName'];
    final start = json['startTime'];
    final end = json['endTime'];
    final cancelled = json['isCancelled'];
    final rawAttachments = json['attachments'];
    if (id is! String ||
        group is! String ||
        start is! String ||
        end is! String ||
        cancelled is! bool ||
        rawAttachments is! List<Object?>) {
      throw const FormatException('Invalid student timeline item.');
    }
    final startTime = DateTime.tryParse(start);
    final endTime = DateTime.tryParse(end);
    if (startTime == null || endTime == null)
      throw const FormatException('Invalid session time.');
    return StudentTimelineSessionItem(
      sessionId: id,
      groupName: group,
      startTime: startTime.toLocal(),
      endTime: endTime.toLocal(),
      isCancelled: cancelled,
      cancelReason: json['cancelReason'] is String
          ? json['cancelReason']! as String
          : null,
      attendanceStatus: json['attendanceStatus'] is String
          ? json['attendanceStatus']! as String
          : null,
      attachments: rawAttachments
          .map((raw) {
            final item = _asMap(raw);
            final kind = item['kind'];
            final url = item['url'];
            final fileName = item['fileName'];
            if (kind is! String || url is! String || fileName is! String)
              throw const FormatException('Invalid timeline attachment.');
            return StudentTimelineAttachment(
              kind: kind,
              url: url,
              fileName: fileName,
              caption: item['caption'] is String
                  ? item['caption']! as String
                  : null,
            );
          })
          .toList(growable: false),
    );
  }

  Map<String, Object?> _todayQuery() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));
    return {
      'from': start.toUtc().toIso8601String(),
      'to': end.toUtc().toIso8601String(),
      'page': 1,
      'pageSize': 100,
    };
  }

  StudentCardData _parseCard(Map<String, Object?> json) {
    final studentId = json['studentId'];
    final fullName = json['fullName'];
    final qrCode = json['qrCode'];
    final image = json['profileImageUrl'];
    if (studentId is! String || fullName is! String || qrCode is! String) {
      throw const FormatException('Invalid student card response.');
    }
    return StudentCardData(
      studentId: studentId,
      fullName: fullName,
      profileImageUrl: image is String ? image : null,
      qrCode: qrCode,
    );
  }

  List<StudentTodaySession> _parseTodaySessions(Map<String, Object?> json) {
    final rawItems = json['items'];
    if (rawItems is! List<Object?>) {
      throw const FormatException('Invalid student timeline response.');
    }
    final now = DateTime.now();
    return rawItems
        .map((raw) {
          final item = _asMap(raw);
          final id = item['sessionId'];
          final group = item['groupName'];
          final start = item['startTime'];
          final end = item['endTime'];
          final cancelled = item['isCancelled'];
          final startTime = start is String ? DateTime.tryParse(start) : null;
          final endTime = end is String ? DateTime.tryParse(end) : null;
          if (id is! String ||
              group is! String ||
              startTime == null ||
              endTime == null ||
              cancelled is! bool) {
            throw const FormatException('Invalid timeline session.');
          }
          return StudentTodaySession(
            sessionId: id,
            groupName: group,
            startTime: startTime.toLocal(),
            endTime: endTime.toLocal(),
            isCancelled: cancelled,
          );
        })
        .where(
          (session) =>
              !session.isCancelled &&
              session.startTime.isBefore(now.add(const Duration(days: 1))) &&
              session.endTime.isAfter(DateTime(now.year, now.month, now.day)),
        )
        .toList(growable: false)
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  Map<String, Object?> _sessionJson(StudentTodaySession session) => {
    'sessionId': session.sessionId,
    'groupName': session.groupName,
    'startTime': session.startTime.toIso8601String(),
    'endTime': session.endTime.toIso8601String(),
    'isCancelled': session.isCancelled,
  };

  StudentTodaySession _parseCachedSession(Map<String, Object?> json) {
    final id = json['sessionId'];
    final group = json['groupName'];
    final start = json['startTime'];
    final end = json['endTime'];
    if (id is! String ||
        group is! String ||
        start is! String ||
        end is! String) {
      throw const FormatException('Invalid cached student session.');
    }
    return StudentTodaySession(
      sessionId: id,
      groupName: group,
      startTime: DateTime.parse(start),
      endTime: DateTime.parse(end),
      isCancelled: false,
    );
  }

  List<StudentWeeklySlot> _parseWeeklySlots(Map<String, Object?> json) {
    final rawGroups = json['groups'];
    if (json['timeZoneId'] is! String || rawGroups is! List<Object?>) {
      throw const FormatException('Invalid weekly schedule response.');
    }
    final slots = <StudentWeeklySlot>[];
    for (final rawGroup in rawGroups) {
      final group = _asMap(rawGroup);
      final groupName = group['groupName'];
      final rawSlots = group['slots'];
      if (groupName is! String || rawSlots is! List<Object?>) {
        throw const FormatException('Invalid weekly group schedule.');
      }
      for (final rawSlot in rawSlots) {
        final slot = _asMap(rawSlot);
        final day = _weekdayIndex(slot['day']);
        if (day == null) throw const FormatException('Invalid weekday.');
        final start = slot['startTime'];
        final duration = slot['durationMinutes'];
        if (start is! String || duration is! int) {
          throw const FormatException('Invalid weekly schedule slot.');
        }
        final parts = start.split(':');
        if (parts.length < 2) throw const FormatException('Invalid time slot.');
        final hour = int.tryParse(parts[0]);
        final minute = int.tryParse(parts[1]);
        if (hour == null || minute == null) {
          throw const FormatException('Invalid time slot.');
        }
        slots.add(
          StudentWeeklySlot(
            day: day,
            groupName: groupName,
            startTime: TimeOfDayValue(hour: hour, minute: minute),
            durationMinutes: duration,
          ),
        );
      }
    }
    return slots;
  }

  int? _weekdayIndex(Object? day) {
    const backendToDartWeekday = <int>[7, 1, 2, 3, 4, 5, 6];
    if (day is int) {
      return day >= 0 && day < backendToDartWeekday.length ? day : null;
    }
    if (day is String) {
      final index = const [
        'sunday',
        'monday',
        'tuesday',
        'wednesday',
        'thursday',
        'friday',
        'saturday',
      ].indexOf(day.toLowerCase());
      return index < 0 ? null : index;
    }
    return null;
  }

  Map<String, Object?> _asMap(Object? value) {
    if (value is! Map<Object?, Object?>) {
      throw const FormatException('Expected an object response.');
    }
    final map = <String, Object?>{};
    for (final entry in value.entries) {
      if (entry.key is! String) {
        throw const FormatException('Invalid JSON key.');
      }
      map[entry.key! as String] = entry.value;
    }
    return map;
  }
}
