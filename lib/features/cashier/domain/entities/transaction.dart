// transaction.dart
import 'transaction_item.dart';
import 'payment.dart';

class Transaction {
  final String? id;
  final String? paymentType;
  final double? discount;
  final List<TransactionItem> items;
  final Payment? payment;
  final String? cashierName;
  final int? totalData;
  Transaction({
    this.id,
    this.paymentType,
    this.discount,
    required this.items,
    this.payment,
    this.cashierName,
    this.totalData,
  });
}

