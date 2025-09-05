import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class AppFeedback {
  /// Dialog universal
  static void showDialog({
    required String title,
    required String message,
    bool dismissible = true,
  }) {
    Get.defaultDialog(
      title: title,
      middleText: message,
      backgroundColor: AppColors.backgroundGrey,
      barrierDismissible: dismissible,
      radius: 16,
      titleStyle: Get.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: AppColors.textColorPrimary,
      ),
      middleTextStyle: Get.textTheme.bodyMedium?.copyWith(
        color: AppColors.textColorSecondary,
      ),
    );
  }

  /// Snackbar universal
  static void showSnackbar({
    required String title,
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor:
          isError ? Colors.redAccent.shade100 : Colors.greenAccent.shade100,
      colorText: AppColors.textColorPrimary,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: duration,
    );
  }
}
