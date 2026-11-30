import '../entities/appointment_details.dart';
import '../repositories/doctor_repository.dart';

class GetAppointmentDetails {
  GetAppointmentDetails(this._repository);

  final DoctorRepository _repository;

  Future<AppointmentDetails> call() => _repository.getAppointmentDetails();
}
