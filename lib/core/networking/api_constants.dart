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
  static const String refresh = 'Auth/refresh';

  // Secure Storage Keys
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userRoleKey = 'user_role';
  static const String activeTeacherIdKey = 'active_teacher_id';
}
