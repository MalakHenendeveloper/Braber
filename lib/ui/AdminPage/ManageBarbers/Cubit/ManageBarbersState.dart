import 'package:braber/data/model/Barber.dart';

abstract class ManageBarbersState {}

class BarbersInitial extends ManageBarbersState {}

class BarbersLoading extends ManageBarbersState {}

class BarbersLoaded extends ManageBarbersState {
  final List<BarberModel> barbers;
  BarbersLoaded(this.barbers);
}

class BarbersError extends ManageBarbersState {
  final String message;
  BarbersError(this.message);
}

class BarberOperationSuccess extends ManageBarbersState {
  final String message;
  BarberOperationSuccess(this.message);
}
