import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/workspace_models.dart';
import '../domain/workspace_repository.dart';

enum WorkspaceManagementStatus { initial, loading, success, failure }

class WorkspaceManagementState {
  const WorkspaceManagementState({
    this.status = WorkspaceManagementStatus.initial,
    this.settings,
    this.teacherProfile,
    this.assistants = const [],
    this.attendance,
    this.centers = const [],
    this.centersErrorMessage,
    this.busyAction,
    this.errorMessage,
    this.createdAssistant,
  });

  final WorkspaceManagementStatus status;
  final TeacherWorkspaceSettings? settings;
  final TeacherWorkspaceProfile? teacherProfile;
  final List<AssistantTeamMember> assistants;
  final TeacherAttendanceSettings? attendance;
  final List<CenterWorkspace> centers;
  final String? centersErrorMessage;
  final String? busyAction;
  final String? errorMessage;
  final AssistantCreationResult? createdAssistant;

  WorkspaceManagementState copyWith({
    WorkspaceManagementStatus? status,
    TeacherWorkspaceSettings? settings,
    TeacherWorkspaceProfile? teacherProfile,
    List<AssistantTeamMember>? assistants,
    TeacherAttendanceSettings? attendance,
    List<CenterWorkspace>? centers,
    String? centersErrorMessage,
    bool clearCentersError = false,
    String? busyAction,
    bool clearBusyAction = false,
    String? errorMessage,
    bool clearError = false,
    AssistantCreationResult? createdAssistant,
    bool clearCreatedAssistant = false,
  }) => WorkspaceManagementState(
    status: status ?? this.status,
    settings: settings ?? this.settings,
    teacherProfile: teacherProfile ?? this.teacherProfile,
    assistants: assistants ?? this.assistants,
    attendance: attendance ?? this.attendance,
    centers: centers ?? this.centers,
    centersErrorMessage: clearCentersError
        ? null
        : centersErrorMessage ?? this.centersErrorMessage,
    busyAction: clearBusyAction ? null : busyAction ?? this.busyAction,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    createdAssistant: clearCreatedAssistant
        ? null
        : createdAssistant ?? this.createdAssistant,
  );
}

class WorkspaceManagementCubit extends Cubit<WorkspaceManagementState> {
  WorkspaceManagementCubit(this._repository)
    : super(const WorkspaceManagementState());

  final WorkspaceRepository _repository;
  bool _loading = false;

  Future<void> loadTeacherSettings() => _load(
    () async =>
        state.copyWith(settings: await _repository.loadTeacherSettings()),
  );

  Future<void> loadTeacherProfile() => _load(
    () async =>
        state.copyWith(teacherProfile: await _repository.loadTeacherProfile()),
  );

  Future<void> loadAssistants() => _load(() async {
    final assistants = await _repository.loadAssistants();
    final centers = await _repository.loadCenters();
    return state.copyWith(assistants: assistants, centers: centers);
  });

  Future<void> loadAttendanceSettings() => _load(() async {
    final attendance = await _repository.loadAttendanceSettings();
    try {
      final centers = await _repository.loadCenters();
      return state.copyWith(
        attendance: attendance,
        centers: centers,
        clearCentersError: true,
      );
    } catch (error) {
      return state.copyWith(
        attendance: attendance,
        centersErrorMessage: _message(error),
      );
    }
  });

  Future<void> loadCenters() async {
    if (isClosed) return;
    try {
      final centers = await _repository.loadCenters();
      if (!isClosed) {
        emit(state.copyWith(centers: centers, clearCentersError: true));
      }
    } catch (error) {
      if (!isClosed) {
        emit(state.copyWith(centersErrorMessage: _message(error)));
      }
    }
  }

  Future<void> saveTeacherSettings(TeacherWorkspaceSettings settings) =>
      _runAction('teacherSettings', () async {
        final updated = await _repository.updateTeacherSettings(settings);
        emit(state.copyWith(settings: updated));
      });

  Future<void> saveTeacherProfile(TeacherWorkspaceProfile profile) =>
      _runAction('teacherProfile', () async {
        await _repository.updateTeacherProfile(profile);
        emit(state.copyWith(teacherProfile: profile));
      });

  Future<void> saveAttendanceSettings(TeacherAttendanceSettings settings) =>
      _runAction('attendanceSettings', () async {
        final updated = await _repository.updateAttendanceSettings(settings);
        emit(state.copyWith(attendance: updated));
      });

  Future<void> regenerateStaticCode() => _runAction('regenerateCode', () async {
    final updated = await _repository.regenerateStaticAttendanceCode();
    emit(state.copyWith(attendance: updated));
  });

  Future<void> createAssistant({
    required String fullName,
    required String email,
  }) => _runAction('createAssistant', () async {
    final created = await _repository.createAssistant(
      fullName: fullName.trim(),
      email: email.trim(),
    );
    emit(state.copyWith(createdAssistant: created));
    await _refreshAssistants();
  });

  Future<void> resendWelcome(String userId) => _mutateTeam(
    'resendWelcome',
    () => _repository.resendAssistantWelcome(userId),
  );

  Future<void> setSuspended(String userId, {required bool suspended}) =>
      _mutateTeam(
        'assistantStatus',
        () => _repository.setAssistantSuspended(userId, suspended: suspended),
      );

  Future<void> setFinancialDelegation(String userId, {required bool granted}) =>
      _mutateTeam(
        'financialDelegation',
        () => _repository.setAssistantFinancialDelegation(
          userId,
          granted: granted,
        ),
      );

  Future<String?> setAssistantCenters(
    String userId,
    List<String> centerIds,
  ) async {
    if (_loading || state.busyAction != null || isClosed) {
      return state.errorMessage ?? ServerFailure.unexpected().errmessage;
    }
    await _mutateTeam(
      'assistantCenters',
      () => _repository.setAssistantCenters(userId, centerIds),
    );
    return state.errorMessage;
  }

  Future<void> removeAssistant(String userId) =>
      _mutateTeam('removeAssistant', () => _repository.removeAssistant(userId));

  Future<void> _mutateTeam(String action, Future<void> Function() mutation) =>
      _runAction(action, () async {
        await mutation();
        await _refreshAssistants();
      });

  Future<void> _refreshAssistants() async {
    final members = await _repository.loadAssistants();
    emit(state.copyWith(assistants: members));
  }

  Future<void> _load(
    Future<WorkspaceManagementState> Function() operation,
  ) async {
    if (_loading || state.busyAction != null || isClosed) return;
    _loading = true;
    emit(
      state.copyWith(
        status: WorkspaceManagementStatus.loading,
        clearError: true,
      ),
    );
    try {
      final loadedState = await operation();
      if (!isClosed) {
        emit(loadedState.copyWith(status: WorkspaceManagementStatus.success));
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: WorkspaceManagementStatus.failure,
            errorMessage: _message(error),
          ),
        );
      }
    } finally {
      _loading = false;
    }
  }

  Future<void> _runAction(
    String action,
    Future<void> Function() operation,
  ) async {
    if (_loading || state.busyAction != null || isClosed) return;
    emit(state.copyWith(busyAction: action, clearError: true));
    try {
      await operation();
      if (!isClosed) {
        emit(
          state.copyWith(
            status: WorkspaceManagementStatus.success,
            clearBusyAction: true,
          ),
        );
      }
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            clearBusyAction: true,
            errorMessage: _message(error),
            status: WorkspaceManagementStatus.failure,
          ),
        );
      }
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      return ServerFailure.fromDioException(error).errmessage;
    }
    return ServerFailure.unexpected().errmessage;
  }
}
