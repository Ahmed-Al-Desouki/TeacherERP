import 'package:get_it/get_it.dart';
import 'package:smart_teacher_erp/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:smart_teacher_erp/features/auth/data/datasources/google_identity_data_source.dart';
import 'package:smart_teacher_erp/features/auth/data/datasources/teacher_request_remote_data_source.dart';
import 'package:smart_teacher_erp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:smart_teacher_erp/features/auth/data/repositories/teacher_request_repository_impl.dart';
import 'package:smart_teacher_erp/features/auth/domain/repositories/auth_repository.dart';
import 'package:smart_teacher_erp/features/auth/domain/repositories/teacher_request_repository.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/device_sessions_cubit/device_sessions_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/password_lifecycle_cubit/password_lifecycle_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/password_lifecycle_cubit/password_lifecycle_state.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/profile_cubit/profile_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/role_discovery_cubit/role_discovery_cubit.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/teacher_request_cubit/teacher_request_cubit.dart';
import 'package:smart_teacher_erp/features/workspace/data/workspace_remote_data_source.dart';
import 'package:smart_teacher_erp/features/workspace/data/workspace_repository_impl.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_repository.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_cubit.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_management_cubit.dart';
import 'package:smart_teacher_erp/features/centers/data/centers_remote_data_source.dart';
import 'package:smart_teacher_erp/features/centers/data/centers_repository_impl.dart';
import 'package:smart_teacher_erp/features/centers/domain/centers_repository.dart';
import 'package:smart_teacher_erp/features/centers/presentation/centers_cubit.dart';
import 'package:smart_teacher_erp/features/administration/data/administration_remote_data_source.dart';
import 'package:smart_teacher_erp/features/administration/data/administration_repository_impl.dart';
import 'package:smart_teacher_erp/features/administration/domain/administration_repository.dart';
import 'package:smart_teacher_erp/features/administration/presentation/administration_cubit.dart';
import 'package:smart_teacher_erp/features/groups_students/data/groups_students_remote_data_source.dart';
import 'package:smart_teacher_erp/features/groups_students/data/groups_students_repository_impl.dart';
import 'package:smart_teacher_erp/features/groups_students/domain/groups_students_repository.dart';
import 'package:smart_teacher_erp/features/groups_students/presentation/groups_students_cubit.dart';
import 'package:smart_teacher_erp/features/enrollment/data/enrollment_remote_data_source.dart';
import 'package:smart_teacher_erp/features/enrollment/data/enrollment_repository_impl.dart';
import 'package:smart_teacher_erp/features/enrollment/domain/enrollment_repository.dart';
import 'package:smart_teacher_erp/features/enrollment/presentation/enrollment_cubit.dart';
import 'package:smart_teacher_erp/features/schedule/presentation/schedule_cubit.dart';
import 'package:smart_teacher_erp/features/schedule/data/schedule_remote_data_source.dart';
import 'package:smart_teacher_erp/features/schedule/data/schedule_repository_impl.dart';
import 'package:smart_teacher_erp/features/schedule/domain/schedule_repository.dart';
import 'package:smart_teacher_erp/features/session_content/data/session_content_remote_data_source.dart';
import 'package:smart_teacher_erp/features/session_content/data/session_content_repository_impl.dart';
import 'package:smart_teacher_erp/features/session_content/domain/session_content_repository.dart';
import 'package:smart_teacher_erp/features/session_content/presentation/session_content_cubit.dart';
import 'package:smart_teacher_erp/features/group_admins/data/group_admin_remote_data_source.dart';
import 'package:smart_teacher_erp/features/group_admins/data/group_admin_repository_impl.dart';
import 'package:smart_teacher_erp/features/group_admins/domain/group_admin_repository.dart';
import 'package:smart_teacher_erp/features/group_admins/presentation/group_admin_cubit.dart';
import 'package:smart_teacher_erp/features/student_dashboard/data/student_dashboard_remote_data_source.dart';
import 'package:smart_teacher_erp/features/student_dashboard/data/student_dashboard_repository_impl.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_repository.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_dashboard_cubit.dart';
import 'package:smart_teacher_erp/features/compensation_review/data/compensation_remote_data_source.dart';
import 'package:smart_teacher_erp/features/compensation_review/data/compensation_repository_impl.dart';
import 'package:smart_teacher_erp/features/compensation_review/domain/compensation_repository.dart';
import 'package:smart_teacher_erp/features/compensation_review/presentation/compensation_cubit.dart';
import 'package:smart_teacher_erp/features/notifications/data/notifications_remote_data_source.dart';
import 'package:smart_teacher_erp/features/notifications/data/notifications_repository_impl.dart';
import 'package:smart_teacher_erp/features/notifications/domain/notifications_repository.dart';
import 'package:smart_teacher_erp/features/notifications/presentation/notifications_cubit.dart';
import 'package:smart_teacher_erp/features/audit/data/audit_remote_data_source.dart';
import 'package:smart_teacher_erp/features/audit/data/audit_repository_impl.dart';
import 'package:smart_teacher_erp/features/audit/domain/audit_repository.dart';
import 'package:smart_teacher_erp/features/audit/presentation/audit_cubit.dart';
import 'package:smart_teacher_erp/features/account_settings/presentation/account_connectivity_cubit.dart';
import 'package:smart_teacher_erp/features/student_payments/data/student_payment_remote_data_source.dart';
import 'package:smart_teacher_erp/features/student_payments/data/student_payment_repository_impl.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_repository.dart';
import 'package:smart_teacher_erp/features/student_payments/presentation/student_payment_cubit.dart';
import 'package:smart_teacher_erp/features/finance/data/finance_remote_data_source.dart';
import 'package:smart_teacher_erp/features/finance/data/finance_repository_impl.dart';
import 'package:smart_teacher_erp/features/finance/domain/finance_repository.dart';
import 'package:smart_teacher_erp/features/finance/presentation/receipt_approvals_cubit.dart';
import 'package:smart_teacher_erp/features/finance/presentation/instapay_settings_cubit.dart';
import 'package:smart_teacher_erp/features/finance/presentation/administration_finance_cubit.dart';
import 'package:smart_teacher_erp/features/finance/presentation/teacher_finance_cubit.dart';
import 'package:smart_teacher_erp/core/notifications/firebase_push_registration_service.dart';
import '../networking/api_service.dart';
import '../storage/read_only_offline_cache.dart';
import '../storage/device_identity.dart';
import '../storage/secure_storage_helper.dart';
import '../utils/app_locale_controller.dart';
import '../utils/session_manager.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerLazySingleton<AppLocaleController>(AppLocaleController.new);
  getIt.registerLazySingleton<ReadOnlyOfflineCache>(ReadOnlyOfflineCache.new);
  getIt.registerLazySingleton<FirebasePushRegistrationService>(
    () => FirebasePushRegistrationService(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<DeviceIdentity>(DeviceIdentity.new);
  getIt.registerLazySingleton<GoogleIdentityDataSource>(
    GoogleIdentityDataSource.new,
  );

  // Register both lazy dependencies before either one is resolved.
  getIt.registerLazySingleton<SessionManager>(
    () => SessionManager(
      refreshSession: () => getIt<ApiService>().refreshSession(),
      onAuthenticated: () =>
          getIt<FirebasePushRegistrationService>().registerCurrentDevice(),
      onSigningOut: () =>
          getIt<FirebasePushRegistrationService>().unregisterCurrentDevice(),
    ),
  );

  getIt.registerLazySingleton<ApiService>(
    () => ApiService(
      tenantIdProvider: SecureStorageHelper.getActiveTeacherId,
      onSessionExpired: () => getIt<SessionManager>().clearSession(),
    ),
  );

  // Auth Data Source
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(getIt<ApiService>()),
  );

  // Auth Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
      getIt<GoogleIdentityDataSource>(),
      getIt<DeviceIdentity>(),
      getIt<SessionManager>(),
    ),
  );

  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));
  getIt.registerLazySingleton<TeacherRequestRemoteDataSource>(
    () => TeacherRequestRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<TeacherRequestRepository>(
    () => TeacherRequestRepositoryImpl(getIt<TeacherRequestRemoteDataSource>()),
  );
  getIt.registerFactory<TeacherRequestCubit>(
    () => TeacherRequestCubit(getIt<TeacherRequestRepository>()),
  );
  getIt.registerLazySingleton<WorkspaceRemoteDataSource>(
    () => WorkspaceRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<WorkspaceRepository>(
    () => WorkspaceRepositoryImpl(getIt<WorkspaceRemoteDataSource>()),
  );
  getIt.registerLazySingleton<CentersRemoteDataSource>(
    () => CentersRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CentersRepository>(
    () => CentersRepositoryImpl(getIt<CentersRemoteDataSource>()),
  );
  getIt.registerFactory<CentersCubit>(
    () => CentersCubit(getIt<CentersRepository>()),
  );
  getIt.registerLazySingleton<AdministrationRemoteDataSource>(
    () => AdministrationRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<AdministrationRepository>(
    () => AdministrationRepositoryImpl(getIt<AdministrationRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GroupsStudentsRemoteDataSource>(
    () => GroupsStudentsRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<GroupsStudentsRepository>(
    () => GroupsStudentsRepositoryImpl(getIt<GroupsStudentsRemoteDataSource>()),
  );
  getIt.registerFactory<GroupsStudentsCubit>(
    () => GroupsStudentsCubit(getIt<GroupsStudentsRepository>()),
  );
  getIt.registerLazySingleton<EnrollmentRemoteDataSource>(
    () => EnrollmentRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<EnrollmentRepository>(
    () => EnrollmentRepositoryImpl(getIt<EnrollmentRemoteDataSource>()),
  );
  getIt.registerFactory<EnrollmentCubit>(
    () => EnrollmentCubit(
      getIt<EnrollmentRepository>(),
      getIt<GroupsStudentsRepository>(),
    ),
  );
  getIt.registerLazySingleton<ScheduleRemoteDataSource>(
    () => ScheduleRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ScheduleRepository>(
    () => ScheduleRepositoryImpl(getIt<ScheduleRemoteDataSource>()),
  );
  getIt.registerFactory<ScheduleCubit>(
    () => ScheduleCubit(
      getIt<ScheduleRepository>(),
      getIt<GroupsStudentsRepository>(),
    ),
  );
  getIt.registerLazySingleton<SessionContentRemoteDataSource>(
    () => SessionContentRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SessionContentRepository>(
    () => SessionContentRepositoryImpl(getIt<SessionContentRemoteDataSource>()),
  );
  getIt.registerFactory<SessionContentCubit>(
    () => SessionContentCubit(getIt<SessionContentRepository>()),
  );
  getIt.registerLazySingleton<GroupAdminRemoteDataSource>(
    () => GroupAdminRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<GroupAdminRepository>(
    () => GroupAdminRepositoryImpl(getIt<GroupAdminRemoteDataSource>()),
  );
  getIt.registerLazySingleton<StudentDashboardRemoteDataSource>(
    () => StudentDashboardRemoteDataSource(
      getIt<ApiService>(),
      getIt<ReadOnlyOfflineCache>(),
    ),
  );
  getIt.registerLazySingleton<StudentDashboardRepository>(
    () => StudentDashboardRepositoryImpl(
      getIt<StudentDashboardRemoteDataSource>(),
    ),
  );
  getIt.registerFactory<StudentDashboardCubit>(
    () => StudentDashboardCubit(getIt<StudentDashboardRepository>()),
  );
  getIt.registerLazySingleton<CompensationRemoteDataSource>(
    () => CompensationRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CompensationRepository>(
    () => CompensationRepositoryImpl(getIt<CompensationRemoteDataSource>()),
  );
  getIt.registerFactory<CompensationCubit>(
    () => CompensationCubit(getIt<CompensationRepository>()),
  );
  getIt.registerLazySingleton<StudentPaymentRemoteDataSource>(
    () => StudentPaymentRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<StudentPaymentRepository>(
    () => StudentPaymentRepositoryImpl(getIt<StudentPaymentRemoteDataSource>()),
  );
  getIt.registerFactory<StudentPaymentCubit>(
    () => StudentPaymentCubit(getIt<StudentPaymentRepository>()),
  );
  getIt.registerLazySingleton<FinanceRemoteDataSource>(
    () => FinanceRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<NotificationsRemoteDataSource>(
    () => NotificationsRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(getIt<NotificationsRemoteDataSource>()),
  );
  getIt.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(getIt<NotificationsRepository>()),
  );
  getIt.registerLazySingleton<AuditRemoteDataSource>(
    () => AuditRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<AuditRepository>(
    () => AuditRepositoryImpl(getIt<AuditRemoteDataSource>()),
  );
  getIt.registerFactory<AuditCubit>(() => AuditCubit(getIt<AuditRepository>()));
  getIt.registerFactory<AccountConnectivityCubit>(
    () => AccountConnectivityCubit(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<FinanceRepository>(
    () => FinanceRepositoryImpl(getIt<FinanceRemoteDataSource>()),
  );
  getIt.registerFactory<ReceiptApprovalsCubit>(
    () => ReceiptApprovalsCubit(getIt<FinanceRepository>()),
  );
  getIt.registerFactory<InstaPaySettingsCubit>(
    () => InstaPaySettingsCubit(getIt<FinanceRepository>()),
  );
  getIt.registerFactory<TeacherFinanceCubit>(
    () => TeacherFinanceCubit(getIt<FinanceRepository>()),
  );
  getIt.registerFactory<AdministrationFinanceCubit>(
    () => AdministrationFinanceCubit(getIt<FinanceRepository>()),
  );
  getIt.registerFactory<GroupAdminCubit>(
    () => GroupAdminCubit(getIt<GroupAdminRepository>()),
  );
  getIt.registerFactory<AdministrationCubit>(
    () => AdministrationCubit(getIt<AdministrationRepository>()),
  );
  getIt.registerFactory<WorkspaceCubit>(
    () => WorkspaceCubit(
      getIt<WorkspaceRepository>(),
      getIt<SessionManager>(),
      getIt<ReadOnlyOfflineCache>(),
    ),
  );
  getIt.registerFactory<WorkspaceManagementCubit>(
    () => WorkspaceManagementCubit(getIt<WorkspaceRepository>()),
  );
  getIt.registerFactory<DeviceSessionsCubit>(
    () => DeviceSessionsCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<AuthRepository>()),
  );
  getIt.registerFactory<RoleDiscoveryCubit>(
    () => RoleDiscoveryCubit(getIt<AuthRepository>(), getIt<SessionManager>()),
  );
  getIt.registerFactoryParam<PasswordLifecycleCubit, PasswordUpdateMode?, void>(
    (mode, _) =>
        PasswordLifecycleCubit(getIt<AuthRepository>(), updateMode: mode),
  );
}
