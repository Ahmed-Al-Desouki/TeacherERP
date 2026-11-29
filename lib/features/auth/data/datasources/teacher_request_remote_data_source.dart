import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_service.dart';
import '../models/teacher_access_request_models.dart';

abstract interface class TeacherRequestRemoteDataSource {
  Future<TeacherRequestOtpChallengeModel> submit(
    SubmitTeacherRequestModel request,
  );

  Future<TeacherRequestCredentialModel> verify(
    VerifyTeacherRequestModel request,
  );

  Future<TeacherRequestStatusModel> status(TeacherRequestTokenModel request);

  Future<TeacherRequestPreviewModel> preview(TeacherRequestTokenModel request);

  Future<TeacherRequestApprovalModel> approve(TeacherRequestTokenModel request);

  Future<void> reject(RejectTeacherRequestModel request);
}

class TeacherRequestRemoteDataSourceImpl
    implements TeacherRequestRemoteDataSource {
  TeacherRequestRemoteDataSourceImpl(this._apiService);

  final ApiService _apiService;

  @override
  Future<TeacherRequestOtpChallengeModel> submit(
    SubmitTeacherRequestModel request,
  ) async => TeacherRequestOtpChallengeModel.fromJson(
    _asJsonObject(
      await _apiService.post(
        '${ApiConstants.teacherRequests}/submit',
        request.toJson(),
      ),
    ),
  );

  @override
  Future<TeacherRequestCredentialModel> verify(
    VerifyTeacherRequestModel request,
  ) async => TeacherRequestCredentialModel.fromJson(
    _asJsonObject(
      await _apiService.post(
        '${ApiConstants.teacherRequests}/verify',
        request.toJson(),
      ),
    ),
  );

  @override
  Future<TeacherRequestStatusModel> status(
    TeacherRequestTokenModel request,
  ) async => TeacherRequestStatusModel.fromJson(
    _asJsonObject(
      await _apiService.post(
        '${ApiConstants.teacherRequests}/status',
        request.toJson(),
      ),
    ),
  );

  @override
  Future<TeacherRequestPreviewModel> preview(
    TeacherRequestTokenModel request,
  ) async => TeacherRequestPreviewModel.fromJson(
    _asJsonObject(
      await _apiService.post(
        '${ApiConstants.teacherRequests}/preview',
        request.toJson(),
      ),
    ),
  );

  @override
  Future<TeacherRequestApprovalModel> approve(
    TeacherRequestTokenModel request,
  ) async => TeacherRequestApprovalModel.fromJson(
    _asJsonObject(
      await _apiService.post(
        '${ApiConstants.teacherRequests}/approve',
        request.toJson(),
      ),
    ),
  );

  @override
  Future<void> reject(RejectTeacherRequestModel request) async {
    await _apiService.post(
      '${ApiConstants.teacherRequests}/reject',
      request.toJson(),
    );
  }

  Map<String, Object?> _asJsonObject(Object? value) {
    if (value is Map<String, Object?>) return value;
    throw const FormatException('Expected a teacher request object from API.');
  }
}
