class CarEntity {
  final String make;
  final String model;
  final int? year;
  final String? type;
  final double? displacement;
  final int? cylinders;
  final String? transmission;
  final String? drive;

  CarEntity({
    required this.make,
    required this.model,
    this.year,
    this.type,
    this.displacement,
    this.cylinders,
    this.transmission,
    this.drive,
  });
}
