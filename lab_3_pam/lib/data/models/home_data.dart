import 'package:equatable/equatable.dart';

class UserInfo {
  final String name;
  final String greeting;
  final String subtitle;
  final String avatarUrl;

  const UserInfo({
    required this.name,
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        name: json['name'] as String,
        greeting: json['greeting'] as String,
        subtitle: json['subtitle'] as String,
        avatarUrl: json['avatarUrl'] as String,
      );
}

class AppointmentSummary {
  final String title;
  final String date;
  final String time;
  final String doctorName;
  final String doctorSpecialty;
  final String doctorAvatarUrl;

  const AppointmentSummary({
    required this.title,
    required this.date,
    required this.time,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.doctorAvatarUrl,
  });

  factory AppointmentSummary.fromJson(Map<String, dynamic> json) {
    final doctor = json['doctor'] as Map<String, dynamic>;
    return AppointmentSummary(
      title: json['title'] as String,
      date: json['date'] as String,
      time: json['time'] as String,
      doctorName: doctor['name'] as String,
      doctorSpecialty: doctor['specialty'] as String,
      doctorAvatarUrl: doctor['avatarUrl'] as String,
    );
  }
}

class HealthService {
  final String id;
  final String name;
  final String iconUrl;

  const HealthService({
    required this.id,
    required this.name,
    required this.iconUrl,
  });

  factory HealthService.fromJson(Map<String, dynamic> json) => HealthService(
        id: json['id'] as String,
        name: json['name'] as String,
        iconUrl: json['iconUrl'] as String,
      );
}

class Doctor extends Equatable {
  final String id;
  final String name;
  final String specialty;
  final String distance;
  final String avatarUrl;
  final bool isFavorite;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distance,
    required this.avatarUrl,
    required this.isFavorite,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) => Doctor(
        id: json['id'] as String,
        name: json['name'] as String,
        specialty: json['specialty'] as String,
        distance: json['distance'] as String,
        avatarUrl: json['avatarUrl'] as String,
        isFavorite: json['isFavorite'] as bool? ?? false,
      );

  Doctor copyWith({bool? isFavorite}) => Doctor(
        id: id,
        name: name,
        specialty: specialty,
        distance: distance,
        avatarUrl: avatarUrl,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  /// Extrage metrii din text, ex: "... - 500M from you" -> 500 (pentru sortare).
  int get distanceMeters {
    final match = RegExp(r'(\d+)\s*M from').firstMatch(distance);
    return match == null ? 1 << 30 : int.parse(match.group(1)!);
  }

  @override
  List<Object?> get props =>
      [id, name, specialty, distance, avatarUrl, isFavorite];
}

class HomeData {
  final UserInfo user;
  final bool hasUnread;
  final String searchHint;
  final AppointmentSummary appointment;
  final List<HealthService> services;
  final List<Doctor> doctors;

  const HomeData({
    required this.user,
    required this.hasUnread,
    required this.searchHint,
    required this.appointment,
    required this.services,
    required this.doctors,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
        user: UserInfo.fromJson(json['user'] as Map<String, dynamic>),
        hasUnread: (json['notifications'] as Map<String, dynamic>)['hasUnread']
            as bool,
        searchHint:
            (json['search'] as Map<String, dynamic>)['hint'] as String,
        appointment: AppointmentSummary.fromJson(
            json['appointment'] as Map<String, dynamic>),
        services: (json['healthServices'] as List)
            .map((e) => HealthService.fromJson(e as Map<String, dynamic>))
            .toList(),
        doctors: (json['nearbyDoctors'] as List)
            .map((e) => Doctor.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  HomeData copyWith({List<Doctor>? doctors}) => HomeData(
        user: user,
        hasUnread: hasUnread,
        searchHint: searchHint,
        appointment: appointment,
        services: services,
        doctors: doctors ?? this.doctors,
      );
}
