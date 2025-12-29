import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';

typedef Validator = String? Function(String? value);

class CustomNumberField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final Validator? validator;
  final ValueChanged<String>? onChanged;

  const CustomNumberField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    this.validator, // default: angka wajib
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly, 
      ],
      style: Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: AppColors.textColorPrimary),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.only(
          top: 24,
          left: 16,
          right: 16,
          bottom: 8,
        ),
        labelText: formatRupiah(int.tryParse(labelText) ?? 0),
        hintText: formatRupiah(int.tryParse(hintText) ?? 0),
        floatingLabelAlignment: FloatingLabelAlignment.start,
        floatingLabelBehavior: FloatingLabelBehavior.never,
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
