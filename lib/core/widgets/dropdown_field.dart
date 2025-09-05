import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/constant.dart';
import 'package:project_skripsi/core/utils/validator/validator_input.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';

typedef Validator = String? Function(String? value);

class CustomDropdownField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final Validator? validator;

  CustomDropdownField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.validator,
  });

  final InventoryController controller = Get.find<InventoryController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DropdownButtonFormField<String>(
        value:
            controller.selectedCategory.value.isEmpty
                ? null
                : controller.selectedCategory.value,
        items:
            controller.categories
                .map(
                  (cat) => DropdownMenuItem(
                    value: cat.id,
                    child: Text(
                      cat.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                  ),
                )
                .toList(),
        onChanged: (value) {
          print(value);
          if (value != null) {
            controller.selectedCategory.value = value;
            print("Selected category: ${controller.selectedCategory.value}");
          }
        },
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.only(
            top: 24,
            left: 16,
            right: 16,
            bottom: 8,
          ),
          labelText: labelText,
          hintStyle: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textColorPrimary),
          labelStyle: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textColorPrimary),
          hintText: hintText,
          floatingLabelAlignment: FloatingLabelAlignment.start,
          floatingLabelBehavior: FloatingLabelBehavior.never,
        ),
        validator: validator,
      );
    });
  }
}
