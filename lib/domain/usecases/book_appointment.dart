import '../entities/booking.dart';
import '../repositories/doctor_repository.dart';

class BookAppointment {
  BookAppointment(this._repository);

  final DoctorRepository _repository;

  Future<BookingConfirmation> call(BookingRequest request) =>
      _repository.bookAppointment(request);
}
