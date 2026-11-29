import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../domain/entities/assigned_roles.dart';
import '../../domain/entities/user_profile.dart';

class CompleteProfileRequestModel {
  const CompleteProfileRequestModel({
    required this.phoneNumber,
    required this.guardianName,
    required this.guardianPhoneNumber,
    required this.guardianRelation,
    this.gender,
    this.dateOfBirth,
    this.profileImageBytes,
    this.profileImageName,
  });

  final String phoneNumber;
  final String guardianName;
  final String guardianPhoneNumber;
  final String guardianRelation;
  final String? gender;
  final DateTime? dateOfBirth;
  final Uint8List? profileImageBytes;
  final String? profileImageName;

  FormData toFormData() {
    final fields = <String, Object?>{
      'phoneNumber': phoneNumber,
      'guardianName': guardianName,
      'guardianPhoneNumber': guardianPhoneNumber,
      'guardianRelation': guardianRelation,
      if (gender != null) 'gender': gender,
      if (dateOfBirth != null) 'dateOfBirth': _dateOnly(dateOfBirth!),
      if (profileImageBytes != null && profileImageName != null)
        'profileImage': MultipartFile.fromBytes(
          profileImageBytes!,
          filename: profileImageName,
        ),
    };
    return FormData.fromMap(fields);
  }

  String _dateOnly(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';
}

class UserProfileModel {
  const UserProfileModel({required this.profile});

  final UserProfile profile;

  factory UserProfileModel.fromJson(Map<String, Object?> json) {
    String requiredString(String key) {
      final value = json[key];
      if (value is String) return value;
      throw FormatException('Invalid $key in profile response.');
    }

    String? optionalString(String key) {
      final value = json[key];
      if (value == null) return null;
      if (value is String) return value;
      throw FormatException('Invalid $key in profile response.');
    }

    final guardianJson = json['guardian'];
    GuardianProfile? guardian;
    if (guardianJson != null) {
      if (guardianJson is! Map<String, Object?>) {
        throw const FormatException('Invalid guardian in profile response.');
      }
      guardian = GuardianProfile(
        name: guardianJson['name'] as String? ?? '',
        phoneNumber: guardianJson['phoneNumber'] as String? ?? '',
        relation: guardianJson['relation'] as String? ?? 'Other',
      );
    }

    final missingFields = json['missingFields'];
    final percentage = json['completionPercentage'];
    final complete = json['isProfileComplete'];
    if (missingFields is! List<Object?> ||
        missingFields.any((field) => field is! String) ||
        percentage is! int ||
        percentage < 0 ||
        percentage > 100 ||
        complete is! bool) {
      throw const FormatException('Invalid profile completion fields.');
    }

    return UserProfileModel(
      profile: UserProfile(
        fullName: requiredString('fullName'),
        email: requiredString('email'),
        profileImageUrl: optionalString('profileImageUrl'),
        phoneNumber: optionalString('phoneNumber'),
        gender: optionalString('gender'),
        dateOfBirth: _parseDate(optionalString('dateOfBirth')),
        guardian: guardian,
        isProfileComplete: complete,
        completionPercentage: percentage,
        missingFields: missingFields.cast<String>(),
      ),
    );
  }

  static DateTime? _parseDate(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }
}

class AssignedRolesModel {
  const AssignedRolesModel({required this.email, required this.roles});

  factory AssignedRolesModel.fromJson(Map<String, Object?> json) {
    final email = json['email'];
    final roles = json['roles'];
    if (email is! String ||
        roles is! List<Object?> ||
        roles.any((role) => role is! String)) {
      throw const FormatException('Invalid assigned roles response.');
    }
    return AssignedRolesModel(email: email, roles: roles.cast<String>());
  }

  final String email;
  final List<String> roles;

  AssignedRoles toEntity() => AssignedRoles(email: email, roles: roles);
}
