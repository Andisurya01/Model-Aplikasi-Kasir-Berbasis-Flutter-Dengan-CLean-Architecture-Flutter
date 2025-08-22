import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class Category extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final bool isSelected;

  const Category({
    super.key,
    required this.onPressed,
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: isSelected 
            ? AppColors.blueQuinary 
            : AppColors.backgroundWhite,
        padding: const EdgeInsets.symmetric(
          vertical: 0,
          horizontal: 8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textColorPrimary,
            ),
      ),
    );
  }
}
