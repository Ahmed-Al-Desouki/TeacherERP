import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'password_lifecycle_state.dart';

class PasswordLifecycleCubit extends Cubit<PasswordLifecycleState> {
  PasswordLifecycleCubit(this._authRepository, {PasswordUpdateMode? updateMode})
    : super(
        PasswordLifecycleState(
          updateMode: updateMode,
          stage: updateMode == null
              ? PasswordLifecycleStage.requestCode
              : PasswordLifecycleStage.update,
        ),
      );

  final AuthRepository _authRepository;
  Timer? _countdownTimer;
  String? _email;
  String? _resetToken;

  Future<void> requestReset(String email) async {
    if (state.isLoading) return;
    _email = email.trim();
    await _run(
      PasswordLifecycleAction.requestCode,
      _authRepository.forgotPassword(_email!),
      onSuccess: (result) {
        result.fold(
          (failure) => _fail(PasswordLifecycleAction.requestCode, failure),
          (challenge) {
            _startCountdown(
              expiresInSeconds: challenge.expiresInSeconds,
              resendAvailableInSeconds: challenge.resendAvailableInSeconds,
            );
            emit(
              state.copyWith(
                stage: PasswordLifecycleStage.verifyCode,
                action: PasswordLifecycleAction.requestCode,
                isLoading: false,
                failure: null,
                expiresInSeconds: challenge.expiresInSeconds,
                expiryTotalSeconds: challenge.expiresInSeconds,
                resendAvailableInSeconds: challenge.resendAvailableInSeconds,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> resendCode() async {
    if (state.isLoading ||
        _email == null ||
        (state.resendAvailableInSeconds ?? 0) > 0) {
      return;
    }
    final email = _email!;
    emit(
      state.copyWith(
        action: PasswordLifecycleAction.resendCode,
        isLoading: true,
        failure: null,
      ),
    );
    final result = await _authRepository.forgotPassword(email);
    result.fold(
      (failure) => _fail(PasswordLifecycleAction.resendCode, failure),
      (challenge) {
        _startCountdown(
          expiresInSeconds: challenge.expiresInSeconds,
          resendAvailableInSeconds: challenge.resendAvailableInSeconds,
        );
        emit(
          state.copyWith(
            stage: PasswordLifecycleStage.verifyCode,
            action: PasswordLifecycleAction.resendCode,
            isLoading: false,
            failure: null,
            expiresInSeconds: challenge.expiresInSeconds,
            expiryTotalSeconds: challenge.expiresInSeconds,
            resendAvailableInSeconds: challenge.resendAvailableInSeconds,
          ),
        );
      },
    );
  }

  Future<void> verifyResetOtp(String otpCode) async {
    final email = _email;
    if (state.isLoading || state.isSuccess || email == null) return;
    emit(
      state.copyWith(
        action: PasswordLifecycleAction.verifyCode,
        isLoading: true,
        failure: null,
      ),
    );
    final result = await _authRepository.verifyResetOtp(
      email: email,
      otpCode: otpCode,
    );
    result.fold(
      (failure) => _fail(PasswordLifecycleAction.verifyCode, failure),
      (token) {
        _resetToken = token.value;
        _startCountdown(expiresInSeconds: token.expiresInSeconds);
        emit(
          state.copyWith(
            stage: PasswordLifecycleStage.verifyCode,
            action: PasswordLifecycleAction.verifyCode,
            isLoading: false,
            failure: null,
            isSuccess: true,
            expiresInSeconds: token.expiresInSeconds,
            expiryTotalSeconds: token.expiresInSeconds,
            resendAvailableInSeconds: 0,
          ),
        );
        Future<void>.delayed(const Duration(milliseconds: 520), () {
          if (isClosed || !state.isSuccess) return;
          emit(
            state.copyWith(
              stage: PasswordLifecycleStage.setNewPassword,
              isSuccess: false,
            ),
          );
        });
      },
    );
  }

  Future<void> resetPassword(String newPassword) async {
    final email = _email;
    final resetToken = _resetToken;
    if (state.isLoading ||
        email == null ||
        resetToken == null ||
        (state.expiresInSeconds ?? 0) <= 0) {
      return;
    }
    await _perform(
      PasswordLifecycleAction.resetPassword,
      _authRepository.resetPassword(
        email: email,
        resetToken: resetToken,
        newPassword: newPassword,
      ),
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (state.isLoading) return;
    await _perform(
      PasswordLifecycleAction.changePassword,
      _authRepository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      ),
    );
  }

  Future<void> setPassword(String newPassword) async {
    if (state.isLoading) return;
    await _perform(
      PasswordLifecycleAction.setPassword,
      _authRepository.setPassword(newPassword),
    );
  }

  Future<void> _perform(
    PasswordLifecycleAction action,
    Future<Either<Failure, Unit>> operation,
  ) async {
    emit(state.copyWith(action: action, isLoading: true, failure: null));
    final result = await operation;
    result.fold(
      (failure) => _fail(action, failure),
      (_) => emit(
        state.copyWith(
          stage: PasswordLifecycleStage.completed,
          action: action,
          isLoading: false,
          failure: null,
          isSuccess: true,
          expiresInSeconds: 0,
        ),
      ),
    );
  }

  Future<void> _run<T>(
    PasswordLifecycleAction action,
    Future<T> operation, {
    required void Function(T result) onSuccess,
  }) async {
    emit(state.copyWith(action: action, isLoading: true, failure: null));
    final result = await operation;
    onSuccess(result);
  }

  void _fail(PasswordLifecycleAction action, Failure failure) {
    emit(
      state.copyWith(
        action: action,
        isLoading: false,
        failure: failure,
        isSuccess: false,
      ),
    );
  }

  void _startCountdown({
    required int expiresInSeconds,
    int resendAvailableInSeconds = 0,
  }) {
    _countdownTimer?.cancel();
    if (expiresInSeconds <= 0 && resendAvailableInSeconds <= 0) return;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      final expires = state.expiresInSeconds ?? 0;
      final resend = state.resendAvailableInSeconds ?? 0;
      emit(
        state.copyWith(
          expiresInSeconds: expires > 0 ? expires - 1 : 0,
          resendAvailableInSeconds: resend > 0 ? resend - 1 : 0,
          failure: state.failure,
        ),
      );
      if (expires <= 1 && resend <= 1) timer.cancel();
    });
  }

  @override
  Future<void> close() {
    _countdownTimer?.cancel();
    return super.close();
  }
}
