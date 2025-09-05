import 'dart:io';

import 'package:project_skripsi/features/inventory/data/models/product.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_api.dart';

class ApiProductRepositoryInventory implements ProductRepositoryInventory {
  ApiProductRepositoryInventory(this.api);
  final ProductApiInventory api;

  InventoryProduct _map(Map<String, dynamic> j) => InventoryProduct(
    id: j['id'] as String,
    name: j['name'] as String,
    description: j['description'] as String,
    categoryId: j['categoryId'] as String,
    imageUrl: j['image'] as String?,
    price: (j['price'] as num).toInt(),
    stock: (j['stock'] as num).toInt(),
    isActive: j['isActive'] as bool,
    createdAt: j['createdAt'] != null ? DateTime.parse(j['createdAt']) : null,
    updatedAt: j['updatedAt'] != null ? DateTime.parse(j['updatedAt']) : null,
  );

  @override
  Future<List<InventoryProduct>> getProducts() async {
    final list = await api.getProducts();
    return list.map((e) => _map(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<InventoryProduct> createProduct({
    String? name,
    String? description,
    String? categoryId,
    int? price,
    int? stock,
    File? imageFile,
  }) async {
    final data = await api.createProduct({
      'name': name,
      'description': description,
      'categoryId': categoryId,
      'price': price,
      'stock': stock,
    }, imageFile: imageFile);
    return _map(data);
  }

  @override
  Future<InventoryProductModel> changeStatus(String id) async {
    return await api.changeStatus(id);
  }

  @override
  Future<InventoryProduct> updateProduct(InventoryProduct product) async {
    final model = InventoryProductModel(
      id: product.id,
      name: product.name,
      description: product.description,
      categoryId: product.categoryId,
      price: product.price,
      stock: product.stock
    );

    final data = await api.updateProduct(model);
    return InventoryProduct(
      id: data.id,
      statusCode: data.statusCode,
    );
  }

  @override
  Future<InventoryProduct> getProductById(String id) async {
    return await api.getProductById(id);
  }

  @override
  Future<InventoryProductModel> addStock(String id, int quantityToAdd) async {
    return await api.addStock(id, quantityToAdd);
  }

  @override
  Future<List<InventoryProduct>> getProductsByCategoryAndSearchInventory(
    String category,
    String searchQuery,
  ) async {
    final list = await api.getProductsByCategoryAndSearchInventory(
      category,
      searchQuery,
    );
    print("DEBUG: Retrieved ${list.length} products from API");
    return list.map((m) => m.toEntity()).toList();

  }
}
