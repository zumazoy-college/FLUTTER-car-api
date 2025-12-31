import 'package:dio_api/features/car/domain/entities/car_entity.dart';

class CarModel {
  final String make;
  final String model;
  final int? year;
  final String? type;
  final double? displacement;
  final int? cylinders;
  final String? transmission;
  final String? drive;

  CarModel({
    required this.make,
    required this.model,
    this.year,
    this.type,
    this.displacement,
    this.cylinders,
    this.transmission,
    this.drive,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    try {
      return CarModel(
        make: json['make']?.toString() ?? 'Unknown',
        model: json['model']?.toString() ?? 'Unknown',
        year: _parseInt(json['year']),
        type: json['class']?.toString(),
        displacement: _parseDouble(json['displacement']),
        cylinders: _parseInt(json['cylinders']),
        transmission: json['transmission']?.toString(),
        drive: json['drive']?.toString(),
      );
    } catch (e) {
      throw FormatException('Failed to parse CarModel: $e');
    }
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'make': make,
      'model': model,
      'year': year,
      'class': type,
      'displacement': displacement,
      'cylinders': cylinders,
      'transmission': transmission,
      'drive': drive,
    };
  }

  CarEntity toEntity() {
    return CarEntity(
      make: make,
      model: model,
      year: year,
      type: type,
      displacement: displacement,
      cylinders: cylinders,
      transmission: transmission,
      drive: drive,
    );
  }
}
