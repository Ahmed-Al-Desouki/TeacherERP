import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../domain/administration_models.dart';

class AdministrationRemoteDataSource {
  const AdministrationRemoteDataSource(this._api);

  final ApiService _api;

  Future<Object?> loadTeachers({
    required String? term,
    required int page,
    required int pageSize,
  }) => _api.get(
    ApiConstants.administrationCreateTeacher,
    queryParameters: {
      if (term case final termValue? when termValue.trim().isNotEmpty)
        'term': termValue.trim(),
      'page': page,
      'pageSize': pageSize,
    },
  );

  Future<Object?> loadCenters({
    required String? term,
    required int page,
    required int pageSize,
  }) => _api.get(
    ApiConstants.administrationCreateCenter,
    queryParameters: {
      if (term case final termValue? when termValue.trim().isNotEmpty)
        'term': termValue.trim(),
      'page': page,
      'pageSize': pageSize,
    },
  );

  Future<Object?> loadCenterTeachers(String centerId) => _api.get(
    '${ApiConstants.administrationCenterTeachers}/$centerId/teachers',
  );

  Future<Object?> loadTeacherRequests({
    required int page,
    required int pageSize,
    String? status,
  }) => _api.get(
    ApiConstants.administrationTeacherRequests,
    queryParameters: {
      'page': page,
      'pageSize': pageSize,
      if (status case final statusValue?) 'status': statusValue,
    },
  );

  Future<AdminTeacher> createTeacher({
    required String fullName,
    required String email,
    String? timeZoneId,
  }) async => AdminTeacher.fromJson(
    administrationRequireMap(
      await _api.post(ApiConstants.administrationCreateTeacher, {
        'fullName': fullName.trim(),
        'email': email.trim(),
        if (timeZoneId != null && timeZoneId.trim().isNotEmpty)
          'timeZoneId': timeZoneId.trim(),
      }),
    ),
  );

  Future<AdminCenter> createCenter({
    required String name,
    required String ownerUserId,
    required String? address,
    required double latitude,
    required double longitude,
    required int geofenceRadiusMeters,
  }) async => AdminCenter.fromJson(
    administrationRequireMap(
      await _api.post(ApiConstants.administrationCreateCenter, {
        'name': name.trim(),
        'ownerUserId': ownerUserId,
        'address': address?.trim().isEmpty == true ? null : address?.trim(),
        'latitude': latitude,
        'longitude': longitude,
        'geofenceRadiusMeters': geofenceRadiusMeters,
      }),
    ),
  );

  Future<void> linkTeacherToCenter({
    required String centerId,
    required String teacherUserId,
  }) async {
    await _api.post(
      '${ApiConstants.administrationCreateCenter}/$centerId/teachers',
      {'teacherUserId': teacherUserId},
    );
  }

  Future<AdminTeacher> approveTeacherRequest(String requestId) async =>
      AdminTeacher.fromJson(
        administrationRequireMap(
          await _api.post(
            '${ApiConstants.administrationTeacherRequests}/$requestId/approve',
          ),
        ),
      );

  Future<void> rejectTeacherRequest(String requestId, {String? reason}) async {
    await _api.post(
      '${ApiConstants.administrationTeacherRequests}/$requestId/reject',
      {'reason': reason?.trim().isEmpty == true ? null : reason?.trim()},
    );
  }
}
