import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class PaginationWidget extends StatelessWidget {
  const PaginationWidget({
    super.key,
    required this.controller,
  });

  /// Gunakan dynamic, tapi wajib punya field dan fungsi berikut:
  /// - currentPage (RxInt)
  /// - totalPages (int getter)
  /// - nextPage(), prevPage()
  final dynamic controller;

  @override
  Widget build(BuildContext context) {
    // Safety check untuk menghindari error saat controller null
    if (controller == null) {
      return const SizedBox.shrink();
    }

    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Tombol Previous
          IconButton(
            icon: const Icon(Icons.chevron_left),
            color: controller.currentPage.value == 1
                ? Colors.grey
                : AppColors.textColorPrimary,
            onPressed: controller.currentPage.value == 1
                ? null
                : controller.prevPage,
          ),

          // Nomor Halaman
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.backgroundWhite,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              '${controller.currentPage.value} / ${controller.totalPages}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColorPrimary,
                  ),
            ),
          ),

          // Tombol Next
          IconButton(
            icon: const Icon(Icons.chevron_right),
            color: controller.currentPage.value == controller.totalPages
                ? Colors.grey
                : AppColors.textColorPrimary,
            onPressed: controller.currentPage.value == controller.totalPages
                ? null
                : controller.nextPage,
          ),
        ],
      );
    });
  }
}
