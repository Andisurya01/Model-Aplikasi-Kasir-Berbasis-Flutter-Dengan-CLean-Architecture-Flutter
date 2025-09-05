// import '../../domain/entities/product.dart';
// import '../../domain/repositories/product_repository.dart';
// import '../datasources/product_api.dart';
import 'package:project_skripsi/features/cashier/domain/entities/product.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/cashier/data/datasources/product_api.dart';

class ApiProductRepository implements ProductRepository {
  ApiProductRepository(this.api);
  final ProductApi api;

  Product _map(Map<String, dynamic> j) => Product(
    id: j['id'] as String,
    name: j['name'] as String,
    description: j['description'] as String,
    categoryId: j['categoryId'] as String,
    image: j['image'] as String?,
    price: (j['price'] as num).toInt(),
    stock: (j['stock'] as num).toInt(),
    isActive: j['isActive'] as bool,
    createdAt: j['createdAt'] != null ? DateTime.parse(j['createdAt']) : null,
    updatedAt: j['updatedAt'] != null ? DateTime.parse(j['updatedAt']) : null,
  );

  @override
  Future<List<Product>> getProducts() async {
    final list = await api.getProducts();
    return list.map((e) => _map(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<Product>> getProductsByCategoryAndSearch(String category, String searchQuery) async {
    final list = await api.getProductsByCategoryAndSearch(category, searchQuery);
    return list.map((e) => _map(e as Map<String, dynamic>)).toList();
  }
}
