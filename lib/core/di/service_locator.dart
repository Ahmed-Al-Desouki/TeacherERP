import 'package:get_it/get_it.dart';
import 'package:smart_teacher_erp/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:smart_teacher_erp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:smart_teacher_erp/features/auth/domain/repositories/auth_repository.dart';
import 'package:smart_teacher_erp/features/auth/presentation/controllers/auth_cubit/auth_cubit.dart';
import '../networking/api_service.dart';
import '../storage/secure_storage_helper.dart';
import '../utils/app_locale_controller.dart';
import '../utils/session_manager.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerLazySingleton<AppLocaleController>(AppLocaleController.new);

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
      getIt<SessionManager>(),
    ),
  );

  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));
}
