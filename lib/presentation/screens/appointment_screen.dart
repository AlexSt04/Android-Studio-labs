import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../cubit/appointment/appointment_cubit.dart';
import '../cubit/appointment/appointment_state.dart';
import '../../domain/entities/appointment_details.dart';
import '../../domain/usecases/book_appointment.dart';
import '../../domain/usecases/get_appointment_details.dart';
import '../widgets/app_network_image.dart';
import '../widgets/round_icon.dart';
import '../widgets/section_header.dart';
import '../widgets/select_chip.dart';
import '../widgets/state_views.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppointmentCubit(
        getDetails: context.read<GetAppointmentDetails>(),
        bookAppointment: context.read<BookAppointment>(),
      )..load(),
      child: const _AppointmentView(),
    );
  }
}

class _AppointmentView extends StatelessWidget {
  const _AppointmentView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AppointmentCubit, AppointmentState>(
          listenWhen: (prev, curr) =>
              prev.bookingMessage != curr.bookingMessage &&
              curr.bookingMessage != null,
          listener: (context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.bookingMessage!)),
            );
          },
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  child: _TopBar(title: state.details?.title ?? 'Appointment'),
                ),
                Expanded(child: _body(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AppointmentState state) {
    switch (state.status) {
      case AppointmentStatus.loading:
        return const LoadingView();
      case AppointmentStatus.error:
        return ErrorView(
          message: state.error ?? 'Something went wrong',
          onRetry: context.read<AppointmentCubit>().load,
        );
      case AppointmentStatus.success:
        return _Content(state: state);
    }
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new,
                  size: 20, color: Colors.black),
            ),
          ),
          Text(title,
              style: AppText.openSans(22, FontWeight.w700, AppColors.primary)),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.state});

  final AppointmentState state;

  Widget _chipRow(
    List<Slot> slots,
    String? selectedId,
    double width,
    ValueChanged<String> onTap,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final s in slots)
            SelectChip(
              label: s.label,
              selected: s.id == selectedId,
              width: width,
              onTap: () => onTap(s.id),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = state.details!;
    final cubit = context.read<AppointmentCubit>();

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 22),
                _DoctorInfo(details: d),
                const SizedBox(height: 30),
                Text(d.detailsTitle,
                    style: AppText.openSans(16, FontWeight.w700, Colors.black)),
                const SizedBox(height: 12),
                Text(
                  d.description,
                  style: AppText.openSans(
                          10, FontWeight.w400, const Color(0xFF555555))
                      .copyWith(height: 1.5),
                ),
                const SizedBox(height: 32),
                SectionHeader(title: d.hoursTitle, large: true),
                const SizedBox(height: 14),
                _chipRow(d.hours, state.selectedHourId, 98, cubit.selectHour),
                const SizedBox(height: 28),
                SectionHeader(title: d.dateTitle, large: true),
                const SizedBox(height: 14),
                _chipRow(d.dates, state.selectedDateId, 92, cubit.selectDate),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: (d.bookEnabled && !state.isBooking) ? cubit.book : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
              ),
              child: state.isBooking
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : Text(d.bookLabel,
                      style:
                          AppText.openSans(16, FontWeight.w700, Colors.white)),
            ),
          ),
        ),
      ],
    );
  }
}

class _DoctorInfo extends StatelessWidget {
  const _DoctorInfo({required this.details});

  final AppointmentDetails details;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppNetworkImage(url: details.doctorAvatarUrl, size: 90, radius: 12),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(details.doctorName,
                        overflow: TextOverflow.ellipsis,
                        style:
                            AppText.openSans(18, FontWeight.w700, Colors.black)),
                  ),
                  const SizedBox(width: 10),
                  if (details.hasMessage) ...[
                    const RoundIcon(Icons.chat_bubble_outline),
                    const SizedBox(width: 8),
                  ],
                  if (details.hasCall) ...[
                    const RoundIcon(Icons.phone_outlined),
                    const SizedBox(width: 8),
                  ],
                  if (details.hasVideo) const RoundIcon(Icons.videocam_outlined),
                ],
              ),
              const SizedBox(height: 2),
              Text(details.clinic,
                  style: AppText.openSans(12, FontWeight.w500, AppColors.green)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(details.paymentLabel,
                      style: AppText.openSans(14, FontWeight.w600, Colors.black)),
                  Text(details.paymentFormatted,
                      style: AppText.openSans(15, FontWeight.w700, AppColors.green)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
