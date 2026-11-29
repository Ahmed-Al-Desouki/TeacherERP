class DeviceSession {
  final String id;
  final String deviceName;
  final DateTime createdAt;
  final DateTime lastActiveAt;
  final bool isCurrent;

  const DeviceSession({
    required this.id,
    required this.deviceName,
    required this.createdAt,
    required this.lastActiveAt,
    required this.isCurrent,
  });
}
