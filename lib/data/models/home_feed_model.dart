import '../../domain/entities/home_feed.dart';

/// Modelele = entitatile + fromJson / toJson (serializare).
class UserModel extends UserInfo {
  const UserModel({
    required super.name,
    required super.greeting,
    required super.subtitle,
    required super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        name: json['name'] as String,
        greeting: json['greeting'] as String,
        subtitle: json['subtitle'] as String,
        avatarUrl: json['avatarUrl'] as String,
      );
}

class AppointmentSummaryModel extends AppointmentSummary {
  const AppointmentSummaryModel({
    required super.title,
    required super.date,
    required super.time,
    required super.doctorName,
    required super.doctorSpecialty,
    required super.doctorAvatarUrl,
  });

  factory AppointmentSummaryModel.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    return AppointmentSummaryModel(
      title: json['title'] as String,
      date: json['date'] as String,
      time: json['time'] as String,
      doctorName: doctor['name'] as String,
      doctorSpecialty: doctor['specialty'] as String,
      doctorAvatarUrl: doctor['avatarUrl'] as String,
    );
  }
}

class HealthServiceModel extends HealthService {
  const HealthServiceModel({
    required super.id,
    required super.name,
    required super.iconUrl,
  });

  factory HealthServiceModel.fromJson(Map<String, dynamic> json) =>
      HealthServiceModel(
        id: json['id'] as String,
        name: json['name'] as String,
        iconUrl: json['iconUrl'] as String,
      );
}

class DoctorModel extends Doctor {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.specialty,
    required super.distance,
    required super.avatarUrl,
    required super.isFavorite,
  });

  /// JSON -> obiect (deserializare)
  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
        id: json['id'] as String,
        name: json['name'] as String,
        specialty: json['specialty'] as String,
        distance: json['distance'] as String,
        avatarUrl: json['avatarUrl'] as String,
        isFavorite: json['isFavorite'] as bool? ?? false,
      );

  /// obiect -> JSON (serializare)
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'specialty': specialty,
        'distance': distance,
        'avatarUrl': avatarUrl,
        'isFavorite': isFavorite,
      };
}

class HomeFeedModel extends HomeFeed {
  const HomeFeedModel({
    required super.user,
    required super.hasUnread,
    required super.searchHint,
    required super.appointment,
    required super.services,
    required super.doctors,
  });

  factory HomeFeedModel.fromJson(Map<String, dynamic> json) => HomeFeedModel(
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
        hasUnread: (json['notifications'] as Map<String, dynamic>)['hasUnread']
            as bool,
        searchHint: (json['search'] as Map<String, dynamic>)['hint'] as String,
        appointment: AppointmentSummaryModel.fromJson(
            json['appointment'] as Map<String, dynamic>),
        services: (json['healthServices'] as List)
            .map((e) => HealthServiceModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        doctors: (json['nearbyDoctors'] as List)
            .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
