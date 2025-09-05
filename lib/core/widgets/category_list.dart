import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/cashier/data/models/category_model.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/cashier_product_controller.dart';
import 'package:project_skripsi/core/widgets/category.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';

class CategoryList<T extends GetxController> extends StatelessWidget {
  final RxList<dynamic> categories;
  final RxString selectedCategory;
  final void Function(String) onCategorySelected;

  const CategoryList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (categories.isEmpty) {
        return Text(
          "Tidak ada kategori",
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.textColorSecondary),
        );
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // 🔹 Tombol "Semua"
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Category(
                title: "Semua",
                isSelected: selectedCategory.value.isEmpty,
                onPressed: () => onCategorySelected(""),
              ),
            ),

            // 🔹 Daftar kategori dari API
            ...categories.map((cat) {
              final isSelected = selectedCategory.value == cat.id;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Category(
                  title: cat.name,
                  isSelected: isSelected,
                  onPressed: () => onCategorySelected(cat.id),
                ),
              );
            }).toList(),
          ],
        ),
      );
    });
  }
}