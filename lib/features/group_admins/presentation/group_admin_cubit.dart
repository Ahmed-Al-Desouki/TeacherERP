import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/pagination.dart';
import '../domain/group_admin_models.dart';
import '../domain/group_admin_repository.dart';

enum GroupAdminLoadStatus { initial, loading, success, failure }

class GroupAdminState {
  const GroupAdminState({
    this.contextStatus = GroupAdminLoadStatus.initial,
    this.context,
    this.groupSessionStatus = GroupAdminLoadStatus.initial,
    this.groupSessionAttendance,
    this.groupSessionError,
    this.sessionAttendanceStatus = GroupAdminLoadStatus.initial,
    this.sessionAttendance,
    this.sessionAttendanceError,
    this.groupAdminsStatus = GroupAdminLoadStatus.initial,
    this.groupAdmins = const [],
    this.groupAdminsError,
    this.requestsStatus = GroupAdminLoadStatus.initial,
    this.requests,
    this.requestsError,
    this.requestStatusFilter,
    this.busyAction,
    this.errorMessage,
    this.lastChange,
  });

  final GroupAdminLoadStatus contextStatus;
  final GroupAdminContext? context;
  final GroupAdminLoadStatus groupSessionStatus;
  final PageResult<GroupAttendanceRecord>? groupSessionAttendance;
  final String? groupSessionError;
  final GroupAdminLoadStatus sessionAttendanceStatus;
  final PageResult<GroupAttendanceRecord>? sessionAttendance;
  final String? sessionAttendanceError;
  final GroupAdminLoadStatus groupAdminsStatus;
  final List<GroupAdminStudent> groupAdmins;
  final String? groupAdminsError;
  final GroupAdminLoadStatus requestsStatus;
  final PageResult<GroupAdminRequestItem>? requests;
  final String? requestsError;
  final GroupAdminRequestStatus? requestStatusFilter;
  final String? busyAction;
  final String? errorMessage;
  final GroupAdminChangeResult? lastChange;

  GroupAdminState copyWith({
    GroupAdminLoadStatus? contextStatus,
    GroupAdminContext? context,
    GroupAdminLoadStatus? groupSessionStatus,
    PageResult<GroupAttendanceRecord>? groupSessionAttendance,
    String? groupSessionError,
    bool clearGroupSessionError = false,
    GroupAdminLoadStatus? sessionAttendanceStatus,
    PageResult<GroupAttendanceRecord>? sessionAttendance,
    String? sessionAttendanceError,
    bool clearSessionAttendanceError = false,
    GroupAdminLoadStatus? groupAdminsStatus,
    List<GroupAdminStudent>? groupAdmins,
    String? groupAdminsError,
    bool clearGroupAdminsError = false,
    GroupAdminLoadStatus? requestsStatus,
    PageResult<GroupAdminRequestItem>? requests,
    String? requestsError,
    bool clearRequestsError = false,
    GroupAdminRequestStatus? requestStatusFilter,
    bool clearRequestStatusFilter = false,
    String? busyAction,
    bool clearBusyAction = false,
    String? errorMessage,
    bool clearError = false,
    GroupAdminChangeResult? lastChange,
    bool clearLastChange = false,
  }) => GroupAdminState(
    contextStatus: contextStatus ?? this.contextStatus,
    context: context ?? this.context,
    groupSessionStatus: groupSessionStatus ?? this.groupSessionStatus,
    groupSessionAttendance:
        groupSessionAttendance ?? this.groupSessionAttendance,
    groupSessionError: clearGroupSessionError
        ? null
        : groupSessionError ?? this.groupSessionError,
    sessionAttendanceStatus:
        sessionAttendanceStatus ?? this.sessionAttendanceStatus,
    sessionAttendance: sessionAttendance ?? this.sessionAttendance,
    sessionAttendanceError: clearSessionAttendanceError
        ? null
        : sessionAttendanceError ?? this.sessionAttendanceError,
    groupAdminsStatus: groupAdminsStatus ?? this.groupAdminsStatus,
    groupAdmins: groupAdmins ?? this.groupAdmins,
    groupAdminsError: clearGroupAdminsError
        ? null
        : groupAdminsError ?? this.groupAdminsError,
    requestsStatus: requestsStatus ?? this.requestsStatus,
    requests: requests ?? this.requests,
    requestsError: clearRequestsError
        ? null
        : requestsError ?? this.requestsError,
    requestStatusFilter: clearRequestStatusFilter
        ? null
        : requestStatusFilter ?? this.requestStatusFilter,
    busyAction: clearBusyAction ? null : busyAction ?? this.busyAction,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    lastChange: clearLastChange ? null : lastChange ?? this.lastChange,
  );
}

class GroupAdminCubit extends Cubit<GroupAdminState> {
  GroupAdminCubit(this._repository) : super(const GroupAdminState());

  final GroupAdminRepository _repository;
  bool _contextLoading = false;
  bool _sessionLoading = false;
  bool _groupSessionLoading = false;
  bool _adminsLoading = false;
  bool _requestsLoading = false;

  Future<void> loadMyContext() async {
    if (_contextLoading || isClosed) return;
    _contextLoading = true;
    emit(
      state.copyWith(
        contextStatus: GroupAdminLoadStatus.loading,
        clearError: true,
      ),
    );
    try {
      final context = await _repository.loadMyGroupAdminContext();
      if (isClosed) return;
      emit(
        state.copyWith(
          context: context,
          contextStatus: GroupAdminLoadStatus.success,
        ),
      );
      if (context.isGroupAdmin) await loadMyGroupSessionAttendance();
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            contextStatus: GroupAdminLoadStatus.failure,
            errorMessage: _message(error),
          ),
        );
      }
    } finally {
      _contextLoading = false;
    }
  }

  Future<void> loadMyGroupSessionAttendance({bool append = false}) async {
    if (_groupSessionLoading || isClosed) return;
    final previous = state.groupSessionAttendance;
    if (append && (previous == null || !previous.hasMore)) return;
    _groupSessionLoading = true;
    emit(
      state.copyWith(
        groupSessionStatus: GroupAdminLoadStatus.loading,
        clearGroupSessionError: true,
      ),
    );
    try {
      final next = await _repository.loadMyGroupSessionAttendance(
        PageRequest(page: append ? previous!.page + 1 : 1),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          groupSessionStatus: GroupAdminLoadStatus.success,
          groupSessionAttendance: append ? _append(previous, next) : next,
        ),
      );
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            groupSessionStatus: GroupAdminLoadStatus.failure,
            groupSessionError: _message(error),
          ),
        );
      }
    } finally {
      _groupSessionLoading = false;
    }
  }

  Future<void> loadSessionAttendance(
    String sessionId, {
    bool append = false,
  }) async {
    if (_sessionLoading || isClosed) return;
    final previous = state.sessionAttendance;
    if (append && (previous == null || !previous.hasMore)) return;
    _sessionLoading = true;
    emit(
      state.copyWith(
        sessionAttendanceStatus: GroupAdminLoadStatus.loading,
        clearSessionAttendanceError: true,
      ),
    );
    try {
      final next = await _repository.loadSessionAttendance(
        sessionId,
        PageRequest(page: append ? previous!.page + 1 : 1),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          sessionAttendanceStatus: GroupAdminLoadStatus.success,
          sessionAttendance: append ? _append(previous, next) : next,
        ),
      );
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            sessionAttendanceStatus: GroupAdminLoadStatus.failure,
            sessionAttendanceError: _message(error),
          ),
        );
      }
    } finally {
      _sessionLoading = false;
    }
  }

  Future<GroupAttendanceResult?> scanStudentCard({
    required String studentQrCode,
    required double latitude,
    required double longitude,
    required bool isMockLocation,
  }) async {
    if (state.busyAction != null || isClosed) return null;
    emit(state.copyWith(busyAction: 'groupScan', clearError: true));
    try {
      final result = await _repository.scanStudentCard(
        studentQrCode: studentQrCode,
        latitude: latitude,
        longitude: longitude,
        isMockLocation: isMockLocation,
      );
      if (!isClosed) {
        emit(state.copyWith(clearBusyAction: true));
        await loadMyGroupSessionAttendance();
      }
      return result;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
      return null;
    }
  }

  Future<GroupAttendanceResult?> recordManualAttendance({
    required String studentId,
    required String sessionId,
    String? reason,
  }) async {
    if (state.busyAction != null || isClosed) return null;
    emit(state.copyWith(busyAction: 'manualAttendance', clearError: true));
    try {
      final result = await _repository.recordManualAttendance(
        studentId: studentId,
        sessionId: sessionId,
        reason: reason,
      );
      if (!isClosed) {
        emit(state.copyWith(clearBusyAction: true));
        await loadSessionAttendance(sessionId);
      }
      return result;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
      return null;
    }
  }

  Future<void> loadGroupAdmins(String groupId) async {
    if (_adminsLoading || isClosed) return;
    _adminsLoading = true;
    emit(
      state.copyWith(
        groupAdminsStatus: GroupAdminLoadStatus.loading,
        clearGroupAdminsError: true,
      ),
    );
    try {
      final admins = await _repository.loadGroupAdmins(groupId);
      if (!isClosed) {
        emit(
          state.copyWith(
            groupAdmins: admins,
            groupAdminsStatus: GroupAdminLoadStatus.success,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            groupAdminsStatus: GroupAdminLoadStatus.failure,
            groupAdminsError: _message(error),
          ),
        );
      }
    } finally {
      _adminsLoading = false;
    }
  }

  Future<GroupAdminChangeResult?> changeGroupAdmin({
    required String groupId,
    required String studentId,
    required GroupAdminChangeType type,
  }) async {
    if (state.busyAction != null || isClosed) return null;
    emit(state.copyWith(busyAction: 'adminChange', clearError: true));
    try {
      final result = await _repository.changeGroupAdmin(
        groupId: groupId,
        studentId: studentId,
        type: type,
      );
      if (!isClosed) {
        emit(state.copyWith(lastChange: result, clearBusyAction: true));
        if (result.applied) await loadGroupAdmins(groupId);
      }
      return result;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
      return null;
    }
  }

  Future<void> loadRequests({
    GroupAdminRequestStatus? status,
    bool append = false,
  }) async {
    if (_requestsLoading || isClosed) return;
    final previous = state.requests;
    final effectiveStatus = append
        ? status ?? state.requestStatusFilter
        : status;
    if (append && (previous == null || !previous.hasMore)) return;
    _requestsLoading = true;
    emit(
      state.copyWith(
        requestsStatus: GroupAdminLoadStatus.loading,
        requestStatusFilter: effectiveStatus,
        clearRequestStatusFilter: effectiveStatus == null,
        clearRequestsError: true,
      ),
    );
    try {
      final next = await _repository.loadRequests(
        status: effectiveStatus,
        page: PageRequest(page: append ? previous!.page + 1 : 1),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            requestsStatus: GroupAdminLoadStatus.success,
            requests: append ? _append(previous, next) : next,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            requestsStatus: GroupAdminLoadStatus.failure,
            requestsError: _message(error),
          ),
        );
      }
    } finally {
      _requestsLoading = false;
    }
  }

  Future<bool> approveRequest(
    String requestId, {
    GroupAdminRequestStatus? status,
  }) => _resolveRequest(
    requestId,
    status: status ?? state.requestStatusFilter,
    action: 'approveRequest',
    resolve: () => _repository.approveRequest(requestId),
  );

  Future<bool> rejectRequest(
    String requestId, {
    required String? note,
    GroupAdminRequestStatus? status,
  }) => _resolveRequest(
    requestId,
    status: status ?? state.requestStatusFilter,
    action: 'rejectRequest',
    resolve: () => _repository.rejectRequest(requestId, note: note),
  );

  Future<bool> _resolveRequest(
    String requestId, {
    required GroupAdminRequestStatus? status,
    required String action,
    required Future<void> Function() resolve,
  }) async {
    if (state.busyAction != null || isClosed) return false;
    emit(state.copyWith(busyAction: action, clearError: true));
    try {
      await resolve();
      if (isClosed) return false;
      emit(state.copyWith(clearBusyAction: true));
      await loadRequests(status: status);
      return true;
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(clearBusyAction: true, errorMessage: _message(error)),
        );
      }
      return false;
    }
  }

  PageResult<T> _append<T>(PageResult<T>? previous, PageResult<T> next) =>
      PageResult<T>(
        items: [...?previous?.items, ...next.items],
        page: next.page,
        hasMore: next.hasMore,
        totalCount: next.totalCount,
      );

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    return ServerFailure.unexpected().errmessage;
  }
}
