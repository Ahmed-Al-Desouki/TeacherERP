import '../../../../../core/errors/failures.dart';
import '../../../domain/entities/assigned_roles.dart';

enum RoleDiscoveryStatus { initial, loading, ready, selecting, failure }

class RoleDiscoveryState {
  const RoleDiscoveryState({
    this.status = RoleDiscoveryStatus.initial,
    this.assignedRoles,
    this.selectedRole,
    this.failure,
  });

  final RoleDiscoveryStatus status;
  final AssignedRoles? assignedRoles;
  final String? selectedRole;
  final Failure? failure;

  RoleDiscoveryState copyWith({
    RoleDiscoveryStatus? status,
    AssignedRoles? assignedRoles,
    String? selectedRole,
    Failure? failure,
    bool clearFailure = false,
  }) => RoleDiscoveryState(
    status: status ?? this.status,
    assignedRoles: assignedRoles ?? this.assignedRoles,
    selectedRole: selectedRole ?? this.selectedRole,
    failure: clearFailure ? null : failure ?? this.failure,
  );
}
