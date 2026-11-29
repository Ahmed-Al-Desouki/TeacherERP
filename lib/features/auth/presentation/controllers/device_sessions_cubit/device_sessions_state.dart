part of 'device_sessions_cubit.dart';

enum DeviceSessionAction { load, revoke, logout, logoutAll }

sealed class DeviceSessionsState {}

final class DeviceSessionsInitial extends DeviceSessionsState {}

final class DeviceSessionsLoading extends DeviceSessionsState {
  final DeviceSessionAction action;
  final List<DeviceSession> previousSessions;
  final String? targetSessionId;

  DeviceSessionsLoading({
    required this.action,
    required this.previousSessions,
    this.targetSessionId,
  });
}

final class DeviceSessionsLoaded extends DeviceSessionsState {
  final List<DeviceSession> sessions;
  final DeviceSessionAction action;

  DeviceSessionsLoaded(this.sessions, {required this.action});
}

final class DeviceSessionsFailed extends DeviceSessionsState {
  final DeviceSessionAction action;
  final Failure failure;
  final List<DeviceSession> previousSessions;

  DeviceSessionsFailed({
    required this.action,
    required this.failure,
    required this.previousSessions,
  });
}
