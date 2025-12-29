import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsByCategoryAndSearchInventory {
  GetProductsByCategoryAndSearchInventory(this.repository);
  final ProductRepositoryInventory repository;

  Future<List<InventoryProduct>> call(String category, String searchQuery) {
    return repository.getProductsByCategoryAndSearchInventory(category, searchQuery);
  }
}
