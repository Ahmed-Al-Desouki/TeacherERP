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
import '../../features/centers/presentation/directory_search_screen.dart';
import '../../features/centers/presentation/teacher_directory_profile_screen.dart';
import '../../features/groups_students/presentation/group_detail_screen.dart';
import '../../features/groups_students/presentation/group_editor_screen.dart';
import '../../features/groups_students/presentation/group_join_codes_screen.dart';
import '../../features/groups_students/presentation/groups_students_cubit.dart';
import '../../features/groups_students/domain/groups_students_models.dart';
import '../../features/groups_students/presentation/student_detail_screen.dart';
import '../../features/enrollment/presentation/enrollment_cubit.dart';
import '../../features/enrollment/presentation/enrollment_requests_screen.dart';
import '../../features/enrollment/presentation/my_enrollments_screen.dart';
import '../../features/enrollment/domain/enrollment_models.dart';
import '../../features/group_admins/presentation/group_admin_cubit.dart';
import '../../features/group_admins/domain/group_admin_models.dart';
import '../../features/group_admins/presentation/group_admin_attendance_screen.dart';
import '../../features/group_admins/presentation/group_admin_management_screen.dart';
import '../../features/group_admins/presentation/group_admin_requests_screen.dart';
import '../../features/group_admins/presentation/session_attendance_screen.dart';
import '../../features/schedule/domain/schedule_models.dart';
import '../../features/session_content/presentation/session_content_cubit.dart';
import '../../features/session_content/presentation/session_content_screen.dart';
import '../../features/compensation_review/presentation/compensation_review_screen.dart';
import '../../features/student_payments/presentation/student_payment_screen.dart';
import '../../features/finance/presentation/receipt_approvals_screen.dart';
import '../../features/finance/presentation/instapay_settings_screen.dart';
import '../../features/finance/presentation/teacher_finance_screen.dart';
import '../../features/finance/presentation/administration_finance_screen.dart';
import '../../features/finance/presentation/administration_finance_cubit.dart';
import '../../features/notifications/presentation/notifications_cubit.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/audit/presentation/audit_cubit.dart';
import '../../features/audit/presentation/audit_log_screen.dart';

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
  static const kDirectory = '/directory';
  static const kTeacherDirectoryProfile = '/directory/teachers/:id';
  static const kGroupDetail = '/workspace/groups/:id';
  static const kGroupCreate = '/workspace/groups/new';
  static const kGroupEdit = '/workspace/groups/:id/edit';
  static const kGroupSchedule = '/workspace/groups/:id/schedule';
  static const kGroupJoinCodes = '/workspace/groups/:id/join-codes';
  static const kGroupAdmins = '/workspace/groups/:id/admins';
  static const kGroupAdminRequests = '/workspace/group-admin-requests';
  static const kGroupAdminAttendance = '/student/group-attendance';
  static const kSessionAttendance = '/attendance/sessions/:id';
  static const kSessionContent = '/schedule/sessions/:id/materials';
  static const kStudentDetail = '/workspace/students/:id';
  static const kEnrollmentRequests = '/workspace/enrollment-requests';
  static const kMyEnrollments = '/student/enrollments';
  static const kCompensationReview = '/workspace/compensation-reviews';
  static const kStudentPayments = '/student/payments/:sessionId';
  static const kReceiptApprovals = '/workspace/finance/instapay-receipts';
  static const kInstaPaySettings = '/workspace/finance/instapay-settings';
  static const kTeacherFinance = '/workspace/finance/reports';
  static const kAdministrationFinance = '/administrator/finance';
  static const kNotifications = '/notifications';
  static const kAuditLog = '/workspace/audit-log';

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
          child: AttendanceSettingsScreen(
            onManageCenters: () {
              context.push(kCenters);
            },
          ),
        ),
      ),
      GoRoute(
        path: kCompensationReview,
        builder: (context, state) => const CompensationReviewScreen(),
      ),
      GoRoute(
        path: kStudentPayments,
        builder: (context, state) =>
            StudentPaymentScreen(sessionId: state.pathParameters['sessionId']!),
      ),
      GoRoute(
        path: kReceiptApprovals,
        builder: (context, state) => const ReceiptApprovalsScreen(),
      ),
      GoRoute(
        path: kInstaPaySettings,
        builder: (context, state) => const InstaPaySettingsScreen(),
      ),
      GoRoute(
        path: kTeacherFinance,
        builder: (context, state) => const TeacherFinanceScreen(),
      ),
      GoRoute(
        path: kAdministrationFinance,
        builder: (context, state) => AdministrationFinanceScreen(
          initialTab: state.uri.queryParameters['tab'] == 'paymob'
              ? AdministrationFinanceTab.paymobReviews
              : null,
        ),
      ),
      GoRoute(
        path: kNotifications,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<NotificationsCubit>(),
          child: const NotificationsScreen(),
        ),
      ),
      GoRoute(
        path: kAuditLog,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuditCubit>(),
          child: const AuditLogScreen(),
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
        path: kDirectory,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<CentersCubit>(),
          child: const DirectorySearchScreen(),
        ),
      ),
      GoRoute(
        path: kTeacherDirectoryProfile,
        builder: (context, state) {
          final teacherId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => getIt<CentersCubit>()..loadTeacherProfile(teacherId),
            child: TeacherDirectoryProfileScreen(teacherId: teacherId),
          );
        },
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
        path: kGroupCreate,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<GroupsStudentsCubit>(),
          child: const GroupEditorScreen(),
        ),
      ),
      GoRoute(
        path: kGroupDetail,
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => getIt<GroupsStudentsCubit>()
              ..loadGroup(groupId)
              ..loadStudents(groupId: groupId),
            child: GroupDetailScreen(groupId: groupId),
          );
        },
      ),
      GoRoute(
        path: kGroupEdit,
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => getIt<GroupsStudentsCubit>()..loadGroup(groupId),
            child: GroupEditorScreen(groupId: groupId),
          );
        },
      ),
      GoRoute(
        path: kGroupSchedule,
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => getIt<GroupsStudentsCubit>()..loadGroup(groupId),
            child: GroupEditorScreen(groupId: groupId, scheduleOnly: true),
          );
        },
      ),
      GoRoute(
        path: kGroupJoinCodes,
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => getIt<GroupsStudentsCubit>()..loadJoinCodes(groupId),
            child: GroupJoinCodesScreen(groupId: groupId),
          );
        },
      ),
      GoRoute(
        path: kGroupAdmins,
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<GroupAdminCubit>()..loadGroupAdmins(groupId),
              ),
              BlocProvider(
                create: (_) =>
                    getIt<GroupsStudentsCubit>()
                      ..loadStudents(groupId: groupId),
              ),
            ],
            child: GroupAdminManagementScreen(
              groupId: groupId,
              groupName: state.extra is String ? state.extra! as String : null,
            ),
          );
        },
      ),
      GoRoute(
        path: kGroupAdminRequests,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<GroupAdminCubit>()
                ..loadRequests(status: GroupAdminRequestStatus.pending),
          child: const GroupAdminRequestsScreen(),
        ),
      ),
      GoRoute(
        path: kGroupAdminAttendance,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<GroupAdminCubit>()..loadMyContext(),
          child: const GroupAdminAttendanceScreen(),
        ),
      ),
      GoRoute(
        path: kSessionAttendance,
        builder: (context, state) {
          final sessionId = state.pathParameters['id']!;
          final session = state.extra is ScheduleSession
              ? state.extra! as ScheduleSession
              : null;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<GroupAdminCubit>()..loadSessionAttendance(sessionId),
              ),
              if (session?.groupId != null)
                BlocProvider(
                  create: (_) => getIt<GroupsStudentsCubit>()
                    ..loadStudents(
                      groupId: session!.groupId,
                      status: StudentMembershipStatus.active,
                    ),
                ),
            ],
            child: SessionAttendanceScreen(
              sessionId: sessionId,
              groupName: session?.groupName,
              groupId: session?.groupId,
              sessionEndTime: session?.endTime,
              isCancelled: session?.isCancelled ?? false,
            ),
          );
        },
      ),
      GoRoute(
        path: kSessionContent,
        builder: (context, state) {
          final sessionId = state.pathParameters['id']!;
          final session = state.extra is ScheduleSession
              ? state.extra! as ScheduleSession
              : null;
          return BlocProvider(
            create: (_) =>
                getIt<SessionContentCubit>()
                  ..loadAttachments(sessionId: sessionId),
            child: SessionContentScreen(sessionId: sessionId, session: session),
          );
        },
      ),
      GoRoute(
        path: kStudentDetail,
        builder: (context, state) {
          final studentId = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) =>
                getIt<GroupsStudentsCubit>()..loadStudentDetails(studentId),
            child: BlocProvider(
              create: (_) => getIt<EnrollmentCubit>(),
              child: StudentDetailScreen(studentId: studentId),
            ),
          );
        },
      ),
      GoRoute(
        path: kEnrollmentRequests,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              getIt<EnrollmentCubit>()
                ..loadStaffRequests(status: EnrollmentRequestStatus.pending),
          child: const EnrollmentRequestsScreen(),
        ),
      ),
      GoRoute(
        path: kMyEnrollments,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<EnrollmentCubit>()..loadMine(),
          child: const MyEnrollmentsScreen(),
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
      if (_requiresAuthentication(location) ||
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

    if (_ownerOnlyRoutes.contains(location) && !session.isTenantOwner) {
      return _roleHomeLocation(session);
    }
    if (location == kAdministrationFinance && !session.isAdministrator) {
      return _roleHomeLocation(session);
    }
    if (location == kEnrollmentRequests &&
        !session.isTenantOwner &&
        !session.isTenantStaff) {
      return _roleHomeLocation(session);
    }
    if (location == kCompensationReview &&
        !session.canAccessTenantStaffOperations) {
      return _roleHomeLocation(session);
    }
    if (location.startsWith('/student/payments/') && !session.isTenantStudent) {
      return _roleHomeLocation(session);
    }
    if (location == kMyEnrollments && !session.isTenantStudent) {
      return _roleHomeLocation(session);
    }
    if (location == kGroupAdminAttendance && !session.isTenantStudent) {
      return _roleHomeLocation(session);
    }
    if (location.startsWith('/attendance/sessions/') &&
        !session.canAccessTenantStaffOperations) {
      return _roleHomeLocation(session);
    }
    if (location.startsWith('/schedule/sessions/') &&
        !session.canAccessTenantStaffOperations) {
      return _roleHomeLocation(session);
    }
    if (location == kGroupAdminRequests && !session.isTenantOwner) {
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
    final isGroupsOrStudentsRoute =
        location.startsWith('/workspace/groups') ||
        location.startsWith('/workspace/students/');
    if (isGroupsOrStudentsRoute &&
        !session.isTenantOwner &&
        !session.isTenantStaff) {
      return _roleHomeLocation(session);
    }
    if (location.startsWith('/workspace/groups/') && !session.isTenantOwner) {
      if (location.endsWith('/edit') ||
          location.endsWith('/schedule') ||
          location.endsWith('/join-codes')) {
        final groupId = location.split('/')[3];
        return '/workspace/groups/$groupId';
      }
    }
    if (location == kGroupCreate && !session.isTenantOwner) {
      return _roleHomeLocation(session);
    }
    if (location == kCenterCreate && !session.canUseTeacherOnlyEndpoints) {
      return kCenters;
    }
    if (location.startsWith('/workspace/centers/') &&
        location.endsWith('/edit')) {
      final center = state.extra;
      if (!session.isTenantOwner ||
          center is! CenterProfile ||
          !center.isOwner) {
        return kCenters;
      }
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

  static const _ownerOnlyRoutes = <String>{
    kTeacherRequestScanner,
    kTeacherProfile,
    kWorkspaceSettings,
    kAssistantTeam,
    kAttendanceSettings,
    kGroupAdminRequests,
    kAuditLog,
    kReceiptApprovals,
    kInstaPaySettings,
    kTeacherFinance,
  };

  static bool _requiresAuthentication(String location) =>
      _isRoleHome(location) ||
      const <String>{
        kSessions,
        kTeacherRequestScanner,
        kPasswordSettings,
        kWorkspaceSettings,
        kTeacherProfile,
        kAssistantTeam,
        kAttendanceSettings,
        kCenters,
        kDirectory,
        kGroupAdminRequests,
        kGroupAdminAttendance,
        kEnrollmentRequests,
        kMyEnrollments,
        kCompensationReview,
        kReceiptApprovals,
        kInstaPaySettings,
        kTeacherFinance,
        kAdministrationFinance,
        kNotifications,
        kAuditLog,
      }.contains(location) ||
      location.startsWith('/student/payments/') ||
      location.startsWith('/directory/') ||
      location.startsWith('/attendance/sessions/') ||
      location.startsWith('/schedule/sessions/') ||
      location.startsWith('/workspace/groups/') ||
      location.startsWith('/workspace/students/') ||
      location.startsWith('/workspace/centers/');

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
