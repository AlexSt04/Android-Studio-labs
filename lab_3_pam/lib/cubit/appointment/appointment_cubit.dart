import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/app_repository.dart';
import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit(this._repository) : super(const AppointmentState());

  final AppRepository _repository;

  Future<void> load() async {
    emit(const AppointmentState());
    try {
      final details = await _repository.getAppointmentDetails();
      if (isClosed) return;
      emit(AppointmentState(
        status: AppointmentStatus.success,
        details: details,
        selectedHourId: details.initialHourId,
        selectedDateId: details.initialDateId,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(AppointmentState(
        status: AppointmentStatus.error,
        error: 'Could not load appointment.\n$e',
      ));
    }
  }

  void selectHour(String id) => emit(state.copyWith(selectedHourId: id));

  void selectDate(String id) => emit(state.copyWith(selectedDateId: id));

  Future<void> book() async {
    if (state.isBooking) return;
    emit(state.copyWith(isBooking: true, bookingDone: false));
    try {
      await _repository.bookAppointment(
        hourId: state.selectedHourId ?? '',
        dateId: state.selectedDateId ?? '',
      );
    } catch (_) {}
    if (isClosed) return;
    emit(state.copyWith(isBooking: false, bookingDone: true));
  }
}
