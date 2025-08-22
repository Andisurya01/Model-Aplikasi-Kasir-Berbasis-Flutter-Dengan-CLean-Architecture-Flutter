import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class SearchInput extends StatelessWidget {
  final String hintText;
  final ValueChanged<String> onChanged;

  const SearchInput({
    super.key,
    required this.hintText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      
      onChanged: onChanged,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppColors.textColorSecondary,
      ),
      
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        filled: true,
        fillColor: AppColors.backgroundWhite,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        hintText: hintText,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
