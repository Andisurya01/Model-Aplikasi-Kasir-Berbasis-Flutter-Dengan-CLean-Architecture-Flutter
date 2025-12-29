import '../entities/product.dart';
import '../repositories/product_repository.dart';

class ChangeStatusActive {
  ChangeStatusActive(this.repository);
  final ProductRepositoryInventory repository;

  Future<InventoryProduct> call(String id) async {
    return await repository.changeStatus(id);
  }
}
