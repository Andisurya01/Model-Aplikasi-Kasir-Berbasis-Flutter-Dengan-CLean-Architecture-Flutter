import 'package:project_skripsi/features/cashier/domain/entities/product.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/product_repository.dart';

class CashierGetProductsByCategoryAndSearch {
  CashierGetProductsByCategoryAndSearch(this._repository);
  final ProductRepository _repository;

  Future<List<Product>> call(String category, String searchQuery) {
    return _repository.getProductsByCategoryAndSearch(category, searchQuery);
  }
}