import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/widgets/category.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoryList<T extends GetxController> extends StatelessWidget {
  final RxList<dynamic> categories;
  final RxString selectedCategory;
  final void Function(String) onCategorySelected;
  final RxBool? isLoading;

  const CategoryList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Skeleton loading
        Obx(() {
          if (isLoading?.value ?? true) {
            return SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) => Skeletonizer(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundGrey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text("Category"),
                  ),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),

        // 🔹 Kategori
        Obx(() {
          if (categories.isEmpty && !(isLoading?.value ?? false)) {
            return Text(
              "Tidak ada kategori",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textColorSecondary,
                  ),
            );
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Tombol "Semua"
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Category(
                    title: "Semua",
                    isSelected: selectedCategory.value.isEmpty,
                    onPressed: () => onCategorySelected(""),
                  ),
                ),

                // Daftar kategori dari API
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
        }),
      ],
    );
  }
}
