import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';

class GetProductsByCategoryAndSearchInventory {
  GetProductsByCategoryAndSearchInventory(this.repository);
  final ProductRepositoryInventory repository;

  Future<List<InventoryProduct>> call(String category, String searchQuery) {
    return repository.getProductsByCategoryAndSearchInventory(category, searchQuery);
  }
}
