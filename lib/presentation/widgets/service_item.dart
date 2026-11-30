import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/home_feed.dart';

class ServiceItem extends StatelessWidget {
  const ServiceItem({super.key, required this.service});

  final HealthService service;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: SvgPicture.network(
            service.iconUrl,
            placeholderBuilder: (_) => const SizedBox(),
          ),
        ),
        const SizedBox(height: 6),
        Text(service.name,
            style: AppText.jakarta(10, FontWeight.w400, AppColors.grey)),
      ],
    );
  }
}
