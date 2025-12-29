import '../entities/product.dart';
import '../repositories/product_repository.dart';

class CashierGetProductsByCategoryAndSearch {
  CashierGetProductsByCategoryAndSearch(this._repository);
  final ProductRepository _repository;

  Future<List<Product>> call(String category, String searchQuery) {
    return _repository.getProductsByCategoryAndSearch(category, searchQuery);
  }
}