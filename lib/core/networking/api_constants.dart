import '../config/app_config.dart';

class ApiConstants {
  static String get baseUrl =>
      '${AppConfig.apiBaseUrl.replaceFirst(RegExp(r'/+$'), '')}/api/';

  static const String requestIdHeader = 'X-Request-ID';
  static const String teacherIdHeader = 'X-Teacher-Id';

  // Auth Endpoints
  static const String registerStudent = 'Users/students';
  static const String verifyOtp = 'Users/verify-otp';
  static const String login = 'Auth/login';
  static const String activateAssistant = 'Auth/activate';
  static const String googleSignIn = 'Auth/google';
  static const String forgotPassword = 'Auth/forgot-password';
  static const String verifyResetOtp = 'Auth/verify-reset-otp';
  static const String resetPassword = 'Auth/reset-password';
  static const String changePassword = 'Users/me/password';
  static const String setPassword = 'Users/me/set-password';
  static const String myProfile = 'Users/me/profile';
  static const String myRoles = 'Roles/my-roles';
  static const String refresh = 'Auth/refresh';
  static const String logout = 'Auth/logout';
  static const String logoutAll = 'Auth/logout-all';
  static const String sessions = 'Sessions';
  static const String teacherRequests = 'TeacherRequests';

  // Secure Storage Keys
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userRoleKey = 'user_role';
  static const String activeTeacherIdKey = 'active_teacher_id';
}
