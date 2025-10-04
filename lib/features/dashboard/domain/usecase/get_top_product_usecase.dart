import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/repositories/product_repository.dart';

class GetTopProductUsecase {
  final ProductRepositoryDashboard productRepository;

  GetTopProductUsecase(this.productRepository);

  Future<List<Product>> call({
    required String startDate,
    required String endDate,
    int take = 10,
    String orderBy = "desc",
  }) async {
    final products = await productRepository.getTopProducts(
      startDate: startDate,
      endDate: endDate,
      take: take,
      orderBy: orderBy,
    );
    products.sort((a, b) => b.quantity.compareTo(a.quantity));
    return products.take(take).toList();
  }
}
