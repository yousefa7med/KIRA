import 'package:get_it/get_it.dart';
import 'package:kira/core/cache_services/object_box/object_box_service.dart';
import 'package:kira/core/cache_services/secure_storage/secure_storage_key.dart';
import 'package:kira/core/network/dio_client.dart';
import 'package:kira/core/network/token_service.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/data/data_source/auth_local_data_source.dart';
import 'package:kira/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:kira/features/auth/repository/auth_repository.dart';
import 'package:kira/features/data_lab/controller/data_lab_cubit.dart';
import 'package:kira/features/data_lab/data/data_source/data_lab_data_source.dart';
import 'package:kira/features/data_lab/repository/data_lab_repository.dart';
import 'package:kira/features/home/controller/cubit/home_cubit.dart';
import 'package:kira/features/home/data/data_source/home_local_data_source.dart';
import 'package:kira/features/home/data/data_source/home_remote_data_source.dart';
import 'package:kira/features/home/repository/home_repository.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<TokenService>(
    () => getIt<DioClient>().tokenService,
  );
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<ObjectBoxService>(() => ObjectBoxService());
  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(),
  );
  // <================== DATA SOURCES =========================>
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImp(dio: getIt<DioClient>().dio),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImp(secureStorage: getIt<SecureStorageService>()),
  );
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(dio: getIt<DioClient>().dio),
  );
  getIt.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDataSource(objectBox: getIt()),
  );
  getIt.registerLazySingleton<DataLabDataSource>(
    () => DataLabDataSource(dio: getIt<DioClient>().dio),
  );

  // <================== REPOSITORIES =========================>

  getIt.registerLazySingleton<AuthRepository>(
    () =>
        AuthRepositoryImp(remoteDataSource: getIt(), localDataSource: getIt()),
  );
  getIt.registerLazySingleton<HomeRepository>(
    () =>
        HomeRepositoryImp(remoteDataSource: getIt(), localDataSource: getIt()),
  );
  getIt.registerLazySingleton<DataLabRepository>(
    () => DataLabRepository(dataSource: getIt()),
  );

  // <================== CONTROLLERS =========================>

  getIt.registerFactory<AuthCubit>(() => AuthCubit(authRepository: getIt()));
  getIt.registerFactory<HomeCubit>(() => HomeCubit(homeRepo: getIt()));
  getIt.registerFactory<DataLabCubit>(() => DataLabCubit(repository: getIt()));
}
