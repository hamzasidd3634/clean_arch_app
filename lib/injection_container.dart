import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/api_client.dart';

// ─── Auth Feature ───
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// ─── Home Feature ───
import 'features/home/data/datasources/home_remote_data_source.dart';
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/get_posts_usecase.dart';
import 'features/home/presentation/bloc/home_bloc.dart';

/// Global service locator instance.
final sl = GetIt.instance;

/// Initializes all dependencies using GetIt.
/// Must be called before [runApp] in main.dart.
Future<void> initDependencies() async {
  // ════════════════════════════════════════════════════
  // External Dependencies
  // ════════════════════════════════════════════════════

  // SharedPreferences (async initialization)
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Dio HTTP Client
  final apiClient = ApiClient();
  sl.registerLazySingleton<Dio>(() => apiClient.dio);

  // ════════════════════════════════════════════════════
  // Auth Feature
  // ════════════════════════════════════════════════════

  // BLoC
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: sl(),
      authRepository: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      sharedPreferences: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );

  // ════════════════════════════════════════════════════
  // Home Feature
  // ════════════════════════════════════════════════════

  // BLoC
  sl.registerFactory<HomeBloc>(
    () => HomeBloc(getPostsUseCase: sl()),
  );

  // Use Cases
  sl.registerLazySingleton<GetPostsUseCase>(
    () => GetPostsUseCase(sl()),
  );

  // Repositories
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(dio: sl()),
  );
}
