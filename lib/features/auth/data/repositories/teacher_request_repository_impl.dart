import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/teacher_access_request.dart';
import '../../domain/repositories/teacher_request_repository.dart';
import '../datasources/teacher_request_remote_data_source.dart';
import '../models/teacher_access_request_models.dart';

class TeacherRequestRepositoryImpl implements TeacherRequestRepository {
  const TeacherRequestRepositoryImpl(this._remoteDataSource);

  final TeacherRequestRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, TeacherRequestOtpChallenge>> submit({
    required String fullName,
    required String email,
    required String subject,
    String? note,
  }) async => _guard(
    () async => (await _remoteDataSource.submit(
      SubmitTeacherRequestModel(
        fullName: fullName.trim(),
        email: email.trim(),
        subject: subject.trim(),
        note: note?.trim(),
      ),
    )).challenge,
  );

  @override
  Future<Either<Failure, TeacherRequestCredential>> verify({
    required String email,
    required String otpCode,
  }) async => _guard(
    () async => (await _remoteDataSource.verify(
      VerifyTeacherRequestModel(email: email.trim(), otpCode: otpCode),
    )).credential,
  );

  @override
  Future<Either<Failure, TeacherRequestStatus>> status(String token) async =>
      _guard(
        () async => (await _remoteDataSource.status(
          TeacherRequestTokenModel(token),
        )).status,
      );

  @override
  Future<Either<Failure, TeacherRequestPreview>> preview(String token) async =>
      _guard(
        () async => (await _remoteDataSource.preview(
          TeacherRequestTokenModel(token),
        )).preview,
      );

  @override
  Future<Either<Failure, TeacherRequestApproval>> approve(String token) async =>
      _guard(
        () async => (await _remoteDataSource.approve(
          TeacherRequestTokenModel(token),
        )).approval,
      );

  @override
  Future<Either<Failure, Unit>> reject(String token, {String? reason}) async =>
      _guard(() async {
        await _remoteDataSource.reject(
          RejectTeacherRequestModel(token, reason: reason),
        );
        return unit;
      });

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } on DioException catch (error) {
      return Left(ServerFailure.fromDioException(error));
    } catch (_) {
      return Left(ServerFailure.unexpected());
    }
  }
}
