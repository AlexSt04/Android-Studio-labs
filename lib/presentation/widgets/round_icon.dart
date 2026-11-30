import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class RoundIcon extends StatelessWidget {
  const RoundIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
          color: AppColors.greenBg, shape: BoxShape.circle),
      child: Icon(icon, size: 13, color: const Color(0xFF2F6F63)),
    );
  }
}
