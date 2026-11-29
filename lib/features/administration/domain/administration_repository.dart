import '../../../core/utils/pagination.dart';
import 'administration_models.dart';

abstract interface class AdministrationRepository {
  Future<PageResult<AdminTeacher>> loadTeachers({
    required String? term,
    required int page,
    required int pageSize,
  });

  Future<PageResult<AdminCenter>> loadCenters({
    required String? term,
    required int page,
    required int pageSize,
  });

  Future<List<AdminCenterTeacher>> loadCenterTeachers(String centerId);

  Future<PageResult<AdminTeacherRequest>> loadTeacherRequests({
    required int page,
    required int pageSize,
    String? status,
  });

  Future<AdminTeacher> createTeacher({
    required String fullName,
    required String email,
    String? timeZoneId,
  });

  Future<AdminCenter> createCenter({
    required String name,
    required String ownerUserId,
    required String? address,
    required double latitude,
    required double longitude,
    required int geofenceRadiusMeters,
  });

  Future<void> linkTeacherToCenter({
    required String centerId,
    required String teacherUserId,
  });

  Future<AdminTeacher> approveTeacherRequest(String requestId);

  Future<void> rejectTeacherRequest(String requestId, {String? reason});
}
