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

  factory ProductModel.fromJsonTopProduct(Map<String, dynamic> json) {
    return ProductModel(
      id: json['product_id'],
      name: json['product_name'],
      quantity: json['total_qty_sold'],
      total: json['total_revenue'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'quantity': quantity};
  }
}
