// transaction.dart
import 'transaction_item.dart';
import 'payment.dart';

class Transaction {
  final String? id;
  final String paymentType;
  final double discount;
  final List<TransactionItem> items;
  final Payment? payment;

  Transaction({
    this.id,
    required this.paymentType,
    required this.discount,
    required this.items,
    this.payment,
  });
}

