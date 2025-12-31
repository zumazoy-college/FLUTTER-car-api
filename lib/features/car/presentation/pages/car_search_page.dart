import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/car_bloc.dart';
import '../widgets/car_card.dart';

class CarSearchPage extends StatelessWidget {
  const CarSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController modelController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Car Search')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: modelController,
              decoration: const InputDecoration(
                labelText: 'Enter car model',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (modelController.text.isNotEmpty) {
                  context.read<CarBloc>().add(
                    GetCarsByModelEvent(modelController.text),
                  );
                }
              },
              child: const Text('Search'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<CarBloc, CarState>(
                builder: (context, state) {
                  if (state is CarInitial) {
                    return const Center(
                      child: Text('Enter a car model to search'),
                    );
                  } else if (state is CarLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is CarError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Error: ${state.message}',
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              if (modelController.text.isNotEmpty) {
                                context.read<CarBloc>().add(
                                  GetCarsByModelEvent(modelController.text),
                                );
                              }
                            },
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    );
                  } else if (state is CarLoaded) {
                    if (state.cars.isEmpty) {
                      return const Center(child: Text('No cars found'));
                    }
                    return ListView.builder(
                      itemCount: state.cars.length,
                      itemBuilder: (context, index) {
                        final car = state.cars[index];
                        return CarCard(car: car);
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
