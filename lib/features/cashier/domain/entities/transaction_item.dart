class TransactionItem {
  final String productId;
  final String productName;
  final int price;
  final int quantity;
  final String? image;

  TransactionItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.image,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      productId: json['productId'] ?? "",
      productName: json['product']?['name'] ?? "",
      price: json['price'] ?? 0,
      quantity: json['quantity'] ?? 0,
      image: json['product']?['image'], // boleh null
    );
  }
}
