import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/features/report/data/datasources/report_api.dart';
import 'package:project_skripsi/features/report/data/repositories/api_report_repository.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_best_seller_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_slow_moving_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_non_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_top_products_by_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_summary_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_total_revenue.dart';
import 'package:project_skripsi/features/report/presentation/controllers/pagination_controller.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';

class ReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReportApi>(() => ReportApi(Get.find<Dio>()));

    //repository
    Get.lazyPut<ReportRepository>(
      () => ApiReportRepository(Get.find<ReportApi>()),
    );

    //usecase
    Get.lazyPut(() => GetCashRevenue(Get.find<ReportRepository>()));
    Get.lazyPut(() => GetNonCashRevenue(Get.find<ReportRepository>()));
    Get.lazyPut(() => GetSummaryRevenue(Get.find<ReportRepository>()));
    Get.lazyPut(() => GetTotalRevenue(Get.find<ReportRepository>()));

    //usecase products
    Get.lazyPut(() => GetTopProductsByRevenue(Get.find<ReportRepository>()));
    Get.lazyPut(() => GetBestSellerProducts(Get.find<ReportRepository>()));
    Get.lazyPut(() => GetSlowMovingProducts(Get.find<ReportRepository>()));

    //controller
    Get.lazyPut<PaginationController>(() => PaginationController());
    Get.lazyPut<ReportController>(
      () => ReportController(
        Get.find<GetCashRevenue>(),
        Get.find<GetNonCashRevenue>(),
        Get.find<GetTopProductsByRevenue>(),
        Get.find<GetBestSellerProducts>(),
        Get.find<GetSlowMovingProducts>(),
        Get.find<GetSummaryRevenue>(),
        Get.find<GetTotalRevenue>(),
      ),
    );
  }
}
