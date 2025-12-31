import 'package:dartz/dartz.dart';
import 'package:dio_api/core/errors/exceptions.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/car_entity.dart';
import '../../domain/repositories/car_repository.dart';
import '../datasources/car_remote_data_source.dart';

class CarRepositoryImpl implements CarRepository {
  final CarRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CarRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<CarEntity>>> getCarsByModel(String model) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCars = await remoteDataSource.getCarsByModel(model);
        // Преобразуем List<CarModel> в List<CarEntity>
        final carsEntities =
            remoteCars.map((model) => model.toEntity()).toList();
        return Right(carsEntities);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      return Left(ServerFailure('No Internet connection'));
    }
  }
}
