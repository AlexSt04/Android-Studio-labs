import 'package:equatable/equatable.dart';

import '../../../domain/entities/home_feed.dart';

enum HomeStatus { loading, success, empty, error }

enum DoctorSort { nameAsc, nameDesc, nearest }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.data,
    this.query = '',
    this.specialty,
    this.onlyFavorites = false,
    this.sort = DoctorSort.nameAsc,
    this.error,
  });

  final HomeStatus status;
  final HomeFeed? data;
  final String query;
  final String? specialty; // null = toate
  final bool onlyFavorites;
  final DoctorSort sort;
  final String? error;

  bool get hasActiveFilters => specialty != null || onlyFavorites;

  List<String> get specialties {
    final list = data?.doctors.map((d) => d.specialty).toSet().toList() ?? [];
    list.sort();
    return list;
  }

  /// Lista finala afisata: cautare + filtrare + sortare.
  List<Doctor> get visibleDoctors {
    if (data == null) return [];
    final q = query.trim().toLowerCase();
    final list = data!.doctors.where((d) {
      final matchQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.specialty.toLowerCase().contains(q);
      final matchSpecialty = specialty == null || d.specialty == specialty;
      final matchFav = !onlyFavorites || d.isFavorite;
      return matchQuery && matchSpecialty && matchFav;
    }).toList();

    switch (sort) {
      case DoctorSort.nameAsc:
        list.sort((a, b) => a.name.compareTo(b.name));
      case DoctorSort.nameDesc:
        list.sort((a, b) => b.name.compareTo(a.name));
      case DoctorSort.nearest:
        list.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
    }
    return list;
  }

  HomeState copyWith({
    HomeStatus? status,
    HomeFeed? data,
    String? query,
    String? specialty,
    bool clearSpecialty = false,
    bool? onlyFavorites,
    DoctorSort? sort,
    String? error,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      query: query ?? this.query,
      specialty: clearSpecialty ? null : (specialty ?? this.specialty),
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      sort: sort ?? this.sort,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props =>
      [status, data, query, specialty, onlyFavorites, sort, error];
}
