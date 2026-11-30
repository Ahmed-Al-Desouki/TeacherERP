import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/schedule_models.dart';

class ScheduleRemoteDataSource {
  const ScheduleRemoteDataSource(this._api);

  final ApiService _api;

  Future<PageResult<ScheduleSession>> loadSessions({
    required DateTime from,
    required DateTime to,
    String? groupId,
    PageRequest page = const PageRequest(),
  }) async {
    final query = <String, Object?>{
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
      ...page.toQueryParameters(),
    };
    if (groupId != null && groupId.isNotEmpty) query['groupId'] = groupId;
    return SchedulePage.fromJson(
      requireScheduleJson(
        await _api.get(ApiConstants.scheduleSessions, queryParameters: query),
      ),
    ).toPageResult();
  }

  Future<ScheduleSessionResult> addExtraSession({
    required String groupId,
    required DateTime startTime,
    required int durationMinutes,
    bool confirmRoomConflicts = false,
  }) async => _sessionResult(
    await _api.post(ApiConstants.scheduleSessions, {
      'groupId': groupId,
      'startTime': startTime.toUtc().toIso8601String(),
      'durationMinutes': durationMinutes,
      'confirmRoomConflicts': confirmRoomConflicts,
    }),
  );

  Future<ScheduleSessionResult> rescheduleSession({
    required String sessionId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) async => _sessionResult(
    await _api.put(
      '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/reschedule',
      {
        'newStartTime': newStartTime.toUtc().toIso8601String(),
        'durationMinutes': durationMinutes,
        'confirmRoomConflicts': confirmRoomConflicts,
      },
    ),
  );

  Future<ScheduleSessionResult> moveSession({
    required String sessionId,
    required String targetGroupId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) async => _sessionResult(
    await _api.post(
      '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/move',
      {
        'targetGroupId': targetGroupId,
        'newStartTime': newStartTime.toUtc().toIso8601String(),
        'durationMinutes': durationMinutes,
        'confirmRoomConflicts': confirmRoomConflicts,
      },
    ),
  );

  Future<ScheduleSessionResult> cancelSession({
    required String sessionId,
    String? reason,
  }) async => _sessionResult(
    await _api.post(
      '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/cancel',
      {'reason': reason?.trim().isEmpty ?? true ? null : reason!.trim()},
    ),
  );

  Future<ScheduleSessionResult> restoreSession({
    required String sessionId,
    bool confirmRoomConflicts = false,
  }) async => _sessionResult(
    await _api.post(
      '${ApiConstants.scheduleSessions}/${Uri.encodeComponent(sessionId)}/restore'
      '${confirmRoomConflicts ? '?confirmRoomConflicts=true' : ''}',
    ),
  );

  Future<BulkScheduleResult> bulkCancelSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    String? reason,
  }) async => _bulkResult(
    await _api.post('${ApiConstants.scheduleSessions}/bulk-cancel', {
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
      'groupIds': groupIds,
      'reason': reason?.trim().isEmpty ?? true ? null : reason!.trim(),
    }),
  );

  Future<BulkScheduleResult> bulkShiftSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    required int shiftMinutes,
    bool confirmRoomConflicts = false,
  }) async => _bulkResult(
    await _api.post('${ApiConstants.scheduleSessions}/bulk-shift', {
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
      'groupIds': groupIds,
      'shiftMinutes': shiftMinutes,
      'confirmRoomConflicts': confirmRoomConflicts,
    }),
  );

  ScheduleSessionResult _sessionResult(Object? response) =>
      ScheduleSessionResult.fromJson(requireScheduleJson(response));

  BulkScheduleResult _bulkResult(Object? response) =>
      BulkScheduleResult.fromJson(requireScheduleJson(response));
}
