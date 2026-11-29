import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceIdentity {
  static const String _deviceIdKey = 'installation_device_id';
  static final Random _secureRandom = Random.secure();

  Future<String> get deviceId async {
    final preferences = await SharedPreferences.getInstance();
    final savedId = preferences.getString(_deviceIdKey);
    if (savedId != null && savedId.isNotEmpty) return savedId;

    final generatedId = List<int>.generate(
      32,
      (_) => _secureRandom.nextInt(256),
      growable: false,
    ).map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    await preferences.setString(_deviceIdKey, generatedId);
    return generatedId;
  }

  String get deviceInfo => '${defaultTargetPlatform.name} app';
}
