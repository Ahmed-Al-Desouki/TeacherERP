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
  getIt.registerLazySingleton<DeviceIdentity>(DeviceIdentity.new);
  getIt.registerLazySingleton<GoogleIdentityDataSource>(
    GoogleIdentityDataSource.new,
  );

  // Register both lazy dependencies before either one is resolved.
  getIt.registerLazySingleton<SessionManager>(
    () => SessionManager(
      refreshSession: () => getIt<ApiService>().refreshSession(),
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
    () => TeacherRequestRepositoryImpl(
      getIt<TeacherRequestRemoteDataSource>(),
    ),
  );
  getIt.registerFactory<TeacherRequestCubit>(
    () => TeacherRequestCubit(getIt<TeacherRequestRepository>()),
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
