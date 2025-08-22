import 'package:project_skripsi/features/inventory/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<Product> createProduct({
    required String name,
    required String description,
    required String categoryId,
    required int price,
    required int stock,
    String? imagePath,
  });
  Future<Product> changeStatus(String id);
  Future<Product> updateProduct({
    required String id,
    String? name,
    String? description,
    String? categoryId,
    int? price,
    int? stock,
    String? imagePath,
  });
}
