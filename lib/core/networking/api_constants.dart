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
  static const String myTeachers = 'Teachers/mine';
  static const String currentTeacher = 'Teachers/current';
  static const String currentTeacherSettings = 'Teachers/current/settings';
  static const String currentTeacherProfile = 'Teachers/current/profile';
  static const String team = 'Team';
  static const String teamAssistants = 'Team/assistants';
  static const String attendanceSettings = 'Attendance/settings';
  static const String attendanceScan = 'Attendance/scan';
  static const String attendanceDisplayCode = 'Attendance/display-code';
  static const String attendanceSessions = 'Attendance/sessions';
  static const String attendanceManual = 'Attendance/manual';
  static const String pendingCompensations = 'Attendance/compensations/pending';
  static const String studentPayments = 'StudentPayments';
  static const String finance = 'Finance';
  static const String teacherMonthlyCollections = 'finance/monthly-collections';
  static const String teacherPlatformCommissions =
      'finance/platform-commissions';
  static const String administrationMonthlyCollections =
      'administration/financial-reports/monthly-collections';
  static const String administrationPaymobAdjustments =
      'administration/paymob-adjustments';
  static const String administrationPlatformCommissions =
      'administration/platform-commissions';
  static const String attendanceGroupScan = 'Attendance/group-scan';
  static const String attendanceGroupSession = 'Attendance/group-session';
  static const String groupAdmins = 'GroupAdmins';
  static const String attendanceAdminScan = 'Attendance/admin-scan';
  static const String attendanceAdminScanPreview =
      'Attendance/admin-scan/preview';
  static const String financeCashPayments = 'Finance/cash-payments';
  static const String myStudentCard = 'Students/me/card';
  static const String myStudentSchedule = 'students/me/schedule';
  static const String myStudentTimeline = 'students/me/timeline';
  static const String myCenters = 'Centers/mine';
  static const String centers = 'Centers';
  static const String directorySearch = 'Directory/search';
  static const String directoryTeachers = 'Directory/teachers';
  static const String teacherDashboard = 'dashboard/teacher';
  static const String administratorDashboard = 'dashboard/administrator';
  static const String groups = 'Groups';
  static const String scheduleSessions = 'Schedule/sessions';
  static const String scheduleAttachments = 'Schedule/attachments';
  static const String students = 'Students';
  static const String enrollment = 'Enrollment';
  static const String administrationCreateTeacher = 'Administration/teachers';
  static const String administrationCreateCenter = 'Administration/centers';
  static const String administrationCenterTeachers = 'Administration/centers';
  static const String administrationTeacherRequests =
      'Administration/teacher-requests';
  static const String notifications = 'Notifications';
  static const String notificationDevices = 'Notifications/devices';
  static const String audit = 'Audit';

  // Secure Storage Keys
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userRoleKey = 'user_role';
  static const String activeTeacherIdKey = 'active_teacher_id';
}
