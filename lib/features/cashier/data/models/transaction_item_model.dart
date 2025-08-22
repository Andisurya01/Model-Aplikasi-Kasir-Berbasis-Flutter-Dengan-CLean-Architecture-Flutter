import '../../domain/entities/transaction_item.dart';

class TransactionItemModel extends TransactionItem {
  TransactionItemModel({
    required super.productId,
    required super.productName,
    required super.price,
    required super.quantity,
    super.image,
  });

  factory TransactionItemModel.fromJson(Map<String, dynamic> json) {
    return TransactionItemModel(
      productId: json['productId'] ?? "",
      productName: json['product']?['name'] ?? "",
      price: json['price'],
      quantity: json['quantity'],
      image: json['product']?['image'],
    );
  }
}
