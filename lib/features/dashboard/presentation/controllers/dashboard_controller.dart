import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_revenue_today_usecase.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_top_product_usecase.dart';

class DashboardController extends GetxController {
  DashboardController(this.getTopProductUsecase, this.getRevenueTodayUsecase);
  final GetTopProductUsecase getTopProductUsecase;
  final GetRevenueTodayUsecase getRevenueTodayUsecase;

  final topProducts = <Product>[].obs;
  final isLoading = false.obs;

  final revenueToday = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTopProducts();
    fetchRevenueToday();
    _initSocketListeners();
  }

  void _initSocketListeners() {
    final socket = Get.find<SocketService>().socket;

    socket?.on("transaction midtrans created", (data) {
      print("📦 Socket event: transaction midtrans created → $data");
      fetchTopProducts();
      fetchRevenueToday();
    });
  }

  Future<void> fetchTopProducts() async {
    try {
      final products = await getTopProductUsecase(
        startDate: '2023-01-01',
        endDate: '2025-12-31',
        take: 10,
        orderBy: 'desc',
      );
      print(topProducts);
      this.topProducts.value = products;
    } on ApiFailure catch (e) {
      Get.defaultDialog(
        title: "Error ${e.statusCode ?? ""}",
        middleText: e.message,
        titleStyle: Theme.of(
          Get.context!,
        ).textTheme.titleMedium?.copyWith(color: AppColors.textColorPrimary),
        middleTextStyle: Theme.of(
          Get.context!,
        ).textTheme.bodyMedium?.copyWith(color: AppColors.textColorPrimary),
        backgroundColor: AppColors.backgroundGrey,
      );
      print('Error fetching top products: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void fetchRevenueToday() async {
    try {
      final revenue = await getRevenueTodayUsecase();
      print(revenue);
      revenueToday.value = revenue.total;
      print('Revenue today: ${revenue.total}');
    } catch (e) {
      print('Error fetching revenue today: $e');
    }
  }
}
