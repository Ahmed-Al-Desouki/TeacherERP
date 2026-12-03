import 'workspace_models.dart';

abstract interface class WorkspaceRepository {
  Future<List<TeacherWorkspace>> loadTeachers({Duration? timeout});
  Future<List<CenterWorkspace>> loadCenters();
  Future<RoleDashboard> loadDashboard({
    required bool administrator,
    String? centerId,
  });
  Future<void> reloadCurrentTeacher();
  Future<int> loadUnreadNotificationCount();
  Future<TeacherWorkspaceSettings> loadTeacherSettings();
  Future<TeacherWorkspaceProfile> loadTeacherProfile();
  Future<TeacherWorkspaceSettings> updateTeacherSettings(
    TeacherWorkspaceSettings settings,
  );
  Future<void> updateTeacherProfile(TeacherWorkspaceProfile profile);
  Future<List<AssistantTeamMember>> loadAssistants();
  Future<AssistantCreationResult> createAssistant({
    required String fullName,
    required String email,
  });
  Future<void> resendAssistantWelcome(String userId);
  Future<void> setAssistantSuspended(String userId, {required bool suspended});
  Future<void> setAssistantFinancialDelegation(
    String userId, {
    required bool granted,
  });
  Future<void> setAssistantCenters(String userId, List<String> centerIds);
  Future<void> removeAssistant(String userId);
  Future<TeacherAttendanceSettings> loadAttendanceSettings();
  Future<TeacherAttendanceSettings> updateAttendanceSettings(
    TeacherAttendanceSettings settings,
  );
  Future<TeacherAttendanceSettings> regenerateStaticAttendanceCode();
}
