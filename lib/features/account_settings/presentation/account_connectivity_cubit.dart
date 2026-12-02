import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/domain/repositories/auth_repository.dart';

enum AccountConnectivityStatus { idle, checking, available, unavailable }

class AccountConnectivityState {
  const AccountConnectivityState({required this.status, this.checkedAt});
  final AccountConnectivityStatus status;
  final DateTime? checkedAt;
}

class AccountConnectivityCubit extends Cubit<AccountConnectivityState> {
  AccountConnectivityCubit(this._authRepository)
    : super(
        const AccountConnectivityState(status: AccountConnectivityStatus.idle),
      );

  final AuthRepository _authRepository;

  Future<void> check() async {
    if (state.status == AccountConnectivityStatus.checking) return;
    emit(
      AccountConnectivityState(
        status: AccountConnectivityStatus.checking,
        checkedAt: state.checkedAt,
      ),
    );
    try {
      final result = await _authRepository.getMyProfile();
      if (isClosed) return;
      result.fold(
        (_) => emit(
          AccountConnectivityState(
            status: AccountConnectivityStatus.unavailable,
            checkedAt: DateTime.now(),
          ),
        ),
        (_) => emit(
          AccountConnectivityState(
            status: AccountConnectivityStatus.available,
            checkedAt: DateTime.now(),
          ),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        AccountConnectivityState(
          status: AccountConnectivityStatus.unavailable,
          checkedAt: DateTime.now(),
        ),
      );
    }
  }
}
