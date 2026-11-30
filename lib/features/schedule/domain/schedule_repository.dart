import '../../../core/utils/pagination.dart';
import 'schedule_models.dart';

abstract interface class ScheduleRepository {
  Future<PageResult<ScheduleSession>> loadSessions({
    required DateTime from,
    required DateTime to,
    String? groupId,
    PageRequest page = const PageRequest(),
  });

  Future<ScheduleSessionResult> addExtraSession({
    required String groupId,
    required DateTime startTime,
    required int durationMinutes,
    bool confirmRoomConflicts = false,
  });

  Future<ScheduleSessionResult> rescheduleSession({
    required String sessionId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  });

  Future<ScheduleSessionResult> moveSession({
    required String sessionId,
    required String targetGroupId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  });

  Future<ScheduleSessionResult> cancelSession({
    required String sessionId,
    String? reason,
  });

  Future<ScheduleSessionResult> restoreSession({
    required String sessionId,
    bool confirmRoomConflicts = false,
  });

  Future<BulkScheduleResult> bulkCancelSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    String? reason,
  });

  Future<BulkScheduleResult> bulkShiftSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    required int shiftMinutes,
    bool confirmRoomConflicts = false,
  });
}
