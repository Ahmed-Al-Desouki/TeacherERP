import '../../../../../core/errors/failures.dart';

enum PasswordLifecycleStage {
  requestCode,
  verifyCode,
  setNewPassword,
  update,
  completed,
}

enum PasswordLifecycleAction {
  requestCode,
  resendCode,
  verifyCode,
  resetPassword,
  changePassword,
  setPassword,
}

enum PasswordUpdateMode { change, set }

class PasswordLifecycleState {
  const PasswordLifecycleState({
    this.stage = PasswordLifecycleStage.requestCode,
    this.action,
    this.isLoading = false,
    this.failure,
    this.expiresInSeconds,
    this.expiryTotalSeconds,
    this.resendAvailableInSeconds,
    this.isSuccess = false,
    this.updateMode,
  });

  final PasswordLifecycleStage stage;
  final PasswordLifecycleAction? action;
  final bool isLoading;
  final Failure? failure;
  final int? expiresInSeconds;
  final int? expiryTotalSeconds;
  final int? resendAvailableInSeconds;
  final bool isSuccess;
  final PasswordUpdateMode? updateMode;

  PasswordLifecycleState copyWith({
    PasswordLifecycleStage? stage,
    PasswordLifecycleAction? action,
    bool? isLoading,
    Failure? failure,
    int? expiresInSeconds,
    int? expiryTotalSeconds,
    int? resendAvailableInSeconds,
    bool? isSuccess,
    PasswordUpdateMode? updateMode,
  }) => PasswordLifecycleState(
    stage: stage ?? this.stage,
    action: action ?? this.action,
    isLoading: isLoading ?? this.isLoading,
    failure: failure,
    expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
    expiryTotalSeconds: expiryTotalSeconds ?? this.expiryTotalSeconds,
    resendAvailableInSeconds:
        resendAvailableInSeconds ?? this.resendAvailableInSeconds,
    isSuccess: isSuccess ?? this.isSuccess,
    updateMode: updateMode ?? this.updateMode,
  );
}
