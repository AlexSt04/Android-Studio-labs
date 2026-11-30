import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Chip selectabil pentru ore si date.
class SelectChip extends StatelessWidget {
  const SelectChip({
    super.key,
    required this.label,
    required this.selected,
    required this.width,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 42,
        margin: const EdgeInsets.only(right: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: AppText.openSans(
              15, FontWeight.w400, selected ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}
