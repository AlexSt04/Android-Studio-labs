import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.large = false});

  final String title;
  final bool large; // true = stilul din pagina de detalii

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: large
              ? AppText.openSans(16, FontWeight.w700, Colors.black)
              : AppText.jakarta(14, FontWeight.w700, AppColors.dark),
        ),
        Text(
          'See All',
          style: large
              ? AppText.openSans(12, FontWeight.w400, Colors.black)
              : AppText.jakarta(9, FontWeight.w500, AppColors.primary),
        ),
      ],
    );
  }
}
