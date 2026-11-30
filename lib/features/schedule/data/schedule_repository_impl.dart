import '../../../core/utils/pagination.dart';
import '../domain/schedule_models.dart';
import '../domain/schedule_repository.dart';
import 'schedule_remote_data_source.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  const ScheduleRepositoryImpl(this._remote);

  final ScheduleRemoteDataSource _remote;

  @override
  Future<PageResult<ScheduleSession>> loadSessions({
    required DateTime from,
    required DateTime to,
    String? groupId,
    PageRequest page = const PageRequest(),
  }) => _remote.loadSessions(from: from, to: to, groupId: groupId, page: page);

  @override
  Future<ScheduleSessionResult> addExtraSession({
    required String groupId,
    required DateTime startTime,
    required int durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _remote.addExtraSession(
    groupId: groupId,
    startTime: startTime,
    durationMinutes: durationMinutes,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<ScheduleSessionResult> rescheduleSession({
    required String sessionId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _remote.rescheduleSession(
    sessionId: sessionId,
    newStartTime: newStartTime,
    durationMinutes: durationMinutes,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<ScheduleSessionResult> moveSession({
    required String sessionId,
    required String targetGroupId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _remote.moveSession(
    sessionId: sessionId,
    targetGroupId: targetGroupId,
    newStartTime: newStartTime,
    durationMinutes: durationMinutes,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<ScheduleSessionResult> cancelSession({
    required String sessionId,
    String? reason,
  }) => _remote.cancelSession(sessionId: sessionId, reason: reason);

  @override
  Future<ScheduleSessionResult> restoreSession({
    required String sessionId,
    bool confirmRoomConflicts = false,
  }) => _remote.restoreSession(
    sessionId: sessionId,
    confirmRoomConflicts: confirmRoomConflicts,
  );

  @override
  Future<BulkScheduleResult> bulkCancelSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    String? reason,
  }) => _remote.bulkCancelSessions(
    from: from,
    to: to,
    groupIds: groupIds,
    reason: reason,
  );

  @override
  Future<BulkScheduleResult> bulkShiftSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    required int shiftMinutes,
    bool confirmRoomConflicts = false,
  }) => _remote.bulkShiftSessions(
    from: from,
    to: to,
    groupIds: groupIds,
    shiftMinutes: shiftMinutes,
    confirmRoomConflicts: confirmRoomConflicts,
  );
}
