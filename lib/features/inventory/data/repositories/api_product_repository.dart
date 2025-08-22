import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_api.dart';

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
  Future<Product> createProduct({
    required String name,
    required String description,
    required String categoryId,
    required int price,
    required int stock,
    String? imagePath,
  }) async {
    final data = await api.createProduct({
      'name': name,
      'description': description,
      'categoryId': categoryId,
      'price': price,
      'stock': stock,
    }, imagePath: imagePath);
    return _map(data);
  }

  @override
  Future<Product> changeStatus(String id) async =>
      _map(await api.changeStatus(id));

  @override
  Future<Product> updateProduct({
    required String id,
    String? name,
    String? description,
    String? categoryId,
    int? price,
    int? stock,
    String? imagePath,
  }) async {
    final payload = <String, dynamic>{
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (categoryId != null) 'categoryId': categoryId,
      if (price != null) 'price': price,
      if (stock != null) 'stock': stock,
    };
    final data = await api.updateProduct(id, payload, imagePath: imagePath);
    return _map(data);
  }
}
