import '../../../core/utils/pagination.dart';
import 'group_admin_models.dart';

abstract interface class GroupAdminRepository {
  Future<PageResult<GroupAttendanceRecord>> loadSessionAttendance(
    String sessionId,
    PageRequest page,
  );

  Future<GroupAttendanceResult> recordManualAttendance({
    required String studentId,
    required String sessionId,
    String? reason,
  });

  Future<GroupAdminContext> loadMyGroupAdminContext();

  Future<PageResult<GroupAttendanceRecord>> loadMyGroupSessionAttendance(
    PageRequest page,
  );

  Future<GroupAttendanceResult> scanStudentCard({
    required String studentQrCode,
    required double latitude,
    required double longitude,
    required bool isMockLocation,
  });

  Future<List<GroupAdminStudent>> loadGroupAdmins(String groupId);

  Future<GroupAdminChangeResult> changeGroupAdmin({
    required String groupId,
    required String studentId,
    required GroupAdminChangeType type,
  });

  Future<PageResult<GroupAdminRequestItem>> loadRequests({
    GroupAdminRequestStatus? status,
    required PageRequest page,
  });

  Future<void> approveRequest(String requestId);

  Future<void> rejectRequest(String requestId, {String? note});
}
