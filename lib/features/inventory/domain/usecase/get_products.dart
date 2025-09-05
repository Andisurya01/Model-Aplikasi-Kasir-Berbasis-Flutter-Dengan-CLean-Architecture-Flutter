import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsAtInventory {
  final ProductRepositoryInventory repository;
  GetProductsAtInventory(this.repository);

  Future<List<InventoryProduct>> call() {
    return repository.getProducts();
  }
}
