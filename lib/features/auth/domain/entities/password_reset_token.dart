class PasswordResetToken {
  const PasswordResetToken({
    required this.value,
    required this.expiresInSeconds,
  });

  final String value;
  final int expiresInSeconds;
}
