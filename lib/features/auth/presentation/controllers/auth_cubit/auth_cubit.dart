import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/repositories/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthIdle());

  Future<void> registerStudent({
    required String fullName,
    required String email,
    required String password,
    Uint8List? profileImageBytes,
    String? profileImageName,
  }) => _submit(
    AuthAction.registerStudent,
    () => _authRepository.registerStudent(
      fullName: fullName,
      email: email,
      password: password,
      profileImageBytes: profileImageBytes,
      profileImageName: profileImageName,
    ),
  );

  Future<void> verifyStudentOtp({
    required String email,
    required String otpCode,
  }) => _submit(
    AuthAction.verifyStudentOtp,
    () => _authRepository.verifyStudentOtp(email: email, otpCode: otpCode),
  );

  Future<void> login({required String email, required String password}) =>
      _submit(
        AuthAction.login,
        () => _authRepository.login(email: email, password: password),
      );

  Future<void> activateAssistant({
    required String email,
    required String otpCode,
  }) => _submit(
    AuthAction.activateAssistant,
    () => _authRepository.activateAssistant(email: email, otpCode: otpCode),
  );

  Future<void> googleSignIn() =>
      _submit(AuthAction.googleSignIn, _authRepository.googleSignIn);

  Future<void> _submit(
    AuthAction action,
    Future<Either<Failure, Unit>> Function() operation,
  ) async {
    if (state is AuthLoading) return;
    emit(AuthLoading(action));
    try {
      final result = await operation();
      result.fold((failure) {
        if (failure.errorCode == 'GOOGLE_SIGN_IN_CANCELLED') {
          emit(AuthIdle());
        } else {
          emit(AuthFailed(action, failure));
        }
      }, (_) => emit(AuthSucceeded(action)));
    } catch (_) {
      emit(AuthFailed(action, ServerFailure.unexpected()));
    }
  }
}
