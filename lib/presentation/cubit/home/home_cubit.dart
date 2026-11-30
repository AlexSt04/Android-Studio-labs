import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/get_home_feed.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeFeed) : super(const HomeState());

  final GetHomeFeed _getHomeFeed;

  Future<void> load() async {
    emit(const HomeState(status: HomeStatus.loading));
    try {
      final feed = await _getHomeFeed();
      if (isClosed) return;
      emit(HomeState(
        status: feed.doctors.isEmpty ? HomeStatus.empty : HomeStatus.success,
        data: feed,
      ));
    } on Failure catch (f) {
      if (isClosed) return;
      emit(HomeState(status: HomeStatus.error, error: f.message));
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void setSpecialty(String? specialty) => emit(
      state.copyWith(specialty: specialty, clearSpecialty: specialty == null));

  void setOnlyFavorites(bool value) =>
      emit(state.copyWith(onlyFavorites: value));

  void setSort(DoctorSort sort) => emit(state.copyWith(sort: sort));

  void resetFilters() => emit(state.copyWith(
        clearSpecialty: true,
        onlyFavorites: false,
        sort: DoctorSort.nameAsc,
      ));

  /// Favoritele se tin local (API-ul din laborator are doar GET si POST de test).
  void toggleFavorite(String id) {
    final data = state.data;
    if (data == null) return;
    final updated = data.doctors
        .map((d) => d.id == id ? d.copyWith(isFavorite: !d.isFavorite) : d)
        .toList();
    emit(state.copyWith(data: data.copyWith(doctors: updated)));
  }
}
