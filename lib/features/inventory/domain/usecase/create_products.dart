import 'dart:io';

import '../entities/product.dart';
import '../repositories/product_repository.dart';

class CreateProduct {
  final ProductRepositoryInventory repository;
  CreateProduct(this.repository);

  Future<InventoryProduct> call({
    required String name,
    required String description,
    required String categoryId,
    required int price,
    required int stock,
    File? imageFile,
  }) {
    return repository.createProduct(
      name: name,
      description: description,
      categoryId: categoryId,
      price: price,
      stock: stock,
      imageFile: imageFile,
    );
  }
}
