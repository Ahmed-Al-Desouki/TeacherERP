import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../../groups_students/domain/groups_students_models.dart';
import '../../groups_students/domain/groups_students_repository.dart';
import '../domain/schedule_models.dart';
import '../domain/schedule_repository.dart';
import 'schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit(this._repository, this._groupsRepository)
    : super(ScheduleState.initial());

  static const pageSize = 20;
  static const roomConflictErrorCode =
      'Schedule.RoomConflictConfirmationRequired';

  final ScheduleRepository _repository;
  final GroupsStudentsRepository _groupsRepository;
  int _sessionRequestId = 0;

  Future<void> loadInitial() async {
    await Future.wait([loadGroups(), refresh()]);
  }

  Future<void> loadGroups() async {
    if (isClosed || state.groupsStatus == ScheduleLoadStatus.loading) return;
    emit(
      state.copyWith(
        groupsStatus: ScheduleLoadStatus.loading,
        clearGroupsError: true,
      ),
    );
    try {
      final groups = <GroupProfile>[];
      var page = 1;
      var hasMore = true;
      while (hasMore && !isClosed) {
        final result = await _groupsRepository.loadGroups(
          PageRequest(page: page, pageSize: pageSize),
        );
        if (result.page < page) {
          throw const FormatException('Groups pagination did not advance.');
        }
        groups.addAll(result.items);
        hasMore = result.hasMore && result.items.isNotEmpty;
        page = result.page + 1;
      }
      if (!isClosed) {
        emit(
          state.copyWith(
            groupsStatus: ScheduleLoadStatus.success,
            groups: List.unmodifiable(groups),
            clearGroupsError: true,
          ),
        );
      }
    } catch (error) {
      final failure = _failure(error);
      if (!isClosed) {
        emit(
          state.copyWith(
            groupsStatus: ScheduleLoadStatus.failure,
            groupsError: failure.errmessage,
          ),
        );
      }
    }
  }

  Future<void> refresh() => loadSessions(
    from: state.from,
    to: state.to,
    groupId: state.selectedGroupId,
  );

  Future<void> loadDashboardSessions({bool quiet = false}) {
    if (state.sessionsStatus == ScheduleLoadStatus.loading) {
      return Future<void>.value();
    }
    final nowUtc = DateTime.now().toUtc();
    return loadSessions(
      from: nowUtc.subtract(const Duration(hours: 8)),
      to: nowUtc.add(const Duration(hours: 1)),
      groupId: null,
      quiet: quiet,
    );
  }

  Future<void> setFilters({
    required DateTime from,
    required DateTime to,
    required String? groupId,
  }) => loadSessions(from: from, to: to, groupId: groupId);

  Future<void> loadSessions({
    required DateTime from,
    required DateTime to,
    required String? groupId,
    bool append = false,
    bool quiet = false,
  }) async {
    if (isClosed || (append && (state.isLoadingMore || !state.hasMore))) {
      return;
    }
    final requestId = ++_sessionRequestId;
    final page = append ? state.page + 1 : 1;
    emit(
      state.copyWith(
        from: from,
        to: to,
        selectedGroupId: groupId,
        clearSelectedGroup: groupId == null,
        sessionsStatus: quiet
            ? state.sessionsStatus
            : append || state.sessions.isNotEmpty
            ? ScheduleLoadStatus.success
            : ScheduleLoadStatus.loading,
        isLoadingMore: append,
        clearSessionsError: true,
      ),
    );
    try {
      final result = await _repository.loadSessions(
        from: from,
        to: to,
        groupId: groupId,
        page: PageRequest(page: page, pageSize: pageSize),
      );
      if (isClosed || requestId != _sessionRequestId) return;
      final items = append
          ? _appendUnique(state.sessions, result.items)
          : result.items;
      emit(
        state.copyWith(
          sessionsStatus: ScheduleLoadStatus.success,
          sessions: List.unmodifiable(items),
          page: result.page,
          hasMore: result.hasMore,
          totalCount:
              result.totalCount ??
              (append
                  ? state.totalCount + result.items.length
                  : result.items.length),
          isLoadingMore: false,
          clearSessionsError: true,
        ),
      );
    } catch (error) {
      final failure = _failure(error);
      if (isClosed || requestId != _sessionRequestId) return;
      emit(
        state.copyWith(
          sessionsStatus: state.sessions.isEmpty
              ? ScheduleLoadStatus.failure
              : ScheduleLoadStatus.success,
          isLoadingMore: false,
          sessionsError: failure.errmessage,
        ),
      );
    }
  }

  Future<bool> addExtraSession({
    required String groupId,
    required DateTime startTime,
    required int durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _mutate(
    () => _repository.addExtraSession(
      groupId: groupId,
      startTime: startTime,
      durationMinutes: durationMinutes,
      confirmRoomConflicts: confirmRoomConflicts,
    ),
  );

  Future<bool> rescheduleSession({
    required String sessionId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _mutate(
    () => _repository.rescheduleSession(
      sessionId: sessionId,
      newStartTime: newStartTime,
      durationMinutes: durationMinutes,
      confirmRoomConflicts: confirmRoomConflicts,
    ),
  );

  Future<bool> moveSession({
    required String sessionId,
    required String targetGroupId,
    required DateTime newStartTime,
    int? durationMinutes,
    bool confirmRoomConflicts = false,
  }) => _mutate(
    () => _repository.moveSession(
      sessionId: sessionId,
      targetGroupId: targetGroupId,
      newStartTime: newStartTime,
      durationMinutes: durationMinutes,
      confirmRoomConflicts: confirmRoomConflicts,
    ),
  );

  Future<bool> cancelSession({required String sessionId, String? reason}) =>
      _mutate(
        () => _repository.cancelSession(sessionId: sessionId, reason: reason),
      );

  Future<bool> restoreSession({
    required String sessionId,
    bool confirmRoomConflicts = false,
  }) => _mutate(
    () => _repository.restoreSession(
      sessionId: sessionId,
      confirmRoomConflicts: confirmRoomConflicts,
    ),
  );

  Future<bool> bulkCancelSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    String? reason,
  }) => _mutate(
    () => _repository.bulkCancelSessions(
      from: from,
      to: to,
      groupIds: groupIds,
      reason: reason,
    ),
  );

  Future<bool> bulkShiftSessions({
    required DateTime from,
    required DateTime to,
    List<String>? groupIds,
    required int shiftMinutes,
    bool confirmRoomConflicts = false,
  }) => _mutate(
    () => _repository.bulkShiftSessions(
      from: from,
      to: to,
      groupIds: groupIds,
      shiftMinutes: shiftMinutes,
      confirmRoomConflicts: confirmRoomConflicts,
    ),
  );

  Future<bool> _mutate(Future<Object> Function() request) async {
    if (isClosed || state.isMutating) return false;
    emit(
      state.copyWith(
        isMutating: true,
        actionSucceeded: false,
        clearActionError: true,
        clearBulkResult: true,
      ),
    );
    try {
      final result = await request();
      if (isClosed) return false;
      emit(
        state.copyWith(
          isMutating: false,
          actionSucceeded: true,
          bulkResult: result is BulkScheduleResult ? result : null,
        ),
      );
      await loadSessions(
        from: state.from,
        to: state.to,
        groupId: state.selectedGroupId,
        quiet: true,
      );
      return true;
    } catch (error) {
      final failure = _failure(error);
      if (!isClosed) {
        emit(
          state.copyWith(
            isMutating: false,
            actionError: failure.errmessage,
            actionErrorCode: failure.errorCode,
          ),
        );
      }
      return false;
    }
  }

  List<ScheduleSession> _appendUnique(
    List<ScheduleSession> current,
    List<ScheduleSession> next,
  ) {
    final ids = current.map((session) => session.id).toSet();
    return [...current, ...next.where((session) => ids.add(session.id))];
  }

  Failure _failure(Object error) {
    if (error is DioException) return ServerFailure.fromDioException(error);
    if (error is Failure) return error;
    return ServerFailure.unexpected();
  }
}
