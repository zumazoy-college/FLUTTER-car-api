import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'core/network/dio_interceptor.dart';
import 'core/network/network_info.dart';
import 'features/car/data/datasources/car_remote_data_source.dart';
import 'features/car/data/repositories/car_repository_impl.dart';
import 'features/car/domain/repositories/car_repository.dart';
import 'features/car/domain/usecases/get_cars_by_model.dart';
import 'features/car/presentation/bloc/car_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => CarBloc(getCarsByModel: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCarsByModel(sl()));

  // Repository
  sl.registerLazySingleton<CarRepository>(
    () => CarRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  // Data sources
  sl.registerLazySingleton<CarRemoteDataSource>(
    () => CarRemoteDataSourceImpl(dio: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // External
  sl.registerLazySingleton(() => DioInterceptor.initDio());
  sl.registerLazySingleton(() => InternetConnectionChecker());
}
