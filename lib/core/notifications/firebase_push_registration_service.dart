import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import 'package:smart_teacher_erp/core/storage/secure_storage_helper.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Notification payloads are rendered by Android while the app is in background.
}

class FirebasePushRegistrationService {
  FirebasePushRegistrationService(this._apiService);

  final ApiService _apiService;
  StreamSubscription<String>? _registrationSubscription;
  bool _initialized = false;
  String? _registeredToken;
  String? _registrationId;
  Future<void> _tokenRegistrationQueue = Future<void>.value();

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    _initialized = true;
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    _registrationSubscription = FirebaseMessaging.instance.onRegistered.listen(
      (registrationId) {
        _registrationId = registrationId;
        if (kDebugMode) debugPrint('FCM registration event received.');
        unawaited(_registerToken(registrationId));
      },
      onError: (Object error) {
        if (kDebugMode) {
          debugPrint(
            'FCM token refresh failed: ${_describeFirebaseError(error)}',
          );
        }
      },
    );
  }

  Future<void> registerCurrentDevice() async {
    if (!_initialized || kIsWeb) return;
    final accessToken = await SecureStorageHelper.getAccessToken();
    if (accessToken == null || accessToken.isEmpty) return;

    try {
      final permission = await FirebaseMessaging.instance.requestPermission();
      if (permission.authorizationStatus != AuthorizationStatus.authorized &&
          permission.authorizationStatus != AuthorizationStatus.provisional) {
        return;
      }
      await FirebaseMessaging.instance.register();
      final registrationId = _registrationId;
      if (registrationId != null && registrationId.isNotEmpty) {
        await _registerToken(registrationId);
      }
    } catch (error) {
      if (kDebugMode) {
        debugPrint(
          'FCM device registration failed: ${_describeFirebaseError(error)}',
        );
      }
    }
  }

  Future<void> unregisterCurrentDevice() async {
    if (!_initialized || kIsWeb) return;
    try {
      // Unregistering locally stops delivery after logout. FCM removes the
      // server-side stale ID when it reports that the registration is invalid.
      await FirebaseMessaging.instance.unregister();
      _registeredToken = null;
      _registrationId = null;
    } catch (error) {
      if (kDebugMode) {
        debugPrint('FCM device removal failed: ${error.runtimeType}');
      }
    }
  }

  Future<void> _registerToken(String token) async {
    if (await SecureStorageHelper.getAccessToken() == null) return;
    if (_registeredToken == token) return;
    final previous = _tokenRegistrationQueue;
    final next = Completer<void>();
    _tokenRegistrationQueue = next.future;
    await previous;
    try {
      if (_registeredToken == token) return;
      await _apiService.post(ApiConstants.notificationDevices, {
        'token': token,
        'platform': defaultTargetPlatform.name.toLowerCase(),
      });
      _registeredToken = token;
      if (kDebugMode) debugPrint('FCM device registered with API.');
    } catch (error) {
      if (kDebugMode) {
        debugPrint('FCM token sync failed: ${_describeFirebaseError(error)}');
      }
    } finally {
      next.complete();
    }
  }

  String _describeFirebaseError(Object error) {
    if (error is FirebaseException) {
      return '${error.plugin}/${error.code}';
    }
    return error.runtimeType.toString();
  }

  Future<void> dispose() async => _registrationSubscription?.cancel();
}
