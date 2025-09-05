import 'dart:io';

import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';

class UpdateProduct {
  UpdateProduct(this.repository);

  ProductRepositoryInventory repository;

  Future<InventoryProduct> call({
    required String id,
    String? name,
    String? description,
    String? categoryId,
    int? price,
    File? imageFile,
  }) async {
    print("Usecase Update Product called $name $description $categoryId $price $imageFile");
    return await repository.updateProduct(
      InventoryProduct(
        id: id,
        name: name,
        description: description,
        categoryId: categoryId,
        price: price,
        imageFile: imageFile,
      ),
    );
  }
}
