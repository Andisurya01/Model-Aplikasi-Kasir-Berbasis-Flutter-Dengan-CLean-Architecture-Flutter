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
  final String? status;
  final int? totalData;
  final int? amountPaid;
  final int? total;
  Transaction({
    this.id,
    this.paymentType,
    this.discount,
    required this.items,
    this.payment,
    this.status,
    this.cashierName,
    this.totalData,
    this.amountPaid,
    this.total
  });
}

