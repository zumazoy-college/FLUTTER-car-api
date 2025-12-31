import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/car_entity.dart';
import '../../domain/usecases/get_cars_by_model.dart';

part 'car_event.dart';
part 'car_state.dart';

class CarBloc extends Bloc<CarEvent, CarState> {
  final GetCarsByModel getCarsByModel;

  CarBloc({required this.getCarsByModel}) : super(CarInitial()) {
    on<GetCarsByModelEvent>(_onGetCarsByModelEvent);
  }

  Future<void> _onGetCarsByModelEvent(
    GetCarsByModelEvent event,
    Emitter<CarState> emit,
  ) async {
    emit(CarLoading());
    final result = await getCarsByModel(event.model);
    result.fold(
      (failure) => emit(CarError(message: _mapFailureToMessage(failure))),
      (cars) => emit(CarLoaded(cars: cars)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      default:
        return 'Unexpected error';
    }
  }
}
