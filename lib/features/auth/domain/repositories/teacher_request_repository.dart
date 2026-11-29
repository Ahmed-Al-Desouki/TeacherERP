import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/teacher_access_request.dart';

abstract interface class TeacherRequestRepository {
  Future<Either<Failure, TeacherRequestOtpChallenge>> submit({
    required String fullName,
    required String email,
    required String subject,
    String? note,
  });

  Future<Either<Failure, TeacherRequestCredential>> verify({
    required String email,
    required String otpCode,
  });

  Future<Either<Failure, TeacherRequestStatus>> status(String token);

  Future<Either<Failure, TeacherRequestPreview>> preview(String token);

  Future<Either<Failure, TeacherRequestApproval>> approve(String token);

  Future<Either<Failure, Unit>> reject(String token, {String? reason});
}
