import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/auth_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileState());

  final AuthRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearFailure: true));
    final result = await _repository.getMyProfile();
    result.fold(
      (failure) =>
          emit(state.copyWith(status: ProfileStatus.failure, failure: failure)),
      (profile) => emit(
        state.copyWith(
          status: ProfileStatus.ready,
          profile: profile,
          clearFailure: true,
        ),
      ),
    );
  }

  Future<void> complete({
    required String phoneNumber,
    required String guardianName,
    required String guardianPhoneNumber,
    required String guardianRelation,
    String? gender,
    DateTime? dateOfBirth,
    Uint8List? profileImageBytes,
    String? profileImageName,
  }) async {
    emit(state.copyWith(status: ProfileStatus.saving, clearFailure: true));
    final result = await _repository.completeProfile(
      phoneNumber: phoneNumber,
      guardianName: guardianName,
      guardianPhoneNumber: guardianPhoneNumber,
      guardianRelation: guardianRelation,
      gender: gender,
      dateOfBirth: dateOfBirth,
      profileImageBytes: profileImageBytes,
      profileImageName: profileImageName,
    );
    result.fold(
      (failure) =>
          emit(state.copyWith(status: ProfileStatus.failure, failure: failure)),
      (profile) => emit(
        state.copyWith(
          status: profile.isProfileComplete
              ? ProfileStatus.saved
              : ProfileStatus.ready,
          profile: profile,
          clearFailure: true,
        ),
      ),
    );
  }
}
