import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../cubit/home/home_cubit.dart';
import '../cubit/home/home_state.dart';
import '../../domain/entities/home_feed.dart';
import '../widgets/app_network_image.dart';
import '../widgets/app_search_field.dart';
import '../widgets/appointment_card.dart';
import '../widgets/doctor_tile.dart';
import '../widgets/filter_sheet.dart';
import '../widgets/section_header.dart';
import '../widgets/service_item.dart';
import '../widgets/state_views.dart';
import 'appointment_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            switch (state.status) {
              case HomeStatus.loading:
                return const LoadingView();
              case HomeStatus.error:
                return ErrorView(
                  message: state.error ?? 'Something went wrong',
                  onRetry: context.read<HomeCubit>().load,
                );
              case HomeStatus.success:
              case HomeStatus.empty:
                return _HomeContent(state: state);
            }
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.state});

  final HomeState state;

  void _openDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AppointmentScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = state.data!;
    final doctors = state.visibleDoctors;
    final cubit = context.read<HomeCubit>();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(user: data.user, hasUnread: data.hasUnread),
          const SizedBox(height: 22),
          AppSearchField(
            hint: data.searchHint,
            onChanged: cubit.search,
            onFilterTap: () => showFilterSheet(context),
            filterActive: state.hasActiveFilters,
          ),
          const SizedBox(height: 22),
          AppointmentCard(
            summary: data.appointment,
            onTap: () => _openDetails(context),
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Health Services'),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [for (final s in data.services) ServiceItem(service: s)],
          ),
          const SizedBox(height: 26),
          const SectionHeader(title: 'Nearby Doctor'),
          const SizedBox(height: 12),
          if (doctors.isEmpty)
            EmptyView(
              message: data.doctors.isEmpty
                  ? 'No doctors available'
                  : 'No doctors found.\nTry another search or reset the filters.',
            )
          else
            for (final d in doctors)
              DoctorTile(
                doctor: d,
                onTap: () => _openDetails(context),
                onFavorite: () => cubit.toggleFavorite(d.id),
              ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.user, required this.hasUnread});

  final UserInfo user;
  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppNetworkImage(url: user.avatarUrl, size: 34, circle: true),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(user.greeting,
                  style: AppText.jakarta(13, FontWeight.w700, AppColors.dark)),
              Text(user.subtitle,
                  style: AppText.jakarta(9, FontWeight.w400, AppColors.grey)),
            ],
          ),
        ),
        Stack(
          children: [
            const Icon(Icons.notifications_none,
                size: 26, color: AppColors.dark),
            if (hasUnread)
              Positioned(
                right: 3,
                top: 2,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                      color: Colors.red, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
