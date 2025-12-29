import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductByIdUsecase {
  GetProductByIdUsecase(this.repository);
  final ProductRepositoryInventory repository;

  Future<InventoryProduct> call(String id) async {
    return await repository.getProductById(id);
  }
}