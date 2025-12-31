import 'package:flutter/material.dart';

import '../../domain/entities/car_entity.dart';

class CarCard extends StatelessWidget {
  final CarEntity car;

  const CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${car.make} ${car.model}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (car.year != null) Text('Year: ${car.year}'),
            if (car.type != null) Text('Type: ${car.type}'),
            if (car.displacement != null) Text('Engine: ${car.displacement}L'),
            if (car.cylinders != null) Text('Cylinders: ${car.cylinders}'),
            if (car.transmission != null)
              Text('Transmission: ${car.transmission}'),
            if (car.drive != null) Text('Drive: ${car.drive}'),
          ],
        ),
      ),
    );
  }
}
