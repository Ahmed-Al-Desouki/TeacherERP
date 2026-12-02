import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  LocalNotificationService._();

  static final LocalNotificationService instance = LocalNotificationService._();

  static const String channelId = 'teacher_erp_push';
  static const String channelName = 'إشعارات Smart Teacher ERP';
  static const String channelDescription =
      'تنبيهات الواجبات والمواد التعليمية وتحديثات التطبيق';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized || kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
      ),
    );

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            channelId,
            channelName,
            description: channelDescription,
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
          ),
        );

    _initialized = true;
  }

  Future<void> showForegroundMessage(RemoteMessage message) async {
    if (!_initialized) return;

    final notification = message.notification;
    if (notification == null) return;

    final id = (message.data['notificationId']?.hashCode ??
            message.messageId?.hashCode ??
            DateTime.now().millisecondsSinceEpoch) &
        0x7fffffff;

    await _plugin.show(
      id: id,
      title: notification.title ?? 'Smart Teacher ERP',
      body: notification.body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelName,
          channelDescription: channelDescription,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
      ),
      payload: message.data['notificationId'],
    );
  }
}
