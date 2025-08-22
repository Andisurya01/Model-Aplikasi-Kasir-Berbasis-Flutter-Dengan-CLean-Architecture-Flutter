import '../entities/product.dart';
import '../repositories/product_repository.dart';

class CreateProduct {
  final ProductRepository repository;
  CreateProduct(this.repository);

  Future<Product> call({
    required String name,
    required String description,
    required String categoryId,
    required int price,
    required int stock,
    String? imagePath,
  }) {
    return repository.createProduct(
      name: name,
      description: description,
      categoryId: categoryId,
      price: price,
      stock: stock,
      imagePath: imagePath,
    );
  }
}
