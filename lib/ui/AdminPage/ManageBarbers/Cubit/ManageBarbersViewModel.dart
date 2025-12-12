import 'package:braber/data/model/Barber.dart';
import 'package:braber/data/repository/BarberRepository.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/Cubit/ManageBarbersState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ManageBarbersViewModel extends Cubit<ManageBarbersState> {
  final BarberRepository _repository;

  ManageBarbersViewModel(this._repository) : super(BarbersInitial());

  // Load Barbers
  void loadBarbers() {
    emit(BarbersLoading());
    _repository.getBarbers().listen(
      (barbers) {
        emit(BarbersLoaded(barbers));
      },
      onError: (error) {
        emit(BarbersError(error.toString()));
      },
    );
  }

  // Add Barber
  Future<void> addBarber(BarberModel barber) async {
    try {
      emit(BarbersLoading());
      await _repository.addBarber(barber);
      emit(BarberOperationSuccess("Barber added successfully"));
      loadBarbers(); // Reload list
    } catch (e) {
      emit(BarbersError(e.toString()));
    }
  }

  // Update Barber
  Future<void> updateBarber(BarberModel barber) async {
    try {
      emit(BarbersLoading());
      await _repository.updateBarber(barber);
      emit(BarberOperationSuccess("Barber updated successfully"));
      loadBarbers();
    } catch (e) {
      emit(BarbersError(e.toString()));
    }
  }

  // Delete Barber
  Future<void> deleteBarber(String id) async {
    try {
      emit(BarbersLoading());
      await _repository.deleteBarber(id);
      emit(BarberOperationSuccess("Barber deleted successfully"));
      loadBarbers();
    } catch (e) {
      emit(BarbersError(e.toString()));
    }
  }
}
