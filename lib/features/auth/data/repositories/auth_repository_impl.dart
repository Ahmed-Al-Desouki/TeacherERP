import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/storage/device_identity.dart';
import '../../../../core/utils/session_manager.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/device_session.dart';
import '../../domain/entities/password_reset_challenge.dart';
import '../../domain/entities/password_reset_token.dart';
import '../datasources/auth_remote_data_source.dart';
import '../datasources/google_identity_data_source.dart';
import '../models/auth_action_models.dart';
import '../models/password_action_models.dart';
import '../models/login_model.dart';
import '../models/register_student_model.dart';
import '../models/verify_otp_model.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/assigned_roles.dart';
import '../models/profile_models.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final GoogleIdentityDataSource _googleIdentityDataSource;
  final DeviceIdentity _deviceIdentity;
  final SessionManager _sessionManager;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._googleIdentityDataSource,
    this._deviceIdentity,
    this._sessionManager,
  );

  @override
  Future<Either<Failure, Unit>> registerStudent({
    required String fullName,
    required String email,
    required String password,
    Uint8List? profileImageBytes,
    String? profileImageName,
  }) async {
    try {
      await _remoteDataSource.registerStudent(
        RegisterStudentRequestModel(
          fullName: fullName,
          email: email,
          password: password,
          profileImageBytes: profileImageBytes,
          profileImageName: profileImageName,
        ),
      );
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyStudentOtp({
    required String email,
    required String otpCode,
  }) async {
    try {
      await _remoteDataSource.verifyOtp(
        VerifyOtpRequestModel(email: email, otpCode: otpCode),
      );
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        LoginRequestModel(
          email: email,
          password: password,
          deviceId: await _deviceIdentity.deviceId,
          deviceInfo: _deviceIdentity.deviceInfo,
        ),
      );
      await _persistSession(response);
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> activateAssistant({
    required String email,
    required String otpCode,
  }) async {
    try {
      final response = await _remoteDataSource.activateAssistant(
        ActivateAssistantRequestModel(
          email: email,
          otpCode: otpCode,
          deviceId: await _deviceIdentity.deviceId,
          deviceInfo: _deviceIdentity.deviceInfo,
        ),
      );
      await _persistSession(response);
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> googleSignIn() async {
    try {
      final idToken = await _googleIdentityDataSource.obtainIdToken();
      if (idToken == null) {
        return const Left(
          AuthFlowFailure('', errorCode: 'GOOGLE_SIGN_IN_CANCELLED'),
        );
      }

      final response = await _remoteDataSource.googleSignIn(
        GoogleSignInRequestModel(
          idToken: idToken,
          deviceId: await _deviceIdentity.deviceId,
          deviceInfo: _deviceIdentity.deviceInfo,
        ),
      );
      await _persistSession(response);
      return const Right(unit);
    } on GoogleIdentityConfigurationException {
      return const Left(
        AuthFlowFailure('', errorCode: 'GOOGLE_SIGN_IN_CONFIGURATION'),
      );
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, PasswordResetChallenge>> forgotPassword(
    String email,
  ) async {
    try {
      final challenge = await _remoteDataSource.forgotPassword(
        EmailActionRequestModel(email),
      );
      return Right(challenge.toEntity());
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, PasswordResetToken>> verifyResetOtp({
    required String email,
    required String otpCode,
  }) async {
    try {
      final token = await _remoteDataSource.verifyResetOtp(
        VerifyResetOtpRequestModel(email: email, otpCode: otpCode),
      );
      return Right(token.toEntity());
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String resetToken,
    required String newPassword,
  }) async {
    try {
      await _remoteDataSource.resetPassword(
        ResetPasswordRequestModel(
          email: email,
          resetToken: resetToken,
          newPassword: newPassword,
        ),
      );
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await _remoteDataSource.changePassword(
        ChangePasswordRequestModel(
          currentPassword: currentPassword,
          newPassword: newPassword,
        ),
      );
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> setPassword(String newPassword) async {
    try {
      await _remoteDataSource.setPassword(NewPasswordRequestModel(newPassword));
      await _sessionManager.markPasswordSetupComplete();
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, UserProfile>> getMyProfile() async {
    try {
      final model = await _remoteDataSource.getMyProfile();
      return Right(model.profile);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, UserProfile>> completeProfile({
    required String phoneNumber,
    required String guardianName,
    required String guardianPhoneNumber,
    required String guardianRelation,
    String? gender,
    DateTime? dateOfBirth,
    Uint8List? profileImageBytes,
    String? profileImageName,
  }) async {
    try {
      final model = await _remoteDataSource.completeProfile(
        CompleteProfileRequestModel(
          phoneNumber: phoneNumber,
          guardianName: guardianName,
          guardianPhoneNumber: guardianPhoneNumber,
          guardianRelation: guardianRelation,
          gender: gender,
          dateOfBirth: dateOfBirth,
          profileImageBytes: profileImageBytes,
          profileImageName: profileImageName,
        ),
      );
      if (model.profile.isProfileComplete) {
        await _sessionManager.markProfileComplete();
      }
      return Right(model.profile);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, AssignedRoles>> getMyRoles() async {
    try {
      final roles = await _remoteDataSource.getMyRoles();
      return Right(roles.toEntity());
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, List<DeviceSession>>> getSessions() async {
    try {
      final sessions = await _remoteDataSource.getSessions();
      return Right(sessions.map((session) => session.toEntity()).toList());
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      final refreshToken = await SecureStorageHelper.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        await _sessionManager.clearSession();
        return const Right(unit);
      }
      await _remoteDataSource.logout(refreshToken);
      await _sessionManager.clearSession();
      return const Right(unit);
    } on DioException catch (error) {
      await _sessionManager.clearSession();
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      await _sessionManager.clearSession();
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> logoutAll() async {
    try {
      await _remoteDataSource.logoutAll();
      await _sessionManager.clearSession();
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  @override
  Future<Either<Failure, Unit>> revokeSession(String sessionId) async {
    try {
      await _remoteDataSource.revokeSession(sessionId);
      return const Right(unit);
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }

  Future<void> _persistSession(LoginResponseModel response) =>
      _sessionManager.saveUserFromToken(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
        requiresProfileCompletion: response.requiresProfileCompletion,
        requiresPasswordSetup: response.requiresPasswordSetup,
        timeZoneId: response.timeZoneId,
      );
}
