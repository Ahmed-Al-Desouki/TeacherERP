import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'core/utils/app_diagnostics.dart';
import 'core/utils/app_locale_controller.dart';
import 'core/di/service_locator.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppDiagnostics.initialize();

  await setupServiceLocator();
  await getIt<AppLocaleController>().load();

  runApp(const SmartTeacherApp());
}

class SmartTeacherApp extends StatelessWidget {
  const SmartTeacherApp({super.key});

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
