import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/utils/pagination.dart';
import '../domain/enrollment_models.dart';

class EnrollmentRemoteDataSource {
  const EnrollmentRemoteDataSource(this._api);

  final ApiService _api;

  Future<MyEnrollmentsResult> loadMine(PageRequest page) async =>
      MyEnrollmentsResult.fromJson(
        requireEnrollmentJson(
          await _api.get(
            '${ApiConstants.enrollment}/mine',
            queryParameters: page.toQueryParameters(),
          ),
        ),
      );

  Future<PageResult<StaffEnrollmentRequest>> loadStaffRequests({
    required PageRequest page,
    EnrollmentRequestStatus? status,
  }) async {
    final query = <String, Object?>{...page.toQueryParameters()};
    if (status != null) query['status'] = status.wireValue;
    return EnrollmentPage<StaffEnrollmentRequest>.fromJson(
      requireEnrollmentJson(
        await _api.get(
          '${ApiConstants.enrollment}/requests',
          queryParameters: query,
        ),
      ),
      StaffEnrollmentRequest.fromJson,
    ).toPageResult();
  }

  Future<StudentEnrollmentRequest> requestGroup(String groupId) async =>
      StudentEnrollmentRequest.fromJson(
        requireEnrollmentJson(
          await _api.post('${ApiConstants.enrollment}/requests', {
            'groupId': groupId,
          }),
        ),
      );

  Future<StudentEnrollmentRequest> requestGroupByCode(String code) async =>
      StudentEnrollmentRequest.fromJson(
        requireEnrollmentJson(
          await _api.post('${ApiConstants.enrollment}/requests/by-code', {
            'code': code.trim(),
          }),
        ),
      );

  Future<void> cancelRequest(String requestId) async {
    await _api.delete(
      '${ApiConstants.enrollment}/requests/${Uri.encodeComponent(requestId)}',
    );
  }

  Future<void> approveRequest(String requestId) async {
    await _api.post(
      '${ApiConstants.enrollment}/requests/${Uri.encodeComponent(requestId)}/approve',
    );
  }

  Future<void> rejectRequest(String requestId, {String? note}) async {
    await _api.post(
      '${ApiConstants.enrollment}/requests/${Uri.encodeComponent(requestId)}/reject',
      {'note': note?.trim().isEmpty ?? true ? null : note!.trim()},
    );
  }

  Future<void> moveStudent(String studentId, String targetGroupId) async {
    await _api.post(
      '${ApiConstants.enrollment}/students/${Uri.encodeComponent(studentId)}/move',
      {'targetGroupId': targetGroupId},
    );
  }
}
