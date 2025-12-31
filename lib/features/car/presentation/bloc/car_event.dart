part of 'car_bloc.dart';

abstract class CarEvent extends Equatable {
  const CarEvent();

  @override
  List<Object> get props => [];
}

class GetCarsByModelEvent extends CarEvent {
  final String model;

  const GetCarsByModelEvent(this.model);

  @override
  List<Object> get props => [model];
}
