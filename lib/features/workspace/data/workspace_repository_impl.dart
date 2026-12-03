import '../domain/workspace_repository.dart';
import '../domain/workspace_models.dart';
import 'workspace_remote_data_source.dart';

class WorkspaceRepositoryImpl implements WorkspaceRepository {
  const WorkspaceRepositoryImpl(this._remote);

  final WorkspaceRemoteDataSource _remote;

  @override
  Future<List<TeacherWorkspace>> loadTeachers({Duration? timeout}) =>
      _remote.loadTeachers(timeout: timeout);

  @override
  Future<List<CenterWorkspace>> loadCenters() => _remote.loadCenters();

  @override
  Future<RoleDashboard> loadDashboard({
    required bool administrator,
    String? centerId,
  }) => _remote.loadDashboard(administrator: administrator, centerId: centerId);

  @override
  Future<void> reloadCurrentTeacher() => _remote.reloadCurrentTeacher();

  @override
  Future<int> loadUnreadNotificationCount() =>
      _remote.loadUnreadNotificationCount();

  @override
  Future<TeacherWorkspaceSettings> loadTeacherSettings() =>
      _remote.loadTeacherSettings();

  @override
  Future<TeacherWorkspaceProfile> loadTeacherProfile() =>
      _remote.loadTeacherProfile();

  @override
  Future<TeacherWorkspaceSettings> updateTeacherSettings(
    TeacherWorkspaceSettings settings,
  ) => _remote.updateTeacherSettings(settings);

  @override
  Future<void> updateTeacherProfile(TeacherWorkspaceProfile profile) =>
      _remote.updateTeacherProfile(profile);

  @override
  Future<List<AssistantTeamMember>> loadAssistants() =>
      _remote.loadAssistants();

  @override
  Future<AssistantCreationResult> createAssistant({
    required String fullName,
    required String email,
  }) => _remote.createAssistant(fullName: fullName, email: email);

  @override
  Future<void> resendAssistantWelcome(String userId) =>
      _remote.resendAssistantWelcome(userId);

  @override
  Future<void> setAssistantSuspended(
    String userId, {
    required bool suspended,
  }) => _remote.setAssistantSuspended(userId, suspended: suspended);

  @override
  Future<void> setAssistantFinancialDelegation(
    String userId, {
    required bool granted,
  }) => _remote.setAssistantFinancialDelegation(userId, granted: granted);

  @override
  Future<void> setAssistantCenters(String userId, List<String> centerIds) =>
      _remote.setAssistantCenters(userId, centerIds);

  @override
  Future<void> removeAssistant(String userId) =>
      _remote.removeAssistant(userId);

  @override
  Future<TeacherAttendanceSettings> loadAttendanceSettings() =>
      _remote.loadAttendanceSettings();

  @override
  Future<TeacherAttendanceSettings> updateAttendanceSettings(
    TeacherAttendanceSettings settings,
  ) => _remote.updateAttendanceSettings(settings);

  @override
  Future<TeacherAttendanceSettings> regenerateStaticAttendanceCode() =>
      _remote.regenerateStaticAttendanceCode();
}
