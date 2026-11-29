part of 'auth_cubit.dart';

enum AuthAction {
  registerStudent,
  verifyStudentOtp,
  login,
  activateAssistant,
  googleSignIn,
}

sealed class AuthState {}

final class AuthIdle extends AuthState {}

final class AuthLoading extends AuthState {
  final AuthAction action;

  AuthLoading(this.action);
}

final class AuthSucceeded extends AuthState {
  final AuthAction action;

  AuthSucceeded(this.action);
}

final class AuthFailed extends AuthState {
  final AuthAction action;
  final Failure failure;

  AuthFailed(this.action, this.failure);
}
