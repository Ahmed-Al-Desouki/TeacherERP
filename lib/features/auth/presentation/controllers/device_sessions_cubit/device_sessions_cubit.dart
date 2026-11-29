import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failures.dart';
import '../../../domain/entities/device_session.dart';
import '../../../domain/repositories/auth_repository.dart';

part 'device_sessions_state.dart';

class DeviceSessionsCubit extends Cubit<DeviceSessionsState> {
  final AuthRepository _authRepository;

  DeviceSessionsCubit(this._authRepository) : super(DeviceSessionsInitial());

  bool get isBusy => state is DeviceSessionsLoading;

  List<DeviceSession> get sessions => switch (state) {
    DeviceSessionsLoaded(:final sessions) => sessions,
    DeviceSessionsLoading(:final previousSessions) => previousSessions,
    DeviceSessionsFailed(:final previousSessions) => previousSessions,
    DeviceSessionsInitial() => const [],
  };

  Future<void> loadSessions() async {
    if (isBusy) return;
    await _loadSessions(DeviceSessionAction.load);
  }

  Future<void> revokeSession(DeviceSession session) async {
    if (isBusy || session.isCurrent) return;
    final previousSessions = sessions;
    emit(
      DeviceSessionsLoading(
        action: DeviceSessionAction.revoke,
        previousSessions: previousSessions,
        targetSessionId: session.id,
      ),
    );
    final result = await _authRepository.revokeSession(session.id);
    final failure = result.fold((failure) => failure, (_) => null);
    if (failure != null) {
      emit(
        DeviceSessionsFailed(
          action: DeviceSessionAction.revoke,
          failure: failure,
          previousSessions: previousSessions,
        ),
      );
      return;
    }
    await _loadSessions(
      DeviceSessionAction.revoke,
      previousSessions: previousSessions,
    );
  }

  Future<void> logoutCurrentDevice() => _logout(DeviceSessionAction.logout);

  Future<void> logoutAllDevices() => _logout(DeviceSessionAction.logoutAll);

  Future<void> _logout(DeviceSessionAction action) async {
    if (isBusy) return;
    final previousSessions = sessions;
    emit(
      DeviceSessionsLoading(action: action, previousSessions: previousSessions),
    );
    final result = action == DeviceSessionAction.logout
        ? await _authRepository.logout()
        : await _authRepository.logoutAll();
    result.fold(
      (failure) => emit(
        DeviceSessionsFailed(
          action: action,
          failure: failure,
          previousSessions: previousSessions,
        ),
      ),
      (_) {},
    );
  }

  Future<void> _loadSessions(
    DeviceSessionAction action, {
    List<DeviceSession> previousSessions = const [],
  }) async {
    emit(
      DeviceSessionsLoading(action: action, previousSessions: previousSessions),
    );
    final result = await _authRepository.getSessions();
    result.fold(
      (failure) => emit(
        DeviceSessionsFailed(
          action: action,
          failure: failure,
          previousSessions: previousSessions,
        ),
      ),
      (items) => emit(DeviceSessionsLoaded(items, action: action)),
    );
  }
}
