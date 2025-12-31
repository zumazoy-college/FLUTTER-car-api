import 'package:dio/dio.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/car_model.dart';

abstract class CarRemoteDataSource {
  Future<List<CarModel>> getCarsByModel(String model);
}

class CarRemoteDataSourceImpl implements CarRemoteDataSource {
  final Dio dio;

  CarRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CarModel>> getCarsByModel(String model) async {
    try {
      final response = await dio.get(
        ApiConstants.carsEndpoint,
        queryParameters: {'model': model},
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((carJson) {
                try {
                  return CarModel.fromJson(carJson as Map<String, dynamic>);
                } catch (e) {
                  throw ServerException('Invalid car data format: $e');
                }
              })
              .where((car) => car.make.isNotEmpty && car.model.isNotEmpty)
              .toList();
        }
        throw ServerException('Invalid response format');
      } else {
        throw ServerException('Failed to load cars: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    } on FormatException catch (e) {
      throw ServerException('Data parsing error: ${e.message}');
    }
  }
}
