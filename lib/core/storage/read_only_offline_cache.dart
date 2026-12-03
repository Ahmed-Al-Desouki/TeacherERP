import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CachedObject {
  final Map<String, Object?> value;
  final DateTime cachedAt;

  const CachedObject({required this.value, required this.cachedAt});
}

class CachedSchedule {
  final List<Map<String, Object?>> sessions;
  final DateTime cachedAt;

  const CachedSchedule({required this.sessions, required this.cachedAt});
}

/// Secure, read-only cache for student data that must remain available offline.
/// This storage never queues or performs remote writes.
class ReadOnlyOfflineCache {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: true),
  );

  static const String _studentCardPrefix = 'offline_student_card_';
  static const String _todaySchedulePrefix = 'offline_today_schedule_';
  static const String _studentWorkspacesPrefix = 'offline_student_workspaces_';

  Future<void> saveStudentCard({
    required String studentId,
    required String workspaceId,
    required Map<String, Object?> card,
  }) async {
    await _write(_studentCardKey(studentId, workspaceId), card);
  }

  Future<CachedObject?> readStudentCard({
    required String studentId,
    required String workspaceId,
  }) async {
    final record = await _read(_studentCardKey(studentId, workspaceId));
    if (record == null || record['data'] is! Map<String, Object?>) {
      return null;
    }

    final cachedAt = _readTimestamp(record['cachedAt']);
    final value = record['data'];
    if (cachedAt == null || value is! Map<String, Object?>) return null;
    return CachedObject(value: value, cachedAt: cachedAt);
  }

  Future<void> saveTodaySchedule({
    required String studentId,
    required String workspaceId,
    required List<Map<String, Object?>> sessions,
  }) async {
    await _write(_todayScheduleKey(studentId, workspaceId), sessions);
  }

  Future<CachedSchedule?> readTodaySchedule({
    required String studentId,
    required String workspaceId,
  }) async {
    final record = await _read(_todayScheduleKey(studentId, workspaceId));
    if (record == null) return null;

    final cachedAt = _readTimestamp(record['cachedAt']);
    final rawSessions = record['data'];
    if (cachedAt == null ||
        !_isToday(cachedAt) ||
        rawSessions is! List<Object?>) {
      return null;
    }

    final sessions = <Map<String, Object?>>[];
    for (final session in rawSessions) {
      if (session is! Map<String, Object?>) return null;
      sessions.add(session);
    }
    return CachedSchedule(sessions: sessions, cachedAt: cachedAt);
  }

  Future<void> saveStudentWorkspaces({
    required String studentId,
    required List<Map<String, Object?>> workspaces,
  }) async {
    await _write(_studentWorkspacesKey(studentId), workspaces);
  }

  Future<List<Map<String, Object?>>?> readStudentWorkspaces({
    required String studentId,
  }) async {
    final record = await _read(_studentWorkspacesKey(studentId));
    final rawWorkspaces = record?['data'];
    if (rawWorkspaces is! List<Object?>) return null;
    final workspaces = <Map<String, Object?>>[];
    for (final workspace in rawWorkspaces) {
      if (workspace is! Map<String, Object?>) return null;
      workspaces.add(workspace);
    }
    return workspaces;
  }

  Future<void> _write(String key, Object value) async {
    await _storage.write(
      key: key,
      value: jsonEncode({
        'cachedAt': DateTime.now().toIso8601String(),
        'data': value,
      }),
    );
  }

  Future<Map<String, Object?>?> _read(String key) async {
    final serialized = await _storage.read(key: key);
    if (serialized == null) return null;

    try {
      final Object? decoded = jsonDecode(serialized);
      if (decoded is! Map<Object?, Object?>) return null;
      final normalized = _normalizeJson(decoded);
      if (normalized is Map<String, Object?>) return normalized;
    } on FormatException {
      await _storage.delete(key: key);
    }
    return null;
  }

  Object? _normalizeJson(Object? value) {
    if (value == null || value is String || value is num || value is bool) {
      return value;
    }
    if (value is List<Object?>) {
      return value.map(_normalizeJson).toList(growable: false);
    }
    if (value is Map<Object?, Object?>) {
      final normalized = <String, Object?>{};
      for (final entry in value.entries) {
        final key = entry.key;
        if (key is! String) throw const FormatException('Invalid cache key.');
        normalized[key] = _normalizeJson(entry.value);
      }
      return normalized;
    }
    throw const FormatException('Invalid cached value.');
  }

  DateTime? _readTimestamp(Object? value) {
    if (value is! String) return null;
    return DateTime.tryParse(value);
  }

  bool _isToday(DateTime timestamp) {
    final cachedDate = timestamp.toLocal();
    final today = DateTime.now();
    return cachedDate.year == today.year &&
        cachedDate.month == today.month &&
        cachedDate.day == today.day;
  }

  String _studentCardKey(String studentId, String workspaceId) =>
      '$_studentCardPrefix${_studentKeyPart(studentId)}_${_studentKeyPart(workspaceId)}';

  String _todayScheduleKey(String studentId, String workspaceId) =>
      '$_todaySchedulePrefix${_studentKeyPart(studentId)}_${_studentKeyPart(workspaceId)}';

  String _studentWorkspacesKey(String studentId) =>
      '$_studentWorkspacesPrefix${_studentKeyPart(studentId)}';

  String _studentKeyPart(String studentId) {
    final normalizedId = studentId.trim();
    if (normalizedId.isEmpty) {
      throw ArgumentError.value(studentId, 'studentId', 'Must not be empty.');
    }
    return Uri.encodeComponent(normalizedId);
  }
}
