import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../domain/workspace_models.dart';

class WorkspaceRemoteDataSource {
  const WorkspaceRemoteDataSource(this._api);

  final ApiService _api;

  Future<List<TeacherWorkspace>> loadTeachers({Duration? timeout}) async =>
      _list(
        await _api.get(ApiConstants.myTeachers, timeout: timeout),
      ).map(TeacherWorkspace.fromJson).toList(growable: false);

  Future<List<CenterWorkspace>> loadCenters() async => _list(
    await _api.get(ApiConstants.myCenters),
  ).map(CenterWorkspace.fromJson).toList(growable: false);

  Future<RoleDashboard> loadDashboard({
    required bool administrator,
    String? centerId,
  }) async {
    final response = await _api.get(
      administrator
          ? ApiConstants.administratorDashboard
          : ApiConstants.teacherDashboard,
      queryParameters: !administrator && centerId != null
          ? {'centerId': centerId}
          : null,
    );
    final json = requireJsonMap(response);
    return administrator
        ? RoleDashboard.administrator(json)
        : RoleDashboard.teacher(json);
  }

  Future<void> reloadCurrentTeacher() async {
    await _api.get(ApiConstants.currentTeacher);
  }

  Future<TeacherWorkspaceSettings> loadTeacherSettings() async =>
      TeacherWorkspaceSettings.fromJson(
        requireJsonMap(await _api.get(ApiConstants.currentTeacherSettings)),
      );

  Future<TeacherWorkspaceProfile> loadTeacherProfile() async =>
      TeacherWorkspaceProfile.fromJson(
        requireJsonMap(await _api.get(ApiConstants.currentTeacherProfile)),
      );

  Future<void> updateTeacherProfile(TeacherWorkspaceProfile profile) async {
    await _api.put(ApiConstants.currentTeacherProfile, profile.toJson());
  }

  Future<TeacherWorkspaceSettings> updateTeacherSettings(
    TeacherWorkspaceSettings settings,
  ) async => TeacherWorkspaceSettings.fromJson(
    requireJsonMap(
      await _api.put(ApiConstants.currentTeacherSettings, settings.toJson()),
    ),
  );

  Future<List<AssistantTeamMember>> loadAssistants() async => _list(
    await _api.get(ApiConstants.team),
  ).map(AssistantTeamMember.fromJson).toList(growable: false);

  Future<AssistantCreationResult> createAssistant({
    required String fullName,
    required String email,
  }) async => AssistantCreationResult.fromJson(
    requireJsonMap(
      await _api.post(ApiConstants.teamAssistants, {
        'fullName': fullName,
        'email': email,
      }),
    ),
  );

  Future<void> resendAssistantWelcome(String userId) async {
    await _api.post('${ApiConstants.team}/$userId/resend-welcome');
  }

  Future<void> setAssistantSuspended(
    String userId, {
    required bool suspended,
  }) async {
    final action = suspended ? 'suspend' : 'activate';
    await _api.post('${ApiConstants.team}/$userId/$action');
  }

  Future<void> setAssistantFinancialDelegation(
    String userId, {
    required bool granted,
  }) async {
    await _api.put('${ApiConstants.team}/$userId/financial-delegation', {
      'granted': granted,
    });
  }

  Future<void> setAssistantCenters(
    String userId,
    List<String> centerIds,
  ) async {
    await _api.put('${ApiConstants.team}/$userId/centers', {
      'centerIds': centerIds,
    });
  }

  Future<void> removeAssistant(String userId) async {
    await _api.delete('${ApiConstants.team}/$userId');
  }

  Future<TeacherAttendanceSettings> loadAttendanceSettings() async =>
      TeacherAttendanceSettings.fromJson(
        requireJsonMap(await _api.get(ApiConstants.attendanceSettings)),
      );

  Future<TeacherAttendanceSettings> updateAttendanceSettings(
    TeacherAttendanceSettings settings,
  ) async => TeacherAttendanceSettings.fromJson(
    requireJsonMap(
      await _api.put(ApiConstants.attendanceSettings, settings.toUpdateJson()),
    ),
  );

  Future<TeacherAttendanceSettings> regenerateStaticAttendanceCode() async =>
      TeacherAttendanceSettings.fromJson(
        requireJsonMap(
          await _api.post(
            '${ApiConstants.attendanceSettings}/regenerate-static-code',
          ),
        ),
      );

  Future<int> loadUnreadNotificationCount() async {
    final payload = requireJsonMap(
      await _api.get(
        ApiConstants.notifications,
        queryParameters: const {'unreadOnly': true, 'page': 1, 'pageSize': 1},
      ),
    );
    return requiredInt(payload, 'totalCount');
  }

  List<JsonMap> _list(Object? payload) {
    if (payload is! List<Object?>) {
      throw const FormatException('Expected a JSON list.');
    }
    return payload.map(requireJsonMap).toList(growable: false);
  }
}
