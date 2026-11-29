import '../../domain/entities/device_session.dart';

class DeviceSessionModel {
  final String id;
  final String deviceName;
  final DateTime createdAt;
  final DateTime lastActiveAt;
  final bool isCurrent;

  const DeviceSessionModel({
    required this.id,
    required this.deviceName,
    required this.createdAt,
    required this.lastActiveAt,
    required this.isCurrent,
  });

  factory DeviceSessionModel.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final deviceName = json['deviceName'];
    final createdAt = json['createdAt'];
    final lastActiveAt = json['lastActiveAt'];
    final isCurrent = json['isCurrent'];
    if (id is! String ||
        id.isEmpty ||
        deviceName is! String ||
        createdAt is! String ||
        lastActiveAt is! String ||
        isCurrent is! bool) {
      throw const FormatException('Invalid device session response.');
    }

    final parsedCreatedAt = DateTime.tryParse(createdAt);
    final parsedLastActiveAt = DateTime.tryParse(lastActiveAt);
    if (parsedCreatedAt == null || parsedLastActiveAt == null) {
      throw const FormatException('Invalid device session timestamp.');
    }

    return DeviceSessionModel(
      id: id,
      deviceName: deviceName,
      createdAt: parsedCreatedAt.toUtc(),
      lastActiveAt: parsedLastActiveAt.toUtc(),
      isCurrent: isCurrent,
    );
  }

  DeviceSession toEntity() => DeviceSession(
    id: id,
    deviceName: deviceName,
    createdAt: createdAt,
    lastActiveAt: lastActiveAt,
    isCurrent: isCurrent,
  );
}
