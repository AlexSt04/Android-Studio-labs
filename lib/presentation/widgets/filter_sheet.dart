import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../cubit/home/home_cubit.dart';
import '../cubit/home/home_state.dart';

void showFilterSheet(BuildContext context) {
  final cubit = context.read<HomeCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: const _FilterSheet(),
    ),
  );
}

class _FilterSheet extends StatelessWidget {
  const _FilterSheet();

  static const _sortLabels = {
    DoctorSort.nameAsc: 'Name A-Z',
    DoctorSort.nameDesc: 'Name Z-A',
    DoctorSort.nearest: 'Nearest',
  };

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(
        label,
        style: AppText.jakarta(
            11, FontWeight.w600, selected ? Colors.white : AppColors.dark),
      ),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.lightGrey,
      showCheckmark: false,
      side: BorderSide.none,
    );
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(text,
            style: AppText.jakarta(13, FontWeight.w700, AppColors.dark)),
      );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Filter & Sort',
                  style: AppText.jakarta(16, FontWeight.w700, AppColors.dark)),
              _title('Specialty'),
              Wrap(spacing: 8, runSpacing: 8, children: [
                _chip('All', state.specialty == null,
                    () => cubit.setSpecialty(null)),
                for (final s in state.specialties)
                  _chip(s, state.specialty == s, () => cubit.setSpecialty(s)),
              ]),
              _title('Sort by'),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final e in _sortLabels.entries)
                  _chip(e.value, state.sort == e.key, () => cubit.setSort(e.key)),
              ]),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Favorites only',
                    style: AppText.jakarta(13, FontWeight.w600, AppColors.dark)),
                value: state.onlyFavorites,
                activeThumbColor: AppColors.primary,
                onChanged: cubit.setOnlyFavorites,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  TextButton(
                    onPressed: cubit.resetFilters,
                    child: const Text('Reset'),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Done'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
