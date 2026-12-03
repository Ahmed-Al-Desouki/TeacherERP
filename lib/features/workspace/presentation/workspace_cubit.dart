import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/networking/network_failure_utils.dart';
import '../../../core/storage/read_only_offline_cache.dart';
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
    this.isOffline = false,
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
  final bool isOffline;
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
    bool? isOffline,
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
    isOffline: isOffline ?? this.isOffline,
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
  WorkspaceCubit(this._repository, this._session, this._offlineCache)
    : super(const WorkspaceState());

  final WorkspaceRepository _repository;
  final SessionManager _session;
  final ReadOnlyOfflineCache _offlineCache;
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
      final student = _session.isTenantStudent;
      final teachersFuture = _repository.loadTeachers(
        timeout: student ? const Duration(seconds: 6) : null,
      );
      final centersFuture = student
          ? Future<List<CenterWorkspace>>.value(const [])
          : _repository.loadCenters();
      final unreadFuture = student
          ? Future<int?>.value(null)
          : _repository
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
        if (_session.isTenantStudent) {
          try {
            await _offlineCache.saveStudentWorkspaces(
              studentId: _session.userId,
              workspaces: eligible
                  .map(
                    (workspace) => {
                      'id': workspace.id,
                      'name': workspace.name,
                      'role': workspace.role,
                      'membershipStatus': workspace.membershipStatus,
                      'status': workspace.status,
                    },
                  )
                  .toList(growable: false),
            );
          } catch (_) {
            // Cache failures must not block the live workspace session.
          }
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
          isOffline: false,
        ),
      );
    } catch (error) {
      if (_session.isTenantStudent && isNetworkUnavailable(error)) {
        final activeId = await _session.activeWorkspaceId;
        final cachedWorkspaces = await _cachedStudentWorkspaces();
        final hasSavedSelection = cachedWorkspaces.any(
          (workspace) => workspace.id == activeId,
        );
        var selectedId = hasSavedSelection ? activeId : null;
        if (selectedId == null && cachedWorkspaces.length == 1) {
          selectedId = cachedWorkspaces.single.id;
          await _session.selectWorkspace(selectedId);
        }
        emit(
          state.copyWith(
            status: WorkspaceLoadStatus.success,
            teachers: cachedWorkspaces,
            centers: const [],
            unreadCount: 0,
            workspaceSelectionRequired:
                selectedId == null && cachedWorkspaces.isNotEmpty,
            isOffline: true,
            message: null,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.failure,
          message: _message(error),
          isOffline: false,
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
      if (state.isOffline || _session.isOfflineSession) {
        emit(
          state.copyWith(
            status: WorkspaceLoadStatus.success,
            workspaceSelectionRequired: false,
            isOffline: true,
            message: null,
          ),
        );
        return;
      }
      await _repository.reloadCurrentTeacher();
      final dashboard = _session.isTenantOwner
          ? await _repository.loadDashboard(administrator: false)
          : null;
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.success,
          dashboard: dashboard,
          workspaceSelectionRequired: false,
          isOffline: false,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: WorkspaceLoadStatus.failure,
          message: _message(error),
          isOffline: isNetworkUnavailable(error),
        ),
      );
    }
  }

  Future<List<TeacherWorkspace>> _cachedStudentWorkspaces() async {
    final cached = await _offlineCache.readStudentWorkspaces(
      studentId: _session.userId,
    );
    if (cached == null) return const [];
    final candidates = <TeacherWorkspace>[];
    for (final workspaceJson in cached) {
      try {
        final workspace = TeacherWorkspace.fromJson(workspaceJson);
        if (workspace.role.toLowerCase() == 'student' &&
            workspace.membershipStatus.toLowerCase() == 'active' &&
            workspace.status.toLowerCase() == 'active') {
          candidates.add(workspace);
        }
      } on FormatException {
        continue;
      }
    }
    final eligible = <TeacherWorkspace>[];
    for (final workspace in candidates) {
      final card = await _offlineCache.readStudentCard(
        studentId: _session.userId,
        workspaceId: workspace.id,
      );
      if (card != null) eligible.add(workspace);
    }
    return eligible;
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
