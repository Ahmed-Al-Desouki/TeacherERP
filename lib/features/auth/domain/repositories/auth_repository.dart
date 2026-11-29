import 'dart:typed_data';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/device_session.dart';
import '../entities/password_reset_challenge.dart';
import '../entities/password_reset_token.dart';
import '../entities/user_profile.dart';
import '../entities/assigned_roles.dart';

abstract class AuthRepository {
  Future<Either<Failure, Unit>> registerStudent({
    required String fullName,
    required String email,
    required String password,
    Uint8List? profileImageBytes,
    String? profileImageName,
  });

  Future<Either<Failure, Unit>> verifyStudentOtp({
    required String email,
    required String otpCode,
  });

  Future<Either<Failure, Unit>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> activateAssistant({
    required String email,
    required String otpCode,
  });

  Future<Either<Failure, Unit>> googleSignIn();

  Future<Either<Failure, PasswordResetChallenge>> forgotPassword(String email);

  Future<Either<Failure, PasswordResetToken>> verifyResetOtp({
    required String email,
    required String otpCode,
  });

  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String resetToken,
    required String newPassword,
  });

  Future<Either<Failure, Unit>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<Either<Failure, Unit>> setPassword(String newPassword);

  Future<Either<Failure, UserProfile>> getMyProfile();

  Future<Either<Failure, UserProfile>> completeProfile({
    required String phoneNumber,
    required String guardianName,
    required String guardianPhoneNumber,
    required String guardianRelation,
    String? gender,
    DateTime? dateOfBirth,
    Uint8List? profileImageBytes,
    String? profileImageName,
  });

  Future<Either<Failure, AssignedRoles>> getMyRoles();

  Future<Either<Failure, List<DeviceSession>>> getSessions();

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, Unit>> logoutAll();

  Future<Either<Failure, Unit>> revokeSession(String sessionId);
}
