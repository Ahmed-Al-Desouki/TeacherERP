import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/session_manager.dart';
import '../domain/workspace_models.dart';
import '../domain/workspace_repository.dart';

enum WorkspaceLoadStatus { initial, loading, success, failure }

class WorkspaceState {
  const WorkspaceState({
    this.status = WorkspaceLoadStatus.initial,
    this.teachers = const [],
    this.centers = const [],
    this.dashboard,
    this.unreadCount,
    this.workspaceSelectionRequired = false,
    this.selectedCenterId,
    this.centerFilterLoading = false,
    this.centerFilterError,
    this.message,
  });

  final WorkspaceLoadStatus status;
  final List<TeacherWorkspace> teachers;
  final List<CenterWorkspace> centers;
  final RoleDashboard? dashboard;
  final int? unreadCount;
  final bool workspaceSelectionRequired;
  final String? selectedCenterId;
  final bool centerFilterLoading;
  final String? centerFilterError;
  final String? message;

  WorkspaceState copyWith({
    WorkspaceLoadStatus? status,
    List<TeacherWorkspace>? teachers,
    List<CenterWorkspace>? centers,
    RoleDashboard? dashboard,
    int? unreadCount,
    bool? workspaceSelectionRequired,
    String? selectedCenterId,
    bool clearSelectedCenter = false,
    bool? centerFilterLoading,
    String? centerFilterError,
    bool clearCenterFilterError = false,
    String? message,
  }) => WorkspaceState(
    status: status ?? this.status,
    teachers: teachers ?? this.teachers,
    centers: centers ?? this.centers,
    dashboard: dashboard ?? this.dashboard,
    unreadCount: unreadCount ?? this.unreadCount,
    workspaceSelectionRequired:
        workspaceSelectionRequired ?? this.workspaceSelectionRequired,
    selectedCenterId: clearSelectedCenter
        ? null
        : selectedCenterId ?? this.selectedCenterId,
    centerFilterLoading: centerFilterLoading ?? this.centerFilterLoading,
    centerFilterError: clearCenterFilterError
        ? null
        : centerFilterError ?? this.centerFilterError,
    message: message,
  );
}

class WorkspaceCubit extends Cubit<WorkspaceState> {
  WorkspaceCubit(this._repository, this._session)
    : super(const WorkspaceState());

  final WorkspaceRepository _repository;
  final SessionManager _session;
  bool _loading = false;

  Future<void> load({
    required bool administrator,
    required bool teacherDashboardEnabled,
    required bool tenantWorkspaceEnabled,
  }) async {
    if (_loading || isClosed) return;
    _loading = true;
    emit(
      state.copyWith(
        status: WorkspaceLoadStatus.loading,
        clearSelectedCenter: true,
        centerFilterLoading: false,
        clearCenterFilterError: true,
        message: null,
      ),
    );
    try {
      final teachersFuture = _repository.loadTeachers();
      final centersFuture = _repository.loadCenters();
      final unreadFuture = _repository
          .loadUnreadNotificationCount()
          .then<int?>((count) => count)
          .catchError((Object _) => null);
      final results = await Future.wait<Object?>([
        teachersFuture,
        centersFuture,
        unreadFuture,
      ]);
      final teachers = results[0]! as List<TeacherWorkspace>;
      var workspaceSelectionRequired = false;
      RoleDashboard? dashboard;
      if (administrator) {
        dashboard = await _repository.loadDashboard(administrator: true);
      } else if (tenantWorkspaceEnabled) {
        final expectedRole = _session.isTenantStaff
            ? 'assistant'
            : _session.isTenantStudent
            ? 'student'
            : 'owner';
        final eligible = teachers
            .where(
              (workspace) =>
                  workspace.role.toLowerCase() == expectedRole &&
                  workspace.membershipStatus.toLowerCase() == 'active' &&
                  workspace.status.toLowerCase() == 'active',
            )
            .toList(growable: false);
        var selectedId = await _session.activeWorkspaceId;
        if (!eligible.any((workspace) => workspace.id == selectedId)) {
          selectedId = null;
        }
        if (selectedId == null && eligible.length == 1) {
          selectedId = eligible.single.id;
          await _session.selectWorkspace(selectedId);
        }
        if (teacherDashboardEnabled && selectedId != null) {
          dashboard = await _repository.loadDashboard(administrator: false);
        } else {
          workspaceSelectionRequired = eligible.length > 1;
        }
      }
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.success,
          teachers: teachers,
          centers: results[1]! as List<CenterWorkspace>,
          dashboard: dashboard,
          unreadCount: results[2] as int?,
          workspaceSelectionRequired: workspaceSelectionRequired,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.failure,
          message: _message(error),
        ),
      );
    } finally {
      _loading = false;
    }
  }

  Future<void> selectTeacher(String id) async {
    if (id.isEmpty || isClosed) return;
    emit(
      state.copyWith(
        status: WorkspaceLoadStatus.loading,
        clearSelectedCenter: true,
        centerFilterLoading: false,
        clearCenterFilterError: true,
        message: null,
      ),
    );
    try {
      await _session.selectWorkspace(id);
      await _repository.reloadCurrentTeacher();
      final dashboard = _session.isTenantOwner
          ? await _repository.loadDashboard(administrator: false)
          : null;
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.success,
          dashboard: dashboard,
          workspaceSelectionRequired: false,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.failure,
          message: _message(error),
        ),
      );
    }
  }

  Future<void> selectCenter(String? centerId) async {
    if (!_session.isTenantOwner || isClosed || state.centerFilterLoading) {
      return;
    }
    if (centerId == state.selectedCenterId) return;
    if (centerId != null &&
        !state.centers.any((center) => center.id == centerId)) {
      return;
    }

    emit(
      state.copyWith(centerFilterLoading: true, clearCenterFilterError: true),
    );
    try {
      final dashboard = await _repository.loadDashboard(
        administrator: false,
        centerId: centerId,
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            dashboard: dashboard,
            selectedCenterId: centerId,
            centerFilterLoading: false,
            clearCenterFilterError: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            centerFilterLoading: false,
            centerFilterError: _message(error),
          ),
        );
      }
    }
  }

  Future<void> refreshCenters() async {
    if (isClosed) return;
    try {
      final centers = await _repository.loadCenters();
      if (!isClosed) emit(state.copyWith(centers: centers));
    } catch (error) {
      if (!isClosed) emit(state.copyWith(message: _message(error)));
    }
  }

  Future<void> refreshTeachers() async {
    if (isClosed) return;
    try {
      final teachers = await _repository.loadTeachers();
      if (!isClosed) emit(state.copyWith(teachers: teachers));
    } catch (error) {
      if (!isClosed) emit(state.copyWith(message: _message(error)));
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    if (error is FormatException) return 'وصلت بيانات غير صالحة من الخادم.';
    return ServerFailure.unexpected().errmessage;
  }
}
