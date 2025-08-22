import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/create_products.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products.dart';
import '../../features/inventory/data/repositories/api_product_repository.dart';
import '../../features/inventory/data/datasources/product_api.dart';
// import '../../features/inventory/domain/usecases/get_products.dart';
// import '../../features/inventory/domain/usecases/change_status_product.dart';
import '../../features/inventory/presentation/controllers/product_controller.dart';

class InventoryBinding extends Bindings {
  @override
  void dependencies() {
    // Pastikan ProductApi tersedia\
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
    Get.lazyPut<ProductApi>(() => ProductApi(Get.find<Dio>()));

    // Pastikan Repo tersedia
    Get.lazyPut<ProductRepository>(
      () => ApiProductRepository(Get.find<ProductApi>()),
    );

    // Usecases
    Get.lazyPut(() => GetProducts(Get.find<ProductRepository>()));
    Get.lazyPut(() => CreateProduct(Get.find<ProductRepository>()));

    // Controller
    Get.lazyPut(
      () => ProductController.withUseCase(
        Get.find<ProductRepository>(),
        Get.find<GetProducts>(),
        Get.find<CreateProduct>(),
      ),
    );
  }
}
