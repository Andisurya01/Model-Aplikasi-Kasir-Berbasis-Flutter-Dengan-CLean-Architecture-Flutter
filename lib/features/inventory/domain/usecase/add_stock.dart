import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';

class AddStockUseCase {
  AddStockUseCase(this.repository);
  final ProductRepositoryInventory repository;

  Future<InventoryProduct> call(String id, int quantityToAdd) async {
    return await repository.addStock(id, quantityToAdd);
  }
}
