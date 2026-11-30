import '../entities/appointment_details.dart';
import '../entities/booking.dart';
import '../entities/home_feed.dart';

/// Contract: Domain spune CE trebuie facut, Data spune CUM.
/// Metodele arunca un Failure daca ceva nu merge.
abstract class DoctorRepository {
  Future<HomeFeed> getHomeFeed();
  Future<AppointmentDetails> getAppointmentDetails();
  Future<BookingConfirmation> bookAppointment(BookingRequest request);
}
