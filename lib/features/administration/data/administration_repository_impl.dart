import '../../../core/utils/pagination.dart';
import '../domain/administration_models.dart';
import '../domain/administration_repository.dart';
import 'administration_remote_data_source.dart';

class AdministrationRepositoryImpl implements AdministrationRepository {
  const AdministrationRepositoryImpl(this._remote);

  final AdministrationRemoteDataSource _remote;

  @override
  Future<PageResult<AdminTeacher>> loadTeachers({
    required String? term,
    required int page,
    required int pageSize,
  }) async => parseAdminTeachers(
    await _remote.loadTeachers(term: term, page: page, pageSize: pageSize),
  );

  @override
  Future<PageResult<AdminCenter>> loadCenters({
    required String? term,
    required int page,
    required int pageSize,
  }) async => parseAdminCenters(
    await _remote.loadCenters(term: term, page: page, pageSize: pageSize),
  );

  @override
  Future<List<AdminCenterTeacher>> loadCenterTeachers(String centerId) async =>
      parseAdminCenterTeachers(await _remote.loadCenterTeachers(centerId));

  @override
  Future<PageResult<AdminTeacherRequest>> loadTeacherRequests({
    required int page,
    required int pageSize,
    String? status,
  }) async => parseAdminTeacherRequests(
    await _remote.loadTeacherRequests(
      page: page,
      pageSize: pageSize,
      status: status,
    ),
  );

  @override
  Future<AdminTeacher> createTeacher({
    required String fullName,
    required String email,
    String? timeZoneId,
  }) => _remote.createTeacher(
    fullName: fullName,
    email: email,
    timeZoneId: timeZoneId,
  );

  @override
  Future<AdminCenter> createCenter({
    required String name,
    required String ownerUserId,
    required String? address,
    required double latitude,
    required double longitude,
    required int geofenceRadiusMeters,
  }) => _remote.createCenter(
    name: name,
    ownerUserId: ownerUserId,
    address: address,
    latitude: latitude,
    longitude: longitude,
    geofenceRadiusMeters: geofenceRadiusMeters,
  );

  @override
  Future<void> linkTeacherToCenter({
    required String centerId,
    required String teacherUserId,
  }) => _remote.linkTeacherToCenter(
    centerId: centerId,
    teacherUserId: teacherUserId,
  );

  @override
  Future<AdminTeacher> approveTeacherRequest(String requestId) =>
      _remote.approveTeacherRequest(requestId);

  @override
  Future<void> rejectTeacherRequest(String requestId, {String? reason}) =>
      _remote.rejectTeacherRequest(requestId, reason: reason);
}
