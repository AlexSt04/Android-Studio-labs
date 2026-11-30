import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/home_feed.dart';
import 'app_network_image.dart';

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({super.key, required this.summary, required this.onTap});

  final AppointmentSummary summary;
  final VoidCallback onTap;

  TextStyle get _white => AppText.jakarta(11, FontWeight.w500, Colors.white);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 48),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.cardTop, AppColors.cardBottom],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(summary.title,
                          style: AppText.jakarta(10, FontWeight.w500, Colors.white)),
                      const Icon(Icons.chevron_right,
                          color: Colors.white, size: 18),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(children: [
                    const Icon(Icons.edit_calendar_outlined,
                        color: Colors.white, size: 16),
                    const SizedBox(width: 8),
                    Text(summary.date, style: _white),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Icon(Icons.access_time, color: Colors.white, size: 16),
                    const SizedBox(width: 8),
                    Text(summary.time, style: _white),
                  ]),
                ],
              ),
            ),
            Positioned(
              right: 16,
              top: 52,
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.edit_outlined,
                    color: AppColors.cardBottom, size: 17),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: -20,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    AppNetworkImage(
                      url: summary.doctorAvatarUrl,
                      size: 36,
                      radius: 4,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(summary.doctorName,
                              style: AppText.jakarta(
                                  11, FontWeight.w700, AppColors.dark)),
                          Text(summary.doctorSpecialty,
                              style: AppText.jakarta(
                                  8, FontWeight.w400, AppColors.grey)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chat_bubble_outline,
                        size: 20, color: AppColors.dark),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
