import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/widgets/text_field.dart';
import 'package:project_skripsi/features/category/presentation/controllers/category_controller.dart';

class ModalEditCategory extends StatelessWidget {
  ModalEditCategory({super.key});

  CategoryController get controller => Get.find<CategoryController>();

  final TextEditingController categoryNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🔹 Background overlay
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              controller.isEditCategory.value = false;
            },
            child: Container(color: const Color(0x80000000)),
          ),
        ),
        // 🔹 Modal
        Center(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: const Color(0xFF000000).withOpacity(0.2),
                ),
              ],
            ),
            height: 200,
            width: MediaQuery.of(context).size.width * 0.8, // ✅ responsif
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Category',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textColorPrimary),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: categoryNameController,
                  labelText: 'Category Name',
                  hintText: 'Enter category name',
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // ✅ bagi rata
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          categoryNameController.clear();
                          controller.isEditCategory.value = false;
                        },
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          print('Save tapped');
                          controller.fetchUpdateCategory(
                            controller.selectedCategory.value,
                            categoryNameController.text,
                          );
                        },
                        child: const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
