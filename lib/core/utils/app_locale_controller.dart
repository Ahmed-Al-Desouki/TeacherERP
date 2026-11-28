import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' as intl;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class AppLocaleController extends ChangeNotifier {
  static const String _preferenceKey = 'app_locale';

  Locale _locale = const Locale('ar');

  AppLocaleController() {
    intl.Intl.defaultLocale = _locale.languageCode;
  }

  Locale get locale => _locale;

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final savedLanguageCode = preferences.getString(_preferenceKey);
    final savedLocale = _localeForLanguageCode(savedLanguageCode);
    if (savedLocale != null) _applyLocale(savedLocale);
  }

  Future<void> setLocale(Locale requestedLocale) async {
    final supportedLocale = _localeForLanguageCode(
      requestedLocale.languageCode,
    );
    if (supportedLocale == null || supportedLocale == _locale) return;

    _applyLocale(supportedLocale);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_preferenceKey, supportedLocale.languageCode);
  }

  Locale? _localeForLanguageCode(String? languageCode) {
    if (languageCode == null) return null;
    for (final supportedLocale in AppLocalizations.supportedLocales) {
      if (supportedLocale.languageCode == languageCode) return supportedLocale;
    }
    return null;
  }

  void _applyLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    intl.Intl.defaultLocale = locale.languageCode;
    notifyListeners();
  }
}
