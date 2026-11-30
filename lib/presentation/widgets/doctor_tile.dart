import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/home_feed.dart';
import 'app_network_image.dart';

class DoctorTile extends StatelessWidget {
  const DoctorTile({
    super.key,
    required this.doctor,
    required this.onTap,
    required this.onFavorite,
  });

  final Doctor doctor;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppNetworkImage(url: doctor.avatarUrl, size: 36, circle: true),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor.name,
                      style: AppText.jakarta(11, FontWeight.w700, AppColors.dark)),
                  const SizedBox(height: 2),
                  Text(doctor.specialty,
                      style: AppText.jakarta(9, FontWeight.w400, AppColors.grey)),
                  const SizedBox(height: 6),
                  Row(children: [
                    const Icon(Icons.location_on,
                        color: AppColors.primary, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(doctor.distance,
                          style: AppText.jakarta(
                              9, FontWeight.w400, AppColors.grey)),
                    ),
                  ]),
                ],
              ),
            ),
            GestureDetector(
              onTap: onFavorite,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  doctor.isFavorite ? Icons.favorite : Icons.favorite_border,
                  size: 20,
                  color: doctor.isFavorite ? Colors.red : AppColors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
