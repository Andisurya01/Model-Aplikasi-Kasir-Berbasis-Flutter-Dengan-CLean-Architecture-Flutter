import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/dashboard/data/datasources/dashboard_api.dart';
import 'package:project_skripsi/features/dashboard/data/repositories/api_product_repository.dart';
import 'package:project_skripsi/features/dashboard/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_revenue_today_usecase.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_top_product_usecase.dart';
import 'package:project_skripsi/features/dashboard/presentation/controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    //api
    Get.lazyPut(
      () => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)),
      fenix: true,
    );
    Get.lazyPut<DashboardApiDashboard>(
      () => DashboardApiDashboard(Get.find<Dio>()),
      fenix: true,
    );

    //repositories
    Get.lazyPut<ProductRepositoryDashboard>(
      () => ApiProductRepositoryDashboard(Get.find<DashboardApiDashboard>()),
      fenix: true,
    );

    //usecase
    Get.lazyPut(
      () => GetTopProductUsecase(Get.find<ProductRepositoryDashboard>()),
    );
    Get.lazyPut(
      () => GetRevenueTodayUsecase(Get.find<ProductRepositoryDashboard>()),
      fenix: true,
    );

    //controller
    // Get.lazyPut<DashboardController>(() => DashboardController(Get.find<GetTopProductUsecase>()));
    Get.lazyPut(
      () => DashboardController(
        Get.find<GetTopProductUsecase>(),
        Get.find<GetRevenueTodayUsecase>(),
      ),
      fenix: true,
    );
  }
}
