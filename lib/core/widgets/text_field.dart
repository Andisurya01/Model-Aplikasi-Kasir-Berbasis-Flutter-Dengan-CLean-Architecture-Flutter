import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

typedef Validator = String? Function(String? value);

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final TextInputType keyboardType;
  final Validator? validator;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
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
        labelText: widget.labelText,
        hintText: widget.hintText,

        floatingLabelAlignment: FloatingLabelAlignment.start,
        floatingLabelBehavior: FloatingLabelBehavior.never,
      ),
      validator: widget.validator,
      onChanged: widget.onChanged,
    );
  }
}
