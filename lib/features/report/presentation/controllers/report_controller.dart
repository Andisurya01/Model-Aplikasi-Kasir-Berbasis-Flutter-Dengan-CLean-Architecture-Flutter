import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_best_seller_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_slow_moving_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_non_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_top_products_by_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_summary_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_total_revenue.dart';

class ReportController extends GetxController {
  ReportController(
    this.getCashRevenue,
    this.getNonCashRevenue,
    this.getTopProductsByRevenue,
    this.getBestSellerProducts,
    this.getSlowMovingProducts,
    this.getSummaryRevenue,
    this.getTotalRevenue,
  );

  final GetCashRevenue getCashRevenue;
  final GetNonCashRevenue getNonCashRevenue;
  final GetTopProductsByRevenue getTopProductsByRevenue;
  final GetBestSellerProducts getBestSellerProducts;
  final GetSlowMovingProducts getSlowMovingProducts;
  final GetSummaryRevenue getSummaryRevenue;
  final GetTotalRevenue getTotalRevenue;

  final cashRevenue = 0.obs;
  final nonCashRevenue = 0.obs;
  final topProducts = <ReportEntity>[].obs;
  final bestSellerProducts = <ReportEntity>[].obs;
  final slowMovingProducts = <ReportEntity>[].obs;
  final summaryRevenue = <ReportEntity>[].obs;
  final totalRevenue = 0.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  // Date Range
  final startDate = '2024-09-1'.obs;
  final endDate = '2025-09-26'.obs;
  final tesStartDate = DateTime.now().obs;
  final tesEndDate = DateTime.now().obs;
  final now = DateTime.now().obs;
  final DateFormat formatter = DateFormat('yyyy-MM-dd');

  final selectedProductChart = 'Best Seller'.obs;

  //Pagination
  final currentPage = 1.obs;
  final itemsPerPage = 5.obs;
  int get totalPages => (topProducts.length ~/ itemsPerPage.value) + 1;
  bool get hasNextPage => currentPage.value < totalPages;
  bool get hasPrevPage => currentPage.value > 1;

  @override
  void onInit() {
    super.onInit();
    fetchCashRevenue();
    fetchNonCashRevenue();
    fetchTopProductsByRevenue();
    fetchBestSellerProducts();
    fetchSlowMovingProducts();
    fetchSummaryRevenue();
    fetchTotalRevenue();
  }

  void printSwitch() {
    print("best seller ${bestSellerProducts.length}");
    print("slow moving ${slowMovingProducts.length}");
  }

  void nextPage() {
    if (hasNextPage) {
      currentPage.value++;
      fetchTopProductsByRevenue();
    }
  }

  void prevPage() {
    if (hasPrevPage) {
      currentPage.value--;
      fetchTopProductsByRevenue();
    }
  }

  Future<void> fetchCashRevenue() async {
    isLoading.value = true;
    try {
      final result = await getCashRevenue(
        startDate.value,
        formatter.format(now.value),
      );
      cashRevenue.value = result.totalRevenue ?? 0;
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
      errorMessage.value = 'Failed to fetch cash revenue: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchNonCashRevenue() async {
    isLoading.value = true;
    try {
      final result = await getNonCashRevenue(
        startDate.value,
        formatter.format(now.value),
      );
      nonCashRevenue.value = result.totalRevenue ?? 0;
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
      errorMessage.value = 'Failed to fetch cash revenue: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchTopProductsByRevenue() async {
    isLoading.value = true;
    try {
      final products = await getTopProductsByRevenue(
        startDate:
            formatter.format(tesStartDate.value) == formatter.format(now.value)
                ? startDate.value
                : formatter.format(tesStartDate.value),
        endDate:
            formatter.format(tesEndDate.value) == formatter.format(now.value)
                ? formatter.format(now.value)
                : formatter.format(tesEndDate.value),
        take: itemsPerPage.value,
        skip: (currentPage.value - 1) * itemsPerPage.value,
      );
      topProducts.assignAll(products);
      // Handle the fetched products as needed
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
      errorMessage.value = 'Failed to fetch top products: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchBestSellerProducts() async {
    isLoading.value = true;
    try {
      final products = await getBestSellerProducts(
        startDate: startDate.value,
        endDate: endDate.value,
        take: 10,
      );
      print(products.length);
      bestSellerProducts.assignAll(products);
      // Handle the fetched products as needed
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
      errorMessage.value = 'Failed to fetch top products: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSlowMovingProducts() async {
    isLoading.value = true;
    try {
      final products = await getSlowMovingProducts(
        startDate: startDate.value,
        endDate: endDate.value,
      );
      slowMovingProducts.assignAll(products);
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
      errorMessage.value = 'Failed to fetch top products: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSummaryRevenue() async {
    isLoading.value = true;
    try {
      final summary = await getSummaryRevenue(
        formatter.format(tesStartDate.value) == formatter.format(now.value)
            ? startDate.value
            : formatter.format(tesStartDate.value),
        formatter.format(tesEndDate.value) == formatter.format(now.value)
            ? formatter.format(now.value)
            : formatter.format(tesEndDate.value),
      );
      summaryRevenue.assignAll(summary);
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
      errorMessage.value = 'Failed to fetch summary revenue: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchTotalRevenue() async {
    isLoading.value = true;
    try {
      final result = await getTotalRevenue(
        formatter.format(tesStartDate.value) == formatter.format(now.value)
            ? startDate.value
            : formatter.format(tesStartDate.value),
        formatter.format(tesEndDate.value) == formatter.format(now.value)
            ? formatter.format(now.value)
            : formatter.format(tesEndDate.value),
      );
      totalRevenue.value = result.totalRevenue ?? 0;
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
      errorMessage.value = 'Failed to fetch total revenue: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}
