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

  Doctor copyWith({bool? isFavorite}) => Doctor(
        id: id,
        name: name,
        specialty: specialty,
        distance: distance,
        avatarUrl: avatarUrl,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  /// "... - 500M from you" -> 500 (folosit la sortare)
  int get distanceMeters {
    final match = RegExp(r'(\d+)\s*M from').firstMatch(distance);
    return match == null ? 1 << 30 : int.parse(match.group(1)!);
  }

  @override
  List<Object?> get props =>
      [id, name, specialty, distance, avatarUrl, isFavorite];
}

class HomeFeed {
  final UserInfo user;
  final bool hasUnread;
  final String searchHint;
  final AppointmentSummary appointment;
  final List<HealthService> services;
  final List<Doctor> doctors;

  const HomeFeed({
    required this.user,
    required this.hasUnread,
    required this.searchHint,
    required this.appointment,
    required this.services,
    required this.doctors,
  });

  HomeFeed copyWith({List<Doctor>? doctors}) => HomeFeed(
        user: user,
        hasUnread: hasUnread,
        searchHint: searchHint,
        appointment: appointment,
        services: services,
        doctors: doctors ?? this.doctors,
      );
}
