import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'core/notifications/firebase_push_registration_service.dart';
import 'core/notifications/local_notification_service.dart';
import 'firebase_options.dart';
import 'core/utils/app_diagnostics.dart';
import 'core/utils/app_locale_controller.dart';
import 'core/di/service_locator.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppDiagnostics.initialize();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalNotificationService.instance.initialize();

  await setupServiceLocator();
  await getIt<FirebasePushRegistrationService>().initialize();
  await getIt<AppLocaleController>().load();

  runApp(const SmartTeacherApp());
}

class SmartTeacherApp extends StatefulWidget {
  const SmartTeacherApp({super.key});

  @override
  State<SmartTeacherApp> createState() => _SmartTeacherAppState();
}

class _SmartTeacherAppState extends State<SmartTeacherApp> {
  late final StreamSubscription<RemoteMessage> _foregroundMessages;

  @override
  void initState() {
    super.initState();
    _foregroundMessages = FirebaseMessaging.onMessage.listen((message) {
      unawaited(_showForegroundNotification(message));
    });
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    try {
      await LocalNotificationService.instance.showForegroundMessage(message);
    } catch (error) {
      if (kDebugMode) {
        debugPrint(
          'Foreground notification display failed: ${error.runtimeType}',
        );
      }
    }
  }

  @override
  void dispose() {
    _foregroundMessages.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localeController = getIt<AppLocaleController>();
    return AnimatedBuilder(
      animation: localeController,
      builder: (context, child) => MaterialApp.router(
        title: 'Smart Teacher ERP',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.themeFor(
          Brightness.light,
          locale: localeController.locale,
        ),
        darkTheme: AppTheme.themeFor(
          Brightness.dark,
          locale: localeController.locale,
        ),
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
        locale: localeController.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}
