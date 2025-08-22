class Product {
  final String id;
  final String name;
  final String description;
  final String categoryId;
  final String? image; // nama file/path
  final int price;
  final int stock;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    this.image,
    required this.price,
    required this.stock,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });
}
