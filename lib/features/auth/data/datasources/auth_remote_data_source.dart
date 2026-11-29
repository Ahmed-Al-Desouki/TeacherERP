import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_service.dart';
import '../models/login_model.dart';
import '../models/password_action_models.dart';
import '../models/auth_action_models.dart';
import '../models/device_session_model.dart';
import '../models/register_student_model.dart';
import '../models/verify_otp_model.dart';
import '../models/profile_models.dart';

abstract class AuthRemoteDataSource {
  Future<void> registerStudent(RegisterStudentRequestModel request);
  Future<void> verifyOtp(VerifyOtpRequestModel request);
  Future<LoginResponseModel> login(LoginRequestModel request);
  Future<LoginResponseModel> activateAssistant(
    ActivateAssistantRequestModel request,
  );
  Future<LoginResponseModel> googleSignIn(GoogleSignInRequestModel request);
  Future<PasswordResetChallengeModel> forgotPassword(
    EmailActionRequestModel request,
  );
  Future<PasswordResetTokenModel> verifyResetOtp(
    VerifyResetOtpRequestModel request,
  );
  Future<void> resetPassword(ResetPasswordRequestModel request);
  Future<void> changePassword(ChangePasswordRequestModel request);
  Future<void> setPassword(NewPasswordRequestModel request);
  Future<UserProfileModel> getMyProfile();
  Future<UserProfileModel> completeProfile(CompleteProfileRequestModel request);
  Future<AssignedRolesModel> getMyRoles();
  Future<void> logout(String refreshToken);
  Future<void> logoutAll();
  Future<List<DeviceSessionModel>> getSessions();
  Future<void> revokeSession(String sessionId);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService _apiService;

  AuthRemoteDataSourceImpl(this._apiService);

  @override
  Future<void> registerStudent(RegisterStudentRequestModel request) async {
    await _apiService.postMultipart(
      ApiConstants.registerStudent,
      request.toFormData(),
    );
  }

  @override
  Future<void> verifyOtp(VerifyOtpRequestModel request) async {
    await _apiService.post(ApiConstants.verifyOtp, request.toJson());
  }

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await _apiService.post(
      ApiConstants.login,
      request.toJson(),
    );
    return LoginResponseModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<LoginResponseModel> activateAssistant(
    ActivateAssistantRequestModel request,
  ) async {
    final response = await _apiService.post(
      ApiConstants.activateAssistant,
      request.toJson(),
    );
    return LoginResponseModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<LoginResponseModel> googleSignIn(
    GoogleSignInRequestModel request,
  ) async {
    final response = await _apiService.post(
      ApiConstants.googleSignIn,
      request.toJson(),
    );
    return LoginResponseModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<PasswordResetChallengeModel> forgotPassword(
    EmailActionRequestModel request,
  ) async {
    final response = await _apiService.post(
      ApiConstants.forgotPassword,
      request.toJson(),
    );
    return PasswordResetChallengeModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<PasswordResetTokenModel> verifyResetOtp(
    VerifyResetOtpRequestModel request,
  ) async {
    final response = await _apiService.post(
      ApiConstants.verifyResetOtp,
      request.toJson(),
    );
    return PasswordResetTokenModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<void> resetPassword(ResetPasswordRequestModel request) async {
    await _apiService.post(ApiConstants.resetPassword, request.toJson());
  }

  @override
  Future<void> changePassword(ChangePasswordRequestModel request) async {
    await _apiService.post(ApiConstants.changePassword, request.toJson());
  }

  @override
  Future<void> setPassword(NewPasswordRequestModel request) async {
    await _apiService.post(ApiConstants.setPassword, request.toJson());
  }

  @override
  Future<UserProfileModel> getMyProfile() async {
    final response = await _apiService.get(ApiConstants.myProfile);
    return UserProfileModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<UserProfileModel> completeProfile(
    CompleteProfileRequestModel request,
  ) async {
    final response = await _apiService.putMultipart(
      ApiConstants.myProfile,
      request.toFormData(),
    );
    return UserProfileModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<AssignedRolesModel> getMyRoles() async {
    final response = await _apiService.get(ApiConstants.myRoles);
    return AssignedRolesModel.fromJson(_asJsonObject(response));
  }

  @override
  Future<void> logout(String refreshToken) async {
    await _apiService.post(ApiConstants.logout, {'refreshToken': refreshToken});
  }

  @override
  Future<void> logoutAll() async {
    await _apiService.post(ApiConstants.logoutAll);
  }

  @override
  Future<List<DeviceSessionModel>> getSessions() async {
    final Object? response = await _apiService.get(ApiConstants.sessions);
    if (response is! List<Object?>) {
      throw const FormatException('Expected a device session list from API.');
    }

    return response
        .map((item) {
          if (item is! Map<String, Object?>) {
            throw const FormatException('Invalid device session item.');
          }
          return DeviceSessionModel.fromJson(item);
        })
        .toList(growable: false);
  }

  @override
  Future<void> revokeSession(String sessionId) async {
    final encodedId = Uri.encodeComponent(sessionId);
    await _apiService.delete('${ApiConstants.sessions}/$encodedId');
  }

  Map<String, Object?> _asJsonObject(Object? value) {
    if (value is Map<String, Object?>) {
      return value;
    }

    throw const FormatException('Expected a JSON object from the API.');
  }
}
