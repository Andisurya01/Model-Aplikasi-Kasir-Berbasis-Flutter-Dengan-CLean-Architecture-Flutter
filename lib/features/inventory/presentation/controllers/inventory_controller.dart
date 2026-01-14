import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
import '../../domain/usecase/get_prodict_by_id_usecase.dart';
import '../../domain/usecase/get_products.dart';
import '../../domain/usecase/create_products.dart';
import '../../domain/usecase/get_products_by_category_and_search_inventory.dart';
import '../../domain/usecase/update_product.dart';
import '../../domain/entities/product.dart';

class InventoryController extends GetxController {
  InventoryController(
    this.getProducts,
    this.createProduct,
    this.getProductByIdUseCase,
    this.getProductsByCategoryAndSearch,
    this.fetchCategories,
    this.updateProduct,
  );

  final GetProductsAtInventory getProducts;
  final CreateProduct createProduct;
  final GetProductByIdUsecase getProductByIdUseCase;
  final GetProductsByCategoryAndSearchInventory getProductsByCategoryAndSearch;
  final GetCategories fetchCategories;
  final UpdateProduct updateProduct;

  // State
  final selectedCategory = "".obs;
  final categories = <CategoryEntity>[].obs;
  final products = <InventoryProduct>[].obs;
  final product = Rxn<InventoryProduct>();
  final isLoading = false.obs;
  final id = ''.obs;
  final searchInput = "".obs;
  final errorMessage = RxnString();

  // Form fields
  final nameCtrl = ''.obs;
  final descCtrl = ''.obs;
  final categoryIdCtrl = ''.obs;
  final priceCtrl = 0.obs;

  // Image
  final imagePath = <File>[].obs;
  var selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    print("InventoryController initialized");
    // fetch();
    fetchByCategoryAndSearch();
    getCategories();
    _initSocketListeners();
  }

  // 🔌 Setup listener socket
  void _initSocketListeners() {
    final socket = Get.find<SocketService>().socket;

    socket?.on("product stock added", (data) {
      print("📦 Socket event: product stock added → $data");
      fetch();
      getProductById(id.value);
    });

    socket?.on("product status changed", (data) {
      print("🔄 Socket event: product status changed → $data");
      fetch();
      getProductById(id.value);
    });

    socket?.on("product data updated", (data) {
      print("🔄 Socket event: product data updated → $data");
      fetch();
      getProductById(id.value);
    });
    socket?.on("product data posted", (data) {
      print("🔄 Socket event: product data posted → $data");
      fetch();
    });
  }

  void setInitialImage(String path) {
    selectedImage.value = File(path);
  }

  Future<void> fetch() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final response = await getProducts();
      print("DEBUG: response length = ${response.length}");
      print("Test Category ${response[0].name}");
      products.assignAll(response);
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
      final productList = await getProductsByCategoryAndSearch(
        selectedCategory.value,
        searchInput.value,
      );
      print("Category: ${productList[0].category}");
      print("Products fetched: ${productList.length}");
      products.assignAll(productList);
    } catch (e) {
      errorMessage.value = 'Gagal memuat produk';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
      print("Image selected: ${pickedFile.path}");
    } else {
      print("No image selected.");
    }
  }

  void clearImage() {
    selectedImage.value = null;
  }

  void selectCategory(String categoryId) {
    if (selectedCategory.value == categoryId) {
      selectedCategory.value = "";
      print("Category deselected : $categoryId");
    } else {
      selectedCategory.value = categoryId;
      print("Category selected : $categoryId");
    }
  }

  Future<void> submitCreate(String name, String description, int price) async {
    isLoading.value = true;
    try {
      print("Submitting create product... $name $description $price");
      final product = await createProduct(
        name: name,
        description: description,
        categoryId: selectedCategory.value,
        price: price,
        stock: 0,
        imageFile: selectedImage.value,
      );
      print("Product created: $product");
      products.add(product);
      Get.offNamed('/main');
      Get.snackbar('Sukses', 'Produk berhasil ditambahkan');
    } catch (e) {
      Get.snackbar('Error', 'Gagal membuat produk');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitUpdate() async {
    isLoading.value = true;
    try {
      print("Submitting update for product id=${id.value}");
      final payload = {
        "name": nameCtrl.value.isEmpty ? null : nameCtrl.value,
        "description": descCtrl.value.isEmpty ? null : descCtrl.value,
        "categoryId":
            selectedCategory.value.isEmpty ? null : selectedCategory.value,
        "price": priceCtrl.value == 0 ? null : priceCtrl.value,
        "imageFile": selectedImage.value,
      };
      print("Payload: $payload");

      final result = await updateProduct(
        id: id.value,
        name: nameCtrl.value.isEmpty ? null : nameCtrl.value,
        description: descCtrl.value.isEmpty ? null : descCtrl.value,
        categoryId:
            selectedCategory.value.isEmpty ? null : selectedCategory.value,
        price: priceCtrl.value == 0 ? null : priceCtrl.value.toInt(),
        imageFile: selectedImage.value,
      );

      print("✅ Product updated: ${result.id}, active=${result.isActive}");
      // Get.toNamed('/inventory/detail/${id}');
      Get.toNamed('/inventory}');
      Get.snackbar("Success", "Product updated!");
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
    } catch (e) {
      Get.defaultDialog(title: "Unexpected Error", middleText: e.toString());
    } finally {
      nameCtrl.value = "";
      descCtrl.value = "";
      priceCtrl.value = 0;
      selectedImage.value = null;
      categoryIdCtrl.value = "";
      isLoading.value = false;
    }
  }

  Future<void> getProductById(String id) async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final product = await getProductByIdUseCase(id);
      print("Product fetched: $product");
      this.product.value = product;
    } catch (e) {
      errorMessage.value = 'Gagal memuat produk';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getCategories() async {
    try {
      print("Fetching categories...");
      final response = await fetchCategories();
      categories.assignAll(response);
    } catch (e) {
      errorMessage.value = 'Gagal memuat kategori';
    }
  }
}
