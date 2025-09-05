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
}
