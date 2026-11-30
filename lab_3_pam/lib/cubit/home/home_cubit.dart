import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/app_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final AppRepository _repository;

  Future<void> load() async {
    emit(const HomeState(status: HomeStatus.loading));
    try {
      final data = await _repository.getHomeData();
      if (isClosed) return;
      emit(HomeState(
        status: data.doctors.isEmpty ? HomeStatus.empty : HomeStatus.success,
        data: data,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(HomeState(
        status: HomeStatus.error,
        error: 'Could not load data.\n$e',
      ));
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

  void toggleFavorite(String id) {
    final data = state.data;
    if (data == null) return;
    final updated = data.doctors
        .map((d) => d.id == id ? d.copyWith(isFavorite: !d.isFavorite) : d)
        .toList();
    emit(state.copyWith(data: data.copyWith(doctors: updated)));
  }
}
