import 'package:flutter/material.dart';

/// Semantic color values shared by the application's light and dark themes.
abstract final class AppColors {
  static const Color primary = Color(0xFF1E40AF);
  static const Color royalHeroStart = Color(0xFF1E3A8A);
  static const Color royalHeroEnd = Color(0xFF2563EB);
  static const Color dashboardHeroStart = Color(0xFF0F766E);
  static const Color dashboardHeroEnd = Color(0xFF115E59);
  static const Color authHeroStart = Color(0xFF1E40AF);
  static const Color authHeroEnd = Color(0xFF0F766E);
  static const Color workspaceHeroStart = Color(0xFF0B192C);
  static const Color workspaceHeroEnd = Color(0xFF1E3A8A);
  static const Color spotlightStart = Color(0xFF0F766E);
  static const Color spotlightEnd = Color(0xFF115E59);
  static const Color criticalHeroStart = Color(0xFFDC2626);
  static const Color criticalHeroEnd = Color(0xFFEF4444);
  static const Color successAccent = Color(0xFF16A34A);
  static const Color warningAccent = Color(0xFFD97706);
  static const Color amberAccent = Color(0xFFF59E0B);
  static const Color studentCardAmberTrim = Color(0xFFD97706);
  static const Color primaryContainer = Color(0xFFDBEAFE);
  static const Color onPrimaryContainer = Color(0xFF1E3A8A);
  static const Color primaryDark = Color(0xFF1E3A8A);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color darkPrimary = Color(0xFF93C5FD);
  static const Color darkPrimaryContainer = Color(0xFF1E3A5F);

  static const Color secondary = Color(0xFF0F766E);
  static const Color secondaryContainer = Color(0xFFCCFBF1);
  static const Color darkSecondary = Color(0xFF5EEAD4);
  static const Color darkSecondaryContainer = Color(0xFF134E4A);

  static const Color scaffoldBackground = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color darkBackground = Color(0xFF0B1220);
  static const Color darkSurface = Color(0xFF111B2E);
  static const Color darkSurfaceVariant = Color(0xFF1E293B);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);

  static const Color border = Color(0xFFE2E8F0);
  static const Color darkBorder = Color(0xFF334155);
  static const Color focusedBorder = Color(0xFF2563EB);
  static const Color inputFill = Color(0xFFF8FAFC);

  static const Color error = Color(0xFFB91C1C);
  static const Color darkError = Color(0xFFF87171);
  static const Color success = successAccent;
  static const Color darkSuccess = Color(0xFF4ADE80);
  static const Color successContainer = Color(0xFFDCFCE7);
  static const Color darkSuccessContainer = Color(0xFF14532D);
  static const Color warning = warningAccent;
  static const Color darkWarning = Color(0xFFFBBF24);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color darkWarningContainer = Color(0xFF713F12);
  static const Color info = Color(0xFF0369A1);
  static const Color darkInfo = Color(0xFF38BDF8);
  static const Color infoContainer = Color(0xFFE0F2FE);
  static const Color darkInfoContainer = Color(0xFF0C4A6E);
}
