import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/feedback.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/add_stock.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/change_status_active.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecase/get_prodict_by_id_usecase.dart';

class DetailProductController extends GetxController {
  DetailProductController(
    this.getProductByIdUseCase,
    this.addStockUseCase,
    this.changeStatusActiveUseCase,
  );

  final GetProductByIdUsecase getProductByIdUseCase;
  final AddStockUseCase addStockUseCase;
  final ChangeStatusActive changeStatusActiveUseCase;

  final product = Rxn<InventoryProduct>();
  final isLoading = false.obs;
  final isActive = false.obs;
  final isModalStock = false.obs;
  final stockInput = 0.obs;
  final errorMessage = RxnString();

  @override
  void onReady() {
    super.onReady();
    final id = Get.parameters['id']; // ambil dari route
    if (id != null) {
      fetchProduct(id);
    }
  }

  @override
  void onInit() {
    super.onInit();
    print("InventoryController initialized");
    // fetch();
    _initSocketListeners();
  }

  void _initSocketListeners() {
    final socket = Get.find<SocketService>().socket;

    socket?.on("product data updated", (data) {
      print("🔄 Socket event: product data updated → $data");
      fetchProduct(data['id']);
    });
  }

  Future<void> fetchProduct(String id) async {
    isLoading.value = true;
    try {
      final result = await getProductByIdUseCase(id);
      product.value = result;
      isActive.value = result.isActive ?? false;
    } catch (e) {
      errorMessage.value = "Gagal memuat produk";
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addStock(String id, int quantity) async {
    isLoading.value = true;
    try {
      final result = await addStockUseCase(id, quantity);
      product.value = result;
      if (result.statusCode == 200) {
        fetchProduct(id);
      }
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
    } catch (e) {
      AppFeedback.showDialog(title: "Unexpected Error", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changeStatus(String id) async {
    isLoading.value = true;
    print("Changing status for product ID: $id");
    try {
      final result = await changeStatusActiveUseCase(id);
      product.value = result;
      print("Product status changed: ${result.isActive}");
      isActive.value = result.isActive ?? false;
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
    } catch (e) {
      isActive.toggle();
      AppFeedback.showDialog(title: "Unexpected Error", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
