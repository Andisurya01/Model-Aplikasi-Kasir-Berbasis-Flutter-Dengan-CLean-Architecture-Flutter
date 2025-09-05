import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/features/inventory/data/datasources/category_api.dart';
import 'package:project_skripsi/features/inventory/data/repositories/api_category.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/category_repository.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/add_stock.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/change_status_active.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/create_products.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_categories.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_prodict_by_id_usecase.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products_by_category_and_search_inventory.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/update_product.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/detail_product_inventory_controller.dart';
import '../../features/inventory/data/repositories/api_product_repository.dart';
import '../../features/inventory/data/datasources/product_api.dart';
// import '../../features/inventory/domain/usecases/get_products.dart';
// import '../../features/inventory/domain/usecases/change_status_product.dart';
import '../../features/inventory/presentation/controllers/inventory_controller.dart';

class InventoryBinding extends Bindings {
  @override
  void dependencies() {
    // Pastikan ProductApi tersedia\
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
    Get.lazyPut<ProductApiInventory>(
      () => ProductApiInventory(Get.find<Dio>()),
    );
    Get.lazyPut<CategoryApiInventory>(
      () => CategoryApiInventory(Get.find<Dio>()),
    );

    // Pastikan Repo tersedia
    Get.lazyPut<ProductRepositoryInventory>(
      () => ApiProductRepositoryInventory(Get.find<ProductApiInventory>()),
    );
    Get.lazyPut<CategoryRepositoryInventory>(
      () => ApiCategoryRepositoryInventory(Get.find<CategoryApiInventory>()),
    );

    Get.lazyPut(() => SocketService());

    // Usecases
    Get.lazyPut(
      () => GetProductsAtInventory(Get.find<ProductRepositoryInventory>()),
    );
    Get.lazyPut(() => CreateProduct(Get.find<ProductRepositoryInventory>()));
    Get.lazyPut(
      () => GetProductByIdUsecase(Get.find<ProductRepositoryInventory>()),
    );
    Get.lazyPut(() => AddStockUseCase(Get.find<ProductRepositoryInventory>()));
    Get.lazyPut(
      () => ChangeStatusActive(Get.find<ProductRepositoryInventory>()),
      fenix: true,
    );
    Get.lazyPut(
      () => GetProductsByCategoryAndSearchInventory(
        Get.find<ProductRepositoryInventory>(),
      ),
    );
    Get.lazyPut(
      () => GetCategoriesInventory(Get.find<CategoryRepositoryInventory>()),
    );
    Get.lazyPut(
      () => UpdateProduct(Get.find<ProductRepositoryInventory>()),
    );

    // Controller
    Get.lazyPut(
      () => InventoryController(
        Get.find<GetProductsAtInventory>(),
        Get.find<CreateProduct>(),
        Get.find<GetProductByIdUsecase>(),
        Get.find<GetProductsByCategoryAndSearchInventory>(),
        Get.find<GetCategoriesInventory>(),
        Get.find<UpdateProduct>(),
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => DetailProductController(
        Get.find<GetProductByIdUsecase>(),
        Get.find<AddStockUseCase>(),
        Get.find<ChangeStatusActive>(),
      ),
      fenix: true,
    );
  }
}
