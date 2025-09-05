import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';

class GetProductByIdUsecase {
  GetProductByIdUsecase(this.repository);
  final ProductRepositoryInventory repository;

  Future<InventoryProduct> call(String id) async {
    return await repository.getProductById(id);
  }
}