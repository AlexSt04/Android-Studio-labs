import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    required this.onFilterTap,
    this.filterActive = false,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final bool filterActive;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: AppText.jakarta(12, FontWeight.w500, AppColors.dark),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppText.jakarta(12, FontWeight.w400, AppColors.grey),
        filled: true,
        fillColor: AppColors.lightGrey,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        prefixIcon: const Icon(Icons.search, color: Color(0xFF9AA3C0)),
        suffixIcon: IconButton(
          onPressed: onFilterTap,
          icon: Icon(
            Icons.tune,
            color: filterActive ? AppColors.primary : const Color(0xFF9AA3C0),
          ),
        ),
      ),
    );
  }
}
