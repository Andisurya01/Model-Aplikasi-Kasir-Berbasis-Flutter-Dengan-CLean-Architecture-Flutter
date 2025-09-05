import 'package:project_skripsi/features/cashier/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Product>> getProductsByCategoryAndSearch(String category, String searchQuery);
}
