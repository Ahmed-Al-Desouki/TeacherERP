import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/group_admin_models.dart';

class GroupAdminRemoteDataSource {
  const GroupAdminRemoteDataSource(this._api);

  final ApiService _api;

  Future<PageResult<GroupAttendanceRecord>> loadSessionAttendance(
    String sessionId,
    PageRequest page,
  ) async => groupAdminPage(
    await _api.get(
      '${ApiConstants.attendanceSessions}/${Uri.encodeComponent(sessionId)}',
      queryParameters: page.toQueryParameters(),
    ),
    GroupAttendanceRecord.fromJson,
  );

  Future<GroupAttendanceResult> recordManualAttendance({
    required String studentId,
    required String sessionId,
    String? reason,
  }) async => GroupAttendanceResult.fromJson(
    requireGroupAdminJson(
      await _api.post(ApiConstants.attendanceManual, {
        'studentId': studentId,
        'sessionId': sessionId,
        'reason': reason?.trim().isEmpty ?? true ? null : reason?.trim(),
      }),
    ),
  );

  Future<GroupAdminContext> loadMyGroupAdminContext() async =>
      GroupAdminContext.fromJson(
        requireGroupAdminJson(await _api.get('${ApiConstants.groupAdmins}/me')),
      );

  Future<PageResult<GroupAttendanceRecord>> loadMyGroupSessionAttendance(
    PageRequest page,
  ) async => groupAdminPage(
    await _api.get(
      ApiConstants.attendanceGroupSession,
      queryParameters: page.toQueryParameters(),
    ),
    GroupAttendanceRecord.fromJson,
  );

  Future<GroupAttendanceResult> scanStudentCard({
    required String studentQrCode,
    required double latitude,
    required double longitude,
    required bool isMockLocation,
  }) async => GroupAttendanceResult.fromJson(
    requireGroupAdminJson(
      await _api.post(ApiConstants.attendanceGroupScan, {
        'studentQrCode': studentQrCode,
        'latitude': latitude,
        'longitude': longitude,
        'isMockLocation': isMockLocation,
      }),
    ),
  );

  Future<List<GroupAdminStudent>> loadGroupAdmins(String groupId) async {
    final response = await _api.get(
      '${ApiConstants.groups}/${Uri.encodeComponent(groupId)}/admins',
    );
    if (response is! List<Object?>) {
      throw const FormatException('Expected a group-admin list.');
    }
    return response
        .map((item) => GroupAdminStudent.fromJson(requireGroupAdminJson(item)))
        .toList(growable: false);
  }

  Future<GroupAdminChangeResult> changeGroupAdmin({
    required String groupId,
    required String studentId,
    required GroupAdminChangeType type,
  }) async {
    final path =
        '${ApiConstants.groups}/${Uri.encodeComponent(groupId)}/admins/${Uri.encodeComponent(studentId)}';
    final response = switch (type) {
      GroupAdminChangeType.appoint => await _api.put(path, null),
      GroupAdminChangeType.remove => await _api.delete(path),
    };
    return GroupAdminChangeResult.fromJson(requireGroupAdminJson(response));
  }

  Future<PageResult<GroupAdminRequestItem>> loadRequests({
    GroupAdminRequestStatus? status,
    required PageRequest page,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    if (status != null) query['status'] = status.wireValue;
    return groupAdminPage(
      await _api.get(
        '${ApiConstants.groupAdmins}/requests',
        queryParameters: query,
      ),
      GroupAdminRequestItem.fromJson,
    );
  }

  Future<void> approveRequest(String requestId) async {
    await _api.post(
      '${ApiConstants.groupAdmins}/requests/${Uri.encodeComponent(requestId)}/approve',
    );
  }

  Future<void> rejectRequest(String requestId, {String? note}) async {
    await _api.post(
      '${ApiConstants.groupAdmins}/requests/${Uri.encodeComponent(requestId)}/reject',
      {'note': note?.trim().isEmpty ?? true ? null : note!.trim()},
    );
  }
}
