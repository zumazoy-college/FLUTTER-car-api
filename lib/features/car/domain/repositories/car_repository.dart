import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/car_entity.dart';

abstract class CarRepository {
  Future<Either<Failure, List<CarEntity>>> getCarsByModel(String model);
}
