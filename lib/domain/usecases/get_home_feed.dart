import '../entities/home_feed.dart';
import '../repositories/doctor_repository.dart';

class GetHomeFeed {
  GetHomeFeed(this._repository);

  final DoctorRepository _repository;

  Future<HomeFeed> call() => _repository.getHomeFeed();
}
