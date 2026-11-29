import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../networking/api_constants.dart';

class SecureStorageHelper {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: true),
  );

  static const String _userIdKey = 'user_id';
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _authSessionKey = 'auth_session';
  static const String _pendingTeacherQrKey = 'pending_teacher_request_qr';
  static const String _pendingTeacherQrSavedImageTokenKey =
      'pending_teacher_request_qr_saved_image_token';

  static Future<bool> isPendingTeacherRequestQrImageSaved(String token) async =>
      await _storage.read(key: _pendingTeacherQrSavedImageTokenKey) == token;

  static Future<void> markPendingTeacherRequestQrImageSaved(String token) =>
      _storage.write(key: _pendingTeacherQrSavedImageTokenKey, value: token);

  static Future<void> savePendingTeacherRequestQr({
    required String token,
    required String email,
    required DateTime expiresAtUtc,
  }) => _storage.write(
    key: _pendingTeacherQrKey,
    value: jsonEncode({
      'token': token,
      'email': email,
      'expiresAtUtc': expiresAtUtc.toUtc().toIso8601String(),
    }),
  );

  static Future<Map<String, String>?> getPendingTeacherRequestQr() async {
    final value = await _storage.read(key: _pendingTeacherQrKey);
    if (value == null) return null;
    try {
      final decoded = jsonDecode(value);
      if (decoded is! Map<String, dynamic>) throw const FormatException();
      final token = decoded['token'];
      final email = decoded['email'];
      final expiry = decoded['expiresAtUtc'];
      if (token is! String || token.isEmpty ||
          email is! String || email.isEmpty || expiry is! String) {
        throw const FormatException();
      }
      final expiresAtUtc = DateTime.parse(expiry).toUtc();
      if (!expiresAtUtc.isAfter(DateTime.now().toUtc())) {
        await clearPendingTeacherRequestQr();
        return null;
      }
      return {
        'token': token,
        'email': email,
        'expiresAtUtc': expiresAtUtc.toIso8601String(),
      };
    } catch (_) {
      await clearPendingTeacherRequestQr();
      return null;
    }
  }

  static Future<void> clearPendingTeacherRequestQr() async {
    await _storage.delete(key: _pendingTeacherQrKey);
    await _storage.delete(key: _pendingTeacherQrSavedImageTokenKey);
  }

  static Future<Map<String, Object?>?> _readAuthSession() async {
    final serialized = await _storage.read(key: _authSessionKey);
    if (serialized == null) return null;

    try {
      final decoded = jsonDecode(serialized);
      if (decoded is Map<String, dynamic>) {
        return Map<String, Object?>.from(decoded);
      }
    } catch (_) {
      return null;
    }

    return null;
  }

  static Future<String?> _readSessionField(
    String field,
    String legacyKey,
  ) async {
    final session = await _readAuthSession();
    final value = session?[field];
    if (value is String) return value;
    return _storage.read(key: legacyKey);
  }

  static Future<String?> getAccessToken() =>
      _readSessionField('accessToken', ApiConstants.tokenKey);

  static Future<String?> getRefreshToken() =>
      _readSessionField('refreshToken', ApiConstants.refreshTokenKey);

  static Future<String?> getUserRole() =>
      _readSessionField('role', ApiConstants.userRoleKey);

  static Future<bool> getRequiresProfileCompletion() async {
    final session = await _readAuthSession();
    return session?['requiresProfileCompletion'] == true;
  }

  static Future<bool> getRequiresPasswordSetup() async {
    final session = await _readAuthSession();
    return session?['requiresPasswordSetup'] == true;
  }

  static Future<bool> getRequiresRoleDiscovery() async {
    final session = await _readAuthSession();
    return session?['requiresRoleDiscovery'] == true;
  }

  static Future<String> getUserTimeZoneId() async {
    final session = await _readAuthSession();
    final value = session?['timeZoneId'];
    return value is String && value.isNotEmpty ? value : 'UTC';
  }

  static Future<String?> getActiveTeacherId() async =>
      await _storage.read(key: ApiConstants.activeTeacherIdKey);

  static Future<void> saveActiveTeacherId(String teacherId) async =>
      await _storage.write(
        key: ApiConstants.activeTeacherIdKey,
        value: teacherId,
      );

  static Future<void> clearActiveTeacherId() async =>
      await _storage.delete(key: ApiConstants.activeTeacherIdKey);

  static Future<String?> getUserId() => _readSessionField('userId', _userIdKey);

  static Future<String?> getUserName() async =>
      await _storage.read(key: _userNameKey);

  static Future<String?> getUserEmail() =>
      _readSessionField('email', _userEmailKey);

  static Future<void> saveUserData({
    required String accessToken,
    required String refreshToken,
    required String role,
    required String userId,
    required String email,
    bool requiresProfileCompletion = false,
    bool requiresPasswordSetup = false,
    bool requiresRoleDiscovery = false,
    String timeZoneId = 'UTC',
    String? name,
  }) async {
    await clearPendingTeacherRequestQr();
    await _writeAuthSession({
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'role': role,
      'userId': userId,
      'email': email,
      'requiresProfileCompletion': requiresProfileCompletion,
      'requiresPasswordSetup': requiresPasswordSetup,
      'requiresRoleDiscovery': requiresRoleDiscovery,
      'timeZoneId': timeZoneId,
    });
    if (name != null) {
      await _storage.write(key: _userNameKey, value: name);
    }
    await _deleteLegacySessionKeys();
  }

  static Future<void> updateTokens({
    required String newAccessToken,
    required String newRefreshToken,
    bool? requiresProfileCompletion,
    bool? requiresPasswordSetup,
    String? timeZoneId,
  }) async {
    final session = await _readAuthSession() ?? <String, Object?>{};
    session['accessToken'] = newAccessToken;
    session['refreshToken'] = newRefreshToken;
    session['role'] ??= await _storage.read(key: ApiConstants.userRoleKey);
    session['userId'] ??= await _storage.read(key: _userIdKey);
    session['email'] ??= await _storage.read(key: _userEmailKey);
    if (requiresProfileCompletion != null) {
      session['requiresProfileCompletion'] = requiresProfileCompletion;
    }
    if (requiresPasswordSetup != null) {
      session['requiresPasswordSetup'] = requiresPasswordSetup;
    }
    if (timeZoneId != null && timeZoneId.isNotEmpty) {
      session['timeZoneId'] = timeZoneId;
    }

    await _writeAuthSession(session);
    await _deleteLegacySessionKeys();
  }

  static Future<void> updateSessionRequirements({
    bool? requiresProfileCompletion,
    bool? requiresPasswordSetup,
    bool? requiresRoleDiscovery,
  }) async {
    final session = await _readAuthSession() ?? <String, Object?>{};
    if (requiresProfileCompletion != null) {
      session['requiresProfileCompletion'] = requiresProfileCompletion;
    }
    if (requiresPasswordSetup != null) {
      session['requiresPasswordSetup'] = requiresPasswordSetup;
    }
    if (requiresRoleDiscovery != null) {
      session['requiresRoleDiscovery'] = requiresRoleDiscovery;
    }
    await _writeAuthSession(session);
  }

  static Future<void> updateActiveRole(String role) async {
    final session = await _readAuthSession() ?? <String, Object?>{};
    session['role'] = role;
    await _writeAuthSession(session);
  }

  static Future<void> _writeAuthSession(Map<String, Object?> session) async {
    await _storage.write(key: _authSessionKey, value: jsonEncode(session));
  }

  static Future<void> _deleteLegacySessionKeys() async {
    await _storage.delete(key: ApiConstants.tokenKey);
    await _storage.delete(key: ApiConstants.refreshTokenKey);
    await _storage.delete(key: ApiConstants.userRoleKey);
    await _storage.delete(key: _userIdKey);
    await _storage.delete(key: _userEmailKey);
  }

  static Future<void> clearAll() async => await _storage.deleteAll();
}
