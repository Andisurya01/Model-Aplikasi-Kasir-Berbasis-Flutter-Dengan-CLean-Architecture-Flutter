import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/features/cashier/data/datasources/category_api.dart';
import 'package:project_skripsi/features/cashier/data/datasources/product_api.dart';
import 'package:project_skripsi/features/cashier/data/datasources/transaction_api.dart';
import 'package:project_skripsi/features/cashier/data/repositories/api_category_repository.dart';
import 'package:project_skripsi/features/cashier/data/repositories/api_product_repository.dart';
import 'package:project_skripsi/features/cashier/data/repositories/api_transaction_repository.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_cash_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_categories.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_pending_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_products.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_products_by_category_and_search.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/cashier_product_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';

class CashierBinding extends Bindings {
  @override
  void dependencies() {
    // Pastikan ProductApi tersedia\
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
    Get.lazyPut<ProductApi>(() => ProductApi(Get.find<Dio>()), fenix: true);
    Get.lazyPut<CategoryApiCashier>(
      () => CategoryApiCashier(Get.find<Dio>()),
      fenix: true,
    );
    Get.lazyPut<TransactionApi>(
      () => TransactionApi(Get.find<Dio>(), Get.find<LocalStorageService>()),
      fenix: true,
    );

    // Pastikan Repo tersedia
    Get.lazyPut<ProductRepository>(
      () => ApiProductRepository(Get.find<ProductApi>()),
      fenix: true,
    );
    Get.lazyPut<CategoryRepositoryCashier>(
      () => ApiCategoryRepositoryCashier(Get.find<CategoryApiCashier>()),
      fenix: true,
    );
    Get.lazyPut<TransactionRepository>(
      () => ApiTransactionRepository(Get.find<TransactionApi>()),
      fenix: true,
    );

    // Usecases
    Get.lazyPut(() => GetProducts(Get.find<ProductRepository>()), fenix: true);
    Get.lazyPut(
      () => CreateTransaction(Get.find<TransactionRepository>()),
      fenix: true,
    );
    Get.lazyPut(
      () => CreateCashTransaction(Get.find<TransactionRepository>()),
      fenix: true,
    );
    Get.lazyPut(
      () => GetTransactionById(Get.find<TransactionRepository>()),
      fenix: true,
    );
    Get.lazyPut(
      () => GetCategoriesCashier(Get.find<CategoryRepositoryCashier>()),
      fenix: true,
    );
    Get.lazyPut(
      () =>
          CashierGetProductsByCategoryAndSearch(Get.find<ProductRepository>()),
      fenix: true,
    );
    Get.lazyPut(
      () => GetPendingTransaction(Get.find<TransactionRepository>()),
      fenix: true,
    );

    // Controller
    Get.lazyPut(
      () => CashierProductController(
        Get.find<GetProducts>(),
        Get.find<GetCategoriesCashier>(),
        Get.find<CashierGetProductsByCategoryAndSearch>(),
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => TransactionController(
        Get.find<CreateTransaction>(),
        Get.find<GetTransactionById>(),
        Get.find<GetPendingTransaction>(),
        Get.find<CreateCashTransaction>(),
      ),
      fenix: true,
    );
  }
}
