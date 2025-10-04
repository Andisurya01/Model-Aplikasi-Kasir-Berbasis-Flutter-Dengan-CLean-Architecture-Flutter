import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/category/presentation/controllers/category_controller.dart';

class CardCategory extends StatelessWidget {
  final String id;
  final String? name;
  final VoidCallback? onEdit;
  const CardCategory({super.key, required this.id, this.name, this.onEdit});

  CategoryController get controller => Get.find<CategoryController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name ?? 'Error fetching name',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: AppColors.textColorPrimary),
          ),
          Row(
            spacing: 8,
            children: [
              GestureDetector(
                onTap: () {
                  controller.isEditCategory.value = true;
                  controller.selectedCategory.value = id;
                },
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4.0,
                    ),
                    child: Row(
                      spacing: 4,
                      children: [
                        Text(
                          'Edit',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: AppColors.backgroundWhite),
                        ),
                        Icon(
                          Icons.edit,
                          size: 16,
                          color: AppColors.backgroundWhite,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // GestureDetector(
              //   onTap: () {
              //     print('Edit tapped');
              //   },
              //   child: Container(
              //     padding: EdgeInsets.all(4),
              //     decoration: BoxDecoration(
              //       color: AppColors.error,
              //       borderRadius: BorderRadius.circular(4),
              //     ),
              //     child: Padding(
              //       padding: const EdgeInsets.symmetric(
              //         horizontal: 8.0,
              //         vertical: 4.0,
              //       ),
              //       child: Row(
              //         spacing: 4,
              //         children: [
              //           Text(
              //             'Delete',
              //             style: Theme.of(context).textTheme.titleLarge
              //                 ?.copyWith(color: AppColors.backgroundWhite),
              //           ),
              //           Icon(
              //             Icons.delete,
              //             size: 16,
              //             color: AppColors.backgroundWhite,
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
