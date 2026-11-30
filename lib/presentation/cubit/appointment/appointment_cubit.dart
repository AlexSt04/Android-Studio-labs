import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/usecases/book_appointment.dart';
import '../../../domain/usecases/get_appointment_details.dart';
import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit({
    required this._getDetails,
    required this._bookAppointment,
  }) : super(const AppointmentState());

  final GetAppointmentDetails _getDetails;
  final BookAppointment _bookAppointment;

  Future<void> load() async {
    emit(const AppointmentState());
    try {
      final details = await _getDetails();
      if (isClosed) return;
      emit(AppointmentState(
        status: AppointmentStatus.success,
        details: details,
        selectedHourId: details.initialHourId,
        selectedDateId: details.initialDateId,
      ));
    } on Failure catch (f) {
      if (isClosed) return;
      emit(AppointmentState(status: AppointmentStatus.error, error: f.message));
    }
  }

  void selectHour(String id) => emit(state.copyWith(selectedHourId: id));

  void selectDate(String id) => emit(state.copyWith(selectedDateId: id));

  /// POST catre server cu ora si data alese.
  Future<void> book() async {
    if (state.isBooking) return;
    emit(state.copyWith(isBooking: true, clearBookingMessage: true));
    try {
      final result = await _bookAppointment(BookingRequest(
        hourId: state.selectedHourId ?? '',
        dateId: state.selectedDateId ?? '',
      ));
      if (isClosed) return;
      emit(state.copyWith(
        isBooking: false,
        bookingMessage:
            'Booked: ${state.selectedDateLabel}, ${state.selectedHourLabel} (id ${result.id})',
      ));
    } on Failure catch (f) {
      if (isClosed) return;
      emit(state.copyWith(isBooking: false, bookingMessage: f.message));
    }
  }
}
