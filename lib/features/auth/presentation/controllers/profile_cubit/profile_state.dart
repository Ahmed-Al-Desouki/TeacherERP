import '../../../../../core/errors/failures.dart';
import '../../../domain/entities/user_profile.dart';

enum ProfileStatus { initial, loading, ready, saving, saved, failure }

class ProfileState {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.failure,
  });

  final ProfileStatus status;
  final UserProfile? profile;
  final Failure? failure;

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    Failure? failure,
    bool clearFailure = false,
  }) => ProfileState(
    status: status ?? this.status,
    profile: profile ?? this.profile,
    failure: clearFailure ? null : failure ?? this.failure,
  );
}
