import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' as intl;

/// Locale-aware date, time, and currency formatting for shared UI.
abstract final class AppFormatters {
  static String date(DateTime value, {Locale? locale}) =>
      intl.DateFormat.yMMMd(_localeName(locale)).format(value);

  static String time(DateTime value, {Locale? locale}) =>
      intl.DateFormat.jm(_localeName(locale)).format(value);

  static String dateTime(DateTime value, {Locale? locale}) =>
      intl.DateFormat.yMMMd(_localeName(locale)).add_jm().format(value);

  static String currency(
    num value, {
    Locale? locale,
    String currencyCode = 'EGP',
    String? symbol,
    int fractionDigits = 2,
  }) => intl.NumberFormat.currency(
    locale: _localeName(locale),
    name: currencyCode,
    symbol: symbol,
    decimalDigits: fractionDigits,
  ).format(value);

  static String _localeName(Locale? locale) =>
      locale?.toLanguageTag() ?? intl.Intl.getCurrentLocale();
}
