import 'dart:io';
import '../models/product.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_api.dart';

class ApiProductRepositoryInventory implements ProductRepositoryInventory {
  ApiProductRepositoryInventory(this.api);
  final ProductApiInventory api;

  @override
  Future<List<InventoryProduct>> getProducts() async {
    final list = await api.getProducts();
    return list
        .map(
          (json) =>
              InventoryProductModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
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
    final model = InventoryProductModel(
      id: '',
      name: name,
      description: description,
      categoryId: categoryId,
      price: price,
      stock: stock,
      isActive: false,
      imageFile: imageFile,
    );
    print(
      'repo ${{name, description, categoryId, price, stock, imageFile}}',
    );

    final data = await api.createProduct(model);
    return InventoryProduct(id: data.id, statusCode: data.statusCode);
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
      stock: product.stock,
      imageFile: product.imageFile,
    );

    final data = await api.updateProduct(model);
    return InventoryProduct(id: data.id, statusCode: data.statusCode);
  }

  @override
  Future<InventoryProduct> getProductById(String id) async {
    final response = await api.getProductById(id);
    return InventoryProductModel.fromJson(response);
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
    return list
        .map(
          (json) =>
              InventoryProductModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }
}
