import 'dart:io';
import 'package:project_skripsi/features/inventory/domain/entities/product.dart';

abstract class ProductRepositoryInventory {
  Future<List<InventoryProduct>> getProducts();
  Future<InventoryProduct> createProduct({
    required String name,
    required String description,
    required String categoryId,
    required int price,
    required int stock,
    File? imageFile,
  });
  Future<InventoryProduct> changeStatus(String id);
  Future<InventoryProduct> updateProduct(InventoryProduct product);
  Future<InventoryProduct> getProductById(String id);
  Future<InventoryProduct> addStock(String id, int quantityToAdd);
  Future<List<InventoryProduct>> getProductsByCategoryAndSearchInventory(String category, String searchQuery);

}
