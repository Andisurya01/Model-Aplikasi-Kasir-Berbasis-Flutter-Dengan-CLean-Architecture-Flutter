import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/cashier/data/datasources/product_api.dart';
import 'package:project_skripsi/features/cashier/data/datasources/transaction_api.dart';
import 'package:project_skripsi/features/cashier/data/repositories/api_product_repository.dart';
import 'package:project_skripsi/features/cashier/data/repositories/api_transaction_repository.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_products.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/cashier_product_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';

class CashierBinding extends Bindings {
  @override
  void dependencies() {
    // Pastikan ProductApi tersedia\
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
    Get.lazyPut<ProductApi>(() => ProductApi(Get.find<Dio>()));
    Get.lazyPut<TransactionApi>(() => TransactionApi(Get.find<Dio>()));

    // Pastikan Repo tersedia
    Get.lazyPut<ProductRepository>(
      () => ApiProductRepository(Get.find<ProductApi>()),
    );
    Get.lazyPut<TransactionRepository>(
      () => ApiTransactionRepository(Get.find<TransactionApi>()),
    );

    // Usecases
    Get.lazyPut(() => GetProducts(Get.find<ProductRepository>()));
    Get.lazyPut(() => CreateTransaction(Get.find<TransactionRepository>()));
    Get.lazyPut(() => GetTransactionByid(Get.find<TransactionRepository>()));

    // Controller
    Get.lazyPut(
      () => CashierProductController.withUseCase(
        Get.find<ProductRepository>(),
        Get.find<GetProducts>(),
      ),
    );

    Get.lazyPut(
      () => TransactionController(
        Get.find<CreateTransaction>(),
        Get.find<GetTransactionByid>(),
      ),
    );
  }
}
