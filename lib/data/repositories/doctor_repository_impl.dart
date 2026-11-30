import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/appointment_details.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../datasources/doctor_remote_data_source.dart';
import '../models/booking_model.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  DoctorRepositoryImpl(this._remote);

  final DoctorRemoteDataSource _remote;

  @override
  Future<HomeFeed> getHomeFeed() => _guard(_remote.fetchHomeFeed);

  @override
  Future<AppointmentDetails> getAppointmentDetails() =>
      _guard(_remote.fetchAppointmentDetails);

  @override
  Future<BookingConfirmation> bookAppointment(BookingRequest request) {
    final model =
        BookingRequestModel(hourId: request.hourId, dateId: request.dateId);
    return _guard(() => _remote.postBooking(model));
  }

  /// Transforma erorile tehnice in Failure (mesaje pentru utilizator).
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NetworkException catch (e) {
      throw NetworkFailure(e.message);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } on FormatException {
      throw const ParsingFailure();
    } on TypeError {
      throw const ParsingFailure();
    } catch (_) {
      throw const UnknownFailure();
    }
  }
}
