import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../domain/groups_students_models.dart';
import '../domain/groups_students_repository.dart';

enum FeatureLoadStatus { initial, loading, success, failure }

enum FeatureActionStatus { idle, saving, success, failure }

class GroupsStudentsState {
  const GroupsStudentsState({
    this.groupsStatus = FeatureLoadStatus.initial,
    this.groups = const [],
    this.groupsPage = 0,
    this.groupsHasMore = false,
    this.groupsError,
    this.studentsStatus = FeatureLoadStatus.initial,
    this.students = const [],
    this.studentsPage = 0,
    this.studentsHasMore = false,
    this.studentsError,
    this.studentStatusFilter,
    this.studentGroupFilter,
    this.group,
    this.groupStatus = FeatureLoadStatus.initial,
    this.studentDetails,
    this.studentDetailsStatus = FeatureLoadStatus.initial,
    this.joinCodes,
    this.joinCodesStatus = FeatureLoadStatus.initial,
    this.actionStatus = FeatureActionStatus.idle,
    this.errorMessage,
    this.errorCode,
  });

  final FeatureLoadStatus groupsStatus;
  final List<GroupProfile> groups;
  final int groupsPage;
  final bool groupsHasMore;
  final String? groupsError;
  final FeatureLoadStatus studentsStatus;
  final List<StudentProfile> students;
  final int studentsPage;
  final bool studentsHasMore;
  final String? studentsError;
  final StudentMembershipStatus? studentStatusFilter;
  final String? studentGroupFilter;
  final GroupProfile? group;
  final FeatureLoadStatus groupStatus;
  final StudentDetails? studentDetails;
  final FeatureLoadStatus studentDetailsStatus;
  final GroupJoinCodes? joinCodes;
  final FeatureLoadStatus joinCodesStatus;
  final FeatureActionStatus actionStatus;
  final String? errorMessage;
  final String? errorCode;

  GroupsStudentsState copyWith({
    FeatureLoadStatus? groupsStatus,
    List<GroupProfile>? groups,
    int? groupsPage,
    bool? groupsHasMore,
    String? groupsError,
    bool clearGroupsError = false,
    FeatureLoadStatus? studentsStatus,
    List<StudentProfile>? students,
    int? studentsPage,
    bool? studentsHasMore,
    String? studentsError,
    bool clearStudentsError = false,
    StudentMembershipStatus? studentStatusFilter,
    bool clearStudentStatusFilter = false,
    String? studentGroupFilter,
    bool clearStudentGroupFilter = false,
    GroupProfile? group,
    bool clearGroup = false,
    FeatureLoadStatus? groupStatus,
    StudentDetails? studentDetails,
    bool clearStudentDetails = false,
    FeatureLoadStatus? studentDetailsStatus,
    GroupJoinCodes? joinCodes,
    bool clearJoinCodes = false,
    FeatureLoadStatus? joinCodesStatus,
    FeatureActionStatus? actionStatus,
    String? errorMessage,
    String? errorCode,
    bool clearError = false,
  }) => GroupsStudentsState(
    groupsStatus: groupsStatus ?? this.groupsStatus,
    groups: groups ?? this.groups,
    groupsPage: groupsPage ?? this.groupsPage,
    groupsHasMore: groupsHasMore ?? this.groupsHasMore,
    groupsError: clearGroupsError ? null : groupsError ?? this.groupsError,
    studentsStatus: studentsStatus ?? this.studentsStatus,
    students: students ?? this.students,
    studentsPage: studentsPage ?? this.studentsPage,
    studentsHasMore: studentsHasMore ?? this.studentsHasMore,
    studentsError: clearStudentsError
        ? null
        : studentsError ?? this.studentsError,
    studentStatusFilter: clearStudentStatusFilter
        ? null
        : studentStatusFilter ?? this.studentStatusFilter,
    studentGroupFilter: clearStudentGroupFilter
        ? null
        : studentGroupFilter ?? this.studentGroupFilter,
    group: clearGroup ? null : group ?? this.group,
    groupStatus: groupStatus ?? this.groupStatus,
    studentDetails: clearStudentDetails
        ? null
        : studentDetails ?? this.studentDetails,
    studentDetailsStatus: studentDetailsStatus ?? this.studentDetailsStatus,
    joinCodes: clearJoinCodes ? null : joinCodes ?? this.joinCodes,
    joinCodesStatus: joinCodesStatus ?? this.joinCodesStatus,
    actionStatus: actionStatus ?? this.actionStatus,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    errorCode: clearError ? null : errorCode ?? this.errorCode,
  );
}

class GroupsStudentsCubit extends Cubit<GroupsStudentsState> {
  GroupsStudentsCubit(this._repository) : super(const GroupsStudentsState());

  static const _pageSize = 20;
  static const roomConflictErrorCode =
      'Schedule.RoomConflictConfirmationRequired';

  final GroupsStudentsRepository _repository;

  Future<void> loadInitial() async {
    await Future.wait([loadGroups(), loadStudents()]);
  }

  Future<void> loadGroups({bool append = false}) async {
    if (state.groupsStatus == FeatureLoadStatus.loading || isClosed) return;
    final page = append ? state.groupsPage + 1 : 1;
    emit(
      state.copyWith(
        groupsStatus: FeatureLoadStatus.loading,
        clearGroupsError: true,
      ),
    );
    try {
      final result = await _repository.loadGroups(
        PageRequest(page: page, pageSize: _pageSize),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            groupsStatus: FeatureLoadStatus.success,
            groups: append ? [...state.groups, ...result.items] : result.items,
            groupsPage: result.page,
            groupsHasMore: result.hasMore,
            clearGroupsError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            groupsStatus: FeatureLoadStatus.failure,
            groupsError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadStudents({
    StudentMembershipStatus? status,
    String? groupId,
    bool append = false,
    bool keepFilters = false,
  }) async {
    if (state.studentsStatus == FeatureLoadStatus.loading || isClosed) return;
    final selectedStatus = keepFilters ? state.studentStatusFilter : status;
    final selectedGroup = keepFilters ? state.studentGroupFilter : groupId;
    final page = append ? state.studentsPage + 1 : 1;
    emit(
      state.copyWith(
        studentsStatus: FeatureLoadStatus.loading,
        studentStatusFilter: selectedStatus,
        clearStudentStatusFilter: selectedStatus == null,
        studentGroupFilter: selectedGroup,
        clearStudentGroupFilter: selectedGroup == null,
        clearStudentsError: true,
      ),
    );
    try {
      final result = await _repository.loadStudents(
        PageRequest(page: page, pageSize: _pageSize),
        status: selectedStatus,
        groupId: selectedGroup,
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            studentsStatus: FeatureLoadStatus.success,
            students: append
                ? [...state.students, ...result.items]
                : result.items,
            studentsPage: result.page,
            studentsHasMore: result.hasMore,
            clearStudentsError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            studentsStatus: FeatureLoadStatus.failure,
            studentsError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadGroup(String groupId) async {
    if (isClosed) return;
    emit(
      state.copyWith(groupStatus: FeatureLoadStatus.loading, clearError: true),
    );
    try {
      final group = await _repository.loadGroup(groupId);
      if (!isClosed) {
        emit(
          state.copyWith(group: group, groupStatus: FeatureLoadStatus.success),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            groupStatus: FeatureLoadStatus.failure,
            errorMessage: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadStudentDetails(String studentId) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        studentDetailsStatus: FeatureLoadStatus.loading,
        clearError: true,
      ),
    );
    try {
      final details = await _repository.loadStudentDetails(studentId);
      if (!isClosed) {
        emit(
          state.copyWith(
            studentDetails: details,
            studentDetailsStatus: FeatureLoadStatus.success,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            studentDetailsStatus: FeatureLoadStatus.failure,
            errorMessage: _message(error),
          ),
        );
      }
    }
  }

  Future<void> loadJoinCodes(String groupId) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        joinCodesStatus: FeatureLoadStatus.loading,
        clearError: true,
      ),
    );
    try {
      final codes = await _repository.loadJoinCodes(groupId);
      if (!isClosed) {
        emit(
          state.copyWith(
            joinCodes: codes,
            joinCodesStatus: FeatureLoadStatus.success,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            joinCodesStatus: FeatureLoadStatus.failure,
            errorMessage: _message(error),
          ),
        );
      }
    }
  }

  Future<bool> saveGroup(
    GroupWriteRequest request, {
    String? groupId,
    required bool isActive,
    bool confirmRoomConflicts = false,
  }) => _action(() async {
    final group = groupId == null
        ? await _repository.createGroup(
            request,
            confirmRoomConflicts: confirmRoomConflicts,
          )
        : await _repository.updateGroup(
            groupId,
            request,
            isActive: isActive,
            confirmRoomConflicts: confirmRoomConflicts,
          );
    emit(state.copyWith(group: group, groupStatus: FeatureLoadStatus.success));
  });

  Future<bool> saveSchedule(
    String groupId,
    List<GroupSlot> slots, {
    DateTime? effectiveFrom,
    bool confirmRoomConflicts = false,
  }) => _action(() async {
    final group = await _repository.updateGroupSchedule(
      groupId,
      slots,
      effectiveFrom: effectiveFrom,
      confirmRoomConflicts: confirmRoomConflicts,
    );
    emit(state.copyWith(group: group, groupStatus: FeatureLoadStatus.success));
  });

  Future<bool> saveJoinCodes(
    String groupId, {
    required bool staticEnabled,
    required bool dynamicEnabled,
    bool rotateStaticCode = false,
    bool rotateDynamicCode = false,
  }) => _action(() async {
    final codes = await _repository.updateJoinCodes(
      groupId,
      staticEnabled: staticEnabled,
      dynamicEnabled: dynamicEnabled,
      rotateStaticCode: rotateStaticCode,
      rotateDynamicCode: rotateDynamicCode,
    );
    emit(
      state.copyWith(
        joinCodes: codes,
        joinCodesStatus: FeatureLoadStatus.success,
      ),
    );
  });

  Future<bool> changeStudentStatus(
    String studentId,
    StudentMembershipStatus currentStatus,
    String reason,
  ) => _action(() async {
    switch (currentStatus) {
      case StudentMembershipStatus.active:
        await _repository.blacklistStudent(studentId, reason);
      case StudentMembershipStatus.suspended:
        await _repository.unsuspendStudent(studentId, reason);
      case StudentMembershipStatus.blacklisted:
        await _repository.unblacklistStudent(studentId, reason);
    }
  });

  Future<bool> _action(Future<void> Function() operation) async {
    if (state.actionStatus == FeatureActionStatus.saving || isClosed) {
      return false;
    }
    emit(
      state.copyWith(
        actionStatus: FeatureActionStatus.saving,
        clearError: true,
      ),
    );
    try {
      await operation();
      if (!isClosed) {
        emit(
          state.copyWith(
            actionStatus: FeatureActionStatus.success,
            clearError: true,
          ),
        );
      }
      return true;
    } catch (error) {
      final failure = _failure(error);
      if (!isClosed) {
        emit(
          state.copyWith(
            actionStatus: FeatureActionStatus.failure,
            errorMessage: failure.errmessage,
            errorCode: failure.errorCode,
          ),
        );
      }
      return false;
    }
  }

  ServerFailure _failure(Object error) {
    if (error is DioException) return ServerFailure.fromDioException(error);
    if (error is FormatException) {
      return ServerFailure('وصلت بيانات غير صالحة من الخادم.');
    }
    return ServerFailure.unexpected();
  }

  String _message(Object error) => _failure(error).errmessage;
}
