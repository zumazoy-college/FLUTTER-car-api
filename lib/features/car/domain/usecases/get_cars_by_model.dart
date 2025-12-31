import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/car_entity.dart';
import '../repositories/car_repository.dart';

class GetCarsByModel {
  final CarRepository repository;

  GetCarsByModel(this.repository);

  Future<Either<Failure, List<CarEntity>>> call(String model) async {
    return await repository.getCarsByModel(model);
  }
}
