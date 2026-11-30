import '../../groups_students/domain/groups_students_models.dart';
import '../domain/schedule_models.dart';

enum ScheduleLoadStatus { initial, loading, success, failure }

class ScheduleState {
  const ScheduleState({
    required this.from,
    required this.to,
    this.sessionsStatus = ScheduleLoadStatus.initial,
    this.sessions = const [],
    this.page = 0,
    this.hasMore = false,
    this.totalCount = 0,
    this.sessionsError,
    this.groupsStatus = ScheduleLoadStatus.initial,
    this.groups = const [],
    this.groupsError,
    this.selectedGroupId,
    this.isLoadingMore = false,
    this.isMutating = false,
    this.actionError,
    this.actionErrorCode,
    this.actionSucceeded = false,
    this.bulkResult,
  });

  final DateTime from;
  final DateTime to;
  final ScheduleLoadStatus sessionsStatus;
  final List<ScheduleSession> sessions;
  final int page;
  final bool hasMore;
  final int totalCount;
  final String? sessionsError;
  final ScheduleLoadStatus groupsStatus;
  final List<GroupProfile> groups;
  final String? groupsError;
  final String? selectedGroupId;
  final bool isLoadingMore;
  final bool isMutating;
  final String? actionError;
  final String? actionErrorCode;
  final bool actionSucceeded;
  final BulkScheduleResult? bulkResult;

  factory ScheduleState.initial() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return ScheduleState(
      from: today,
      to: today.add(const Duration(days: 13, hours: 23, minutes: 59)),
    );
  }

  ScheduleState copyWith({
    DateTime? from,
    DateTime? to,
    ScheduleLoadStatus? sessionsStatus,
    List<ScheduleSession>? sessions,
    int? page,
    bool? hasMore,
    int? totalCount,
    String? sessionsError,
    bool clearSessionsError = false,
    ScheduleLoadStatus? groupsStatus,
    List<GroupProfile>? groups,
    String? groupsError,
    bool clearGroupsError = false,
    String? selectedGroupId,
    bool clearSelectedGroup = false,
    bool? isLoadingMore,
    bool? isMutating,
    String? actionError,
    String? actionErrorCode,
    bool clearActionError = false,
    bool? actionSucceeded,
    BulkScheduleResult? bulkResult,
    bool clearBulkResult = false,
  }) => ScheduleState(
    from: from ?? this.from,
    to: to ?? this.to,
    sessionsStatus: sessionsStatus ?? this.sessionsStatus,
    sessions: sessions ?? this.sessions,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    totalCount: totalCount ?? this.totalCount,
    sessionsError: clearSessionsError
        ? null
        : sessionsError ?? this.sessionsError,
    groupsStatus: groupsStatus ?? this.groupsStatus,
    groups: groups ?? this.groups,
    groupsError: clearGroupsError ? null : groupsError ?? this.groupsError,
    selectedGroupId: clearSelectedGroup
        ? null
        : selectedGroupId ?? this.selectedGroupId,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    isMutating: isMutating ?? this.isMutating,
    actionError: clearActionError ? null : actionError ?? this.actionError,
    actionErrorCode: clearActionError
        ? null
        : actionErrorCode ?? this.actionErrorCode,
    actionSucceeded: actionSucceeded ?? this.actionSucceeded,
    bulkResult: clearBulkResult ? null : bulkResult ?? this.bulkResult,
  );
}
