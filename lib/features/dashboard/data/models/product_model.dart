import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.quantity,
    super.total
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['productId'],
      name: json['product']?['name'],
      quantity: json['_sum']?['quantity'],
      total: json['_sum']?['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'quantity': quantity};
  }
}
