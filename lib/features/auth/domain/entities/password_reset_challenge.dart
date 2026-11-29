class PasswordResetChallenge {
  const PasswordResetChallenge({
    required this.expiresInSeconds,
    required this.resendAvailableInSeconds,
  });

  final int expiresInSeconds;
  final int resendAvailableInSeconds;
}
