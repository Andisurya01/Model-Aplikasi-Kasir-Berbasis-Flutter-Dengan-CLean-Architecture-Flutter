import '../entities/product.dart';
import '../repositories/product_repository.dart';

class AddStockUseCase {
  AddStockUseCase(this.repository);
  final ProductRepositoryInventory repository;

  Future<InventoryProduct> call(String id, int quantityToAdd) async {
    return await repository.addStock(id, quantityToAdd);
  }
}
