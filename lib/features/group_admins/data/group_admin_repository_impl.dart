import '../../../core/utils/pagination.dart';
import '../domain/group_admin_models.dart';
import '../domain/group_admin_repository.dart';
import 'group_admin_remote_data_source.dart';

class GroupAdminRepositoryImpl implements GroupAdminRepository {
  const GroupAdminRepositoryImpl(this._remote);

  final GroupAdminRemoteDataSource _remote;

  @override
  Future<PageResult<GroupAttendanceRecord>> loadSessionAttendance(
    String sessionId,
    PageRequest page,
  ) => _remote.loadSessionAttendance(sessionId, page);

  @override
  Future<GroupAttendanceResult> recordManualAttendance({
    required String studentId,
    required String sessionId,
    String? reason,
  }) => _remote.recordManualAttendance(
    studentId: studentId,
    sessionId: sessionId,
    reason: reason,
  );

  @override
  Future<GroupAdminContext> loadMyGroupAdminContext() =>
      _remote.loadMyGroupAdminContext();

  @override
  Future<PageResult<GroupAttendanceRecord>> loadMyGroupSessionAttendance(
    PageRequest page,
  ) => _remote.loadMyGroupSessionAttendance(page);

  @override
  Future<GroupAttendanceResult> scanStudentCard({
    required String studentQrCode,
    required double latitude,
    required double longitude,
    required bool isMockLocation,
  }) => _remote.scanStudentCard(
    studentQrCode: studentQrCode,
    latitude: latitude,
    longitude: longitude,
    isMockLocation: isMockLocation,
  );

  @override
  Future<List<GroupAdminStudent>> loadGroupAdmins(String groupId) =>
      _remote.loadGroupAdmins(groupId);

  @override
  Future<GroupAdminChangeResult> changeGroupAdmin({
    required String groupId,
    required String studentId,
    required GroupAdminChangeType type,
  }) => _remote.changeGroupAdmin(
    groupId: groupId,
    studentId: studentId,
    type: type,
  );

  @override
  Future<PageResult<GroupAdminRequestItem>> loadRequests({
    GroupAdminRequestStatus? status,
    required PageRequest page,
  }) => _remote.loadRequests(status: status, page: page);

  @override
  Future<void> approveRequest(String requestId) =>
      _remote.approveRequest(requestId);

  @override
  Future<void> rejectRequest(String requestId, {String? note}) =>
      _remote.rejectRequest(requestId, note: note);
}
