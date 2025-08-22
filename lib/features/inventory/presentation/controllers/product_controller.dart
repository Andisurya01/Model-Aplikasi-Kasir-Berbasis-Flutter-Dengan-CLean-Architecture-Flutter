import 'package:get/get.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecase/create_products.dart';

class ProductController extends GetxController {
  // ProductController(this._repo)
  //   : createProduct = CreateProduct(_repo);
  ProductController.withUseCase(
    this._repo,
    this.getProducts,
    this.createProduct,
  );

  final GetProducts getProducts;
  final ProductRepository _repo;
  final CreateProduct createProduct;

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

  Future<void> submitCreate() async {
    isLoading.value = true;
    try {
      final product = await createProduct(
        name: nameCtrl.value,
        description: descCtrl.value,
        categoryId: categoryIdCtrl.value,
        price: int.tryParse(priceCtrl.value) ?? 0,
        stock: int.tryParse(stockCtrl.value) ?? 0,
        imagePath: imagePath.value,
      );

      products.add(product);
      Get.back(); // tutup form setelah sukses
      Get.snackbar('Sukses', 'Produk berhasil ditambahkan');
    } catch (e) {
      Get.snackbar('Error', 'Gagal membuat produk');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleStatus(String id) async {
    try {
      final updated = await _repo.changeStatus(id);
      final idx = products.indexWhere((p) => p.id == id);
      if (idx != -1) products[idx] = updated;
    } catch (_) {}
  }
}
