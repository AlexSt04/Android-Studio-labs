import 'package:equatable/equatable.dart';

import '../../../domain/entities/appointment_details.dart';

enum AppointmentStatus { loading, success, error }

class AppointmentState extends Equatable {
  const AppointmentState({
    this.status = AppointmentStatus.loading,
    this.details,
    this.selectedHourId,
    this.selectedDateId,
    this.isBooking = false,
    this.bookingMessage,
    this.error,
  });

  final AppointmentStatus status;
  final AppointmentDetails? details;
  final String? selectedHourId;
  final String? selectedDateId;
  final bool isBooking;
  final String? bookingMessage; // rezultatul rezervarii (succes sau eroare)
  final String? error;

  String? get selectedHourLabel => _label(details?.hours, selectedHourId);
  String? get selectedDateLabel => _label(details?.dates, selectedDateId);

  static String? _label(List<Slot>? slots, String? id) {
    if (slots == null) return null;
    for (final s in slots) {
      if (s.id == id) return s.label;
    }
    return null;
  }

  AppointmentState copyWith({
    AppointmentStatus? status,
    AppointmentDetails? details,
    String? selectedHourId,
    String? selectedDateId,
    bool? isBooking,
    String? bookingMessage,
    bool clearBookingMessage = false,
    String? error,
  }) {
    return AppointmentState(
      status: status ?? this.status,
      details: details ?? this.details,
      selectedHourId: selectedHourId ?? this.selectedHourId,
      selectedDateId: selectedDateId ?? this.selectedDateId,
      isBooking: isBooking ?? this.isBooking,
      bookingMessage:
          clearBookingMessage ? null : (bookingMessage ?? this.bookingMessage),
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        status,
        details,
        selectedHourId,
        selectedDateId,
        isBooking,
        bookingMessage,
        error,
      ];
}
