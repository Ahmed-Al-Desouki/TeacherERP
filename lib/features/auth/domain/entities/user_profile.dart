class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.profileImageUrl,
    required this.phoneNumber,
    required this.gender,
    required this.dateOfBirth,
    required this.guardian,
    required this.isProfileComplete,
    required this.completionPercentage,
    required this.missingFields,
  });

  final String fullName;
  final String email;
  final String? profileImageUrl;
  final String? phoneNumber;
  final String? gender;
  final DateTime? dateOfBirth;
  final GuardianProfile? guardian;
  final bool isProfileComplete;
  final int completionPercentage;
  final List<String> missingFields;
}

class GuardianProfile {
  const GuardianProfile({
    required this.name,
    required this.phoneNumber,
    required this.relation,
  });

  final String name;
  final String phoneNumber;
  final String relation;
}
