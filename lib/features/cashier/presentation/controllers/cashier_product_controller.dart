import 'package:get/get.dart';
import '../../domain/entities/category.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_by_category_and_search.dart';
class CashierProductController extends GetxController {
  CashierProductController(this.getProducts, this.fetchCategories, this.getProductsByCategoryAndSearch);

  final GetProducts getProducts;
  final GetCategoriesCashier fetchCategories;
  final CashierGetProductsByCategoryAndSearch getProductsByCategoryAndSearch;

  final products = <Product>[].obs;
  final categories = <Category>[].obs;
  final selectedCategory = "".obs;
  final isLoading = false.obs;

  final errorMessage = RxnString();

  final searchInput = "".obs;

  final nameCtrl = ''.obs;
  final descCtrl = ''.obs;
  final categoryIdCtrl = ''.obs;
  final priceCtrl = ''.obs;
  final stockCtrl = ''.obs;
  final imagePath = RxnString();

  @override
  void onInit() {
    super.onInit();
    // fetch();
    fetchByCategoryAndSearch();
    getCategories();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      products.assignAll(await getProducts());
    } catch (e) {
      errorMessage.value = 'Gagal memuat produk';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchByCategoryAndSearch() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      products.assignAll(await getProductsByCategoryAndSearch(selectedCategory.value, searchInput.value));
    } catch (e) {
      errorMessage.value = 'Gagal memuat produk';
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String categoryId) {
    if (selectedCategory.value == categoryId) {
      selectedCategory.value = "";
    } else {
      selectedCategory.value = categoryId;
    }
  }

  Future<void> getCategories() async {
    try {
      final response = await fetchCategories();
      categories.assignAll(response);
    } catch (e) {
      errorMessage.value = 'Gagal memuat kategori';
    }
  }
}
