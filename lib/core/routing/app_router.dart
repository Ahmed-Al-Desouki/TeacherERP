import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/service_locator.dart';
import '../utils/session_manager.dart';
import '../widgets/app_logo.dart';
import '../../features/design_preview/presentation/design_preview_screen.dart';
import '../../features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import '../../features/auth/presentation/controllers/device_sessions_cubit/device_sessions_cubit.dart';
import '../../features/auth/presentation/controllers/password_lifecycle_cubit/password_lifecycle_cubit.dart';
import '../../features/auth/presentation/controllers/password_lifecycle_cubit/password_lifecycle_state.dart';
import '../../features/auth/presentation/controllers/profile_cubit/profile_cubit.dart';
import '../../features/auth/presentation/controllers/role_discovery_cubit/role_discovery_cubit.dart';
import '../../features/auth/presentation/controllers/teacher_request_cubit/teacher_request_cubit.dart';
import '../../features/auth/presentation/screens/assistant_activation_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding_fallback_screen.dart';
import '../../features/auth/presentation/screens/student_otp_screen.dart';
import '../../features/auth/presentation/screens/student_registration_screen.dart';
import '../../features/auth/presentation/screens/device_sessions_screen.dart';
import '../../features/auth/presentation/screens/password_lifecycle_screen.dart';
import '../../features/auth/presentation/screens/profile_completion_screen.dart';
import '../../features/auth/presentation/screens/role_discovery_screen.dart';
import '../../features/auth/presentation/screens/teacher_access_request_screen.dart';
import '../../features/auth/presentation/screens/teacher_request_scanner_screen.dart';
import '../../features/home/presentation/role_home_screen.dart';
import '../../features/workspace/presentation/workspace_management_cubit.dart';
import '../../features/workspace/presentation/workspace_management_screens.dart';
import '../../features/workspace/presentation/workspace_teacher_profile_screen.dart';
import '../../features/centers/domain/center_models.dart';
import '../../features/centers/presentation/center_editor_screen.dart';
import '../../features/centers/presentation/centers_cubit.dart';
import '../../features/centers/presentation/centers_hub_screen.dart';

abstract class AppRouter {
  // 1. مسارات المصادقة والبداية (Auth & Onboarding)
  static const kSplash = '/';
  static const kOnboarding = '/onboarding';
  static const kLogin = '/login';
  static const kRegisterStudent = '/register-student';
  static const kVerifyOtp = '/verify-otp';
  static const kActivateAssistant = '/activate-assistant';
  static const kTeacherRequest = '/teacher-request';
  static const kTeacherRequestScanner = '/teacher-request/scan';
  static const kDesignPreview = '/design-preview';

  // 2. بوابات الدخول حسب الصلاحيات (Role-Based Gates)
  static const kStudentHome = '/student-home';
  static const kAssistantHome = '/assistant-home';
  static const kTeacherDashboard = '/teacher-dashboard';
  static const kAdministratorHome = '/administrator-home';
  static const kSessions = '/sessions';
  static const kPasswordReset = '/password-reset';
  static const kPasswordSettings = '/account/password';
  static const kWorkspaceSettings = '/workspace/settings';
  static const kTeacherProfile = '/workspace/profile';
  static const kAssistantTeam = '/workspace/team';
  static const kAttendanceSettings = '/workspace/attendance-settings';
  static const kCenters = '/workspace/centers';
  static const kCenterCreate = '/workspace/centers/new';
  static const kCenterEdit = '/workspace/centers/:id/edit';

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: kSplash,
    refreshListenable: getIt<SessionManager>(),
    redirect: _redirect,
    routes: [
      if (kDebugMode)
        GoRoute(
          path: kDesignPreview,
          builder: (context, state) => const DesignPreviewScreen(),
        ),
      GoRoute(
        path: kAdministratorHome,
        builder: (context, state) =>
            const RoleHomeScreen(kind: RoleHomeKind.administrator),
      ),
      GoRoute(
        path: kSessions,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<DeviceSessionsCubit>()..loadSessions(),
          child: const DeviceSessionsScreen(),
        ),
      ),
      GoRoute(
        path: kWorkspaceSettings,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<WorkspaceManagementCubit>()..loadTeacherSettings(),
          child: const WorkspaceTeacherSettingsScreen(),
        ),
      ),
      GoRoute(
        path: kTeacherProfile,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<WorkspaceManagementCubit>()..loadTeacherProfile(),
          child: const WorkspaceTeacherProfileScreen(),
        ),
      ),
      GoRoute(
        path: kAssistantTeam,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<WorkspaceManagementCubit>()..loadAssistants(),
          child: const AssistantTeamScreen(),
        ),
      ),
      GoRoute(
        path: kAttendanceSettings,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<WorkspaceManagementCubit>()..loadAttendanceSettings(),
          child: const AttendanceSettingsScreen(),
        ),
      ),
      GoRoute(
        path: kCenters,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CentersCubit>()..loadCenters(),
          child: const CentersHubScreen(),
        ),
      ),
      GoRoute(
        path: kCenterCreate,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CentersCubit>(),
          child: const CenterEditorScreen(),
        ),
      ),
      GoRoute(
        path: kCenterEdit,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CentersCubit>(),
          child: CenterEditorScreen(
            center: state.extra is CenterProfile
                ? state.extra! as CenterProfile
                : null,
          ),
        ),
      ),
      GoRoute(
        path: kPasswordReset,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<PasswordLifecycleCubit>(param1: null),
          child: const PasswordLifecycleScreen(),
        ),
      ),
      GoRoute(
        path: kPasswordSettings,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<PasswordLifecycleCubit>(param1: PasswordUpdateMode.change),
          child: const PasswordLifecycleScreen(
            updateMode: PasswordUpdateMode.change,
          ),
        ),
      ),
      GoRoute(
        path: kSplash,
        builder: (context, state) => const Scaffold(
          body: Center(child: AppLogo()),
        ), // سنستبدلها بـ SplashView
      ),
      GoRoute(
        path: kOnboarding,
        builder: (context, state) {
          final flow = state.uri.queryParameters['flow'];
          if (flow == 'password') {
            return BlocProvider(
              create: (_) =>
                  getIt<PasswordLifecycleCubit>(param1: PasswordUpdateMode.set),
              child: const PasswordLifecycleScreen(
                updateMode: PasswordUpdateMode.set,
              ),
            );
          }
          if (flow == 'profile') {
            return BlocProvider(
              create: (_) => getIt<ProfileCubit>()..load(),
              child: const ProfileCompletionScreen(),
            );
          }
          if (flow == 'role') {
            return BlocProvider(
              create: (_) => getIt<RoleDiscoveryCubit>()..load(),
              child: const RoleDiscoveryScreen(),
            );
          }
          return const OnboardingFallbackScreen();
        },
      ),
      GoRoute(
        path: kLogin,
        builder: (context, state) {
          final email = state.extra is String ? state.extra! as String : null;
          return BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: LoginScreen(
              key: ValueKey(state.uri.queryParameters['pendingQr']),
              initialEmail: email,
              showVerifiedMessage:
                  state.uri.queryParameters['verified'] == 'true',
            ),
          );
        },
      ),
      GoRoute(
        path: kRegisterStudent,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: const StudentRegistrationScreen(),
        ),
      ),
      GoRoute(
        path: kVerifyOtp,
        builder: (context, state) {
          final email = state.extra is String ? state.extra! as String : '';
          return BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: StudentOtpScreen(email: email),
          );
        },
      ),
      GoRoute(
        path: kActivateAssistant,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: const AssistantActivationScreen(),
        ),
      ),
      GoRoute(
        path: kTeacherRequest,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<TeacherRequestCubit>(),
          child: TeacherAccessRequestScreen(
            restorePendingQrOnOpen: state.extra == true,
          ),
        ),
      ),
      GoRoute(
        path: kTeacherRequestScanner,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<TeacherRequestCubit>(),
          child: const TeacherRequestScannerScreen(),
        ),
      ),

      // الشاشات الرئيسية المؤقتة حسب الدور
      GoRoute(
        path: kStudentHome,
        builder: (context, state) =>
            const RoleHomeScreen(kind: RoleHomeKind.tenantStudent),
      ),
      GoRoute(
        path: kAssistantHome,
        builder: (context, state) =>
            const RoleHomeScreen(kind: RoleHomeKind.tenantStaff),
      ),
      GoRoute(
        path: kTeacherDashboard,
        builder: (context, state) =>
            const RoleHomeScreen(kind: RoleHomeKind.tenantOwner),
      ),
    ],
  );

  static Future<String?> _redirect(
    BuildContext context,
    GoRouterState state,
  ) async {
    final session = getIt<SessionManager>();
    final location = state.matchedLocation;
    final isPublicAuthRoute =
        location == kLogin ||
        location == kRegisterStudent ||
        location == kVerifyOtp ||
        location == kActivateAssistant ||
        location == kTeacherRequest;
    final hasPublicAuthRoute = isPublicAuthRoute || location == kPasswordReset;
    final sessionStatus = await session.validateSession();

    if (sessionStatus == SessionStatus.invalid) {
      if (location == kSplash) return kLogin;
      final flow = state.uri.queryParameters['flow'];
      if (_isRoleHome(location) ||
          location == kSessions ||
          location == kTeacherRequestScanner ||
          location == kPasswordSettings ||
          location == kWorkspaceSettings ||
          location == kAssistantTeam ||
          location == kAttendanceSettings ||
          location == kCenters ||
          (location == kOnboarding && _isProtectedOnboardingFlow(flow))) {
        return _loginLocation(state.uri.toString());
      }
      return null;
    }

    if (location == kSplash || hasPublicAuthRoute) {
      return _signedInLocation(
        session,
        preferredLocation: state.uri.queryParameters['returnTo'],
      );
    }

    final requiredFlow = await _requiredOnboardingFlow(session);
    if (requiredFlow != null) {
      if (location == kOnboarding &&
          state.uri.queryParameters['flow'] == requiredFlow) {
        return null;
      }
      return _onboardingLocation(requiredFlow);
    }

    if (location == kTeacherRequestScanner && !session.isTenantOwner) {
      return _roleHomeLocation(session);
    }
    if ((location == kWorkspaceSettings ||
            location == kAssistantTeam ||
            location == kAttendanceSettings) &&
        !session.isTenantOwner) {
      return _roleHomeLocation(session);
    }
    if (location == kCenters &&
        !session.isTenantOwner &&
        !session.isTenantStaff) {
      return _roleHomeLocation(session);
    }
    if ((location == kCenterCreate || location.endsWith('/edit')) &&
        !session.canUseTeacherOnlyEndpoints) {
      return location == kCenterCreate ? kCenters : _roleHomeLocation(session);
    }
    if (location.endsWith('/edit') && state.extra is! CenterProfile) {
      return kCenters;
    }

    if (location == kOnboarding) {
      final flow = state.uri.queryParameters['flow'];
      if (session.isAdministrator && flow == 'administrator') {
        return kAdministratorHome;
      }
      if (session.userRole.isEmpty && flow == 'role') {
        return null;
      }
      return _roleHomeLocation(session);
    }
    if (!_canAccessRoleHome(location, session)) {
      return _roleHomeLocation(session);
    }

    return null;
  }

  static bool _isRoleHome(String location) =>
      location == kStudentHome ||
      location == kAssistantHome ||
      location == kTeacherDashboard ||
      location == kAdministratorHome;

  static bool _isProtectedOnboardingFlow(String? flow) =>
      flow == 'password' ||
      flow == 'profile' ||
      flow == 'workspace' ||
      flow == 'administrator' ||
      flow == 'role';

  static bool _canAccessRoleHome(String location, SessionManager session) {
    if (location == kSessions) return true;
    return switch (location) {
      kStudentHome => session.isTenantStudent,
      kAssistantHome => session.isTenantStaff,
      kTeacherDashboard => session.isTenantOwner,
      kAdministratorHome => session.isAdministrator,
      _ => true,
    };
  }

  static Future<String?> _requiredOnboardingFlow(SessionManager session) async {
    if (session.requiresPasswordSetup) return 'password';
    if (session.requiresProfileCompletion) return 'profile';
    if (session.requiresRoleDiscovery) return 'role';
    return null;
  }

  static Future<String> _signedInLocation(
    SessionManager session, {
    String? preferredLocation,
  }) async {
    final requiredFlow = await _requiredOnboardingFlow(session);
    if (requiredFlow != null) return _onboardingLocation(requiredFlow);

    final candidate = Uri.tryParse(preferredLocation ?? '');
    if (candidate != null &&
        !candidate.hasScheme &&
        !candidate.hasAuthority &&
        candidate.path.startsWith('/') &&
        !candidate.path.startsWith('//') &&
        _canAccessRoleHome(candidate.path, session)) {
      return candidate.toString();
    }

    return _roleHomeLocation(session);
  }

  static String _roleHomeLocation(SessionManager session) {
    if (session.isAdministrator) return kAdministratorHome;
    if (session.isTenantOwner) return kTeacherDashboard;
    if (session.isTenantStaff) return kAssistantHome;
    if (session.isTenantStudent) return kStudentHome;
    return _onboardingLocation('role');
  }

  static String _onboardingLocation(String flow) =>
      Uri(path: kOnboarding, queryParameters: {'flow': flow}).toString();

  static String _loginLocation(String returnTo) =>
      Uri(path: kLogin, queryParameters: {'returnTo': returnTo}).toString();

  /// دالة مساعدة لتوجيه المستخدم بعد تسجيل الدخول حسب دوره في التوكن
  static void routeUserByRole(BuildContext context) {
    final session = getIt<SessionManager>();
    context.go(_roleHomeLocation(session));
  }
}
