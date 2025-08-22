import 'package:get/get.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_products.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class CashierProductController extends GetxController {
  // ProductController(this._repo)
  //   : createProduct = CreateProduct(_repo);
  CashierProductController.withUseCase(
    this._repo,
    this.getProducts,
  );

  final GetProducts getProducts;
  final ProductRepository _repo;

  final products = <Product>[].obs;
  final isLoading = false.obs;

  final errorMessage = RxnString();

  final nameCtrl = ''.obs;
  final descCtrl = ''.obs;
  final categoryIdCtrl = ''.obs;
  final priceCtrl = ''.obs;
  final stockCtrl = ''.obs;
  final imagePath = RxnString();

  @override
  void onInit() {
    super.onInit();
    print("ProductController initialized");
    fetch();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      print("Fetching products... : ${products}");
      products.assignAll(await _repo.getProducts());
      print("Products fetched: ${products}");
    } catch (e) {
      errorMessage.value = 'Gagal memuat produk';
    } finally {
      isLoading.value = false;
    }
  }
}
