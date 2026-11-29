import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/session_manager.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'role_discovery_state.dart';

class RoleDiscoveryCubit extends Cubit<RoleDiscoveryState> {
  RoleDiscoveryCubit(this._repository, this._sessionManager)
    : super(const RoleDiscoveryState());

  final AuthRepository _repository;
  final SessionManager _sessionManager;

  Future<void> load() async {
    emit(
      state.copyWith(status: RoleDiscoveryStatus.loading, clearFailure: true),
    );
    final result = await _repository.getMyRoles();
    result.fold(
      (failure) => emit(
        state.copyWith(status: RoleDiscoveryStatus.failure, failure: failure),
      ),
      (roles) => emit(
        state.copyWith(
          status: RoleDiscoveryStatus.ready,
          assignedRoles: roles,
          selectedRole: roles.roles.length == 1 ? roles.roles.single : null,
          clearFailure: true,
        ),
      ),
    );
  }

  void select(String role) {
    if (state.assignedRoles?.roles.contains(role) != true) return;
    emit(state.copyWith(selectedRole: role, clearFailure: true));
  }

  Future<bool> continueWithRole() async {
    final roles = state.assignedRoles?.roles;
    final role = state.selectedRole;
    if (roles == null || role == null) return false;
    emit(state.copyWith(status: RoleDiscoveryStatus.selecting));
    final selected = await _sessionManager.selectAssignedRole(role, roles);
    if (selected) await _sessionManager.markRoleDiscoveryComplete();
    emit(
      state.copyWith(
        status: selected
            ? RoleDiscoveryStatus.ready
            : RoleDiscoveryStatus.failure,
      ),
    );
    return selected;
  }
}
