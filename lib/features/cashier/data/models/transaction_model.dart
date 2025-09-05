import 'package:project_skripsi/features/cashier/domain/entities/payment.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';

import '../../domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  TransactionModel({
    super.id,
    super.paymentType,
    super.discount,
    required super.items,
    super.payment,
    super.cashierName,
  });
  
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      paymentType: json['payment']?['paymentType'],
      discount: (json['discount'] ?? 0).toDouble(),
      cashierName: json['user']?['name'],
      items: (json['items'] as List<dynamic>)
          .map((e) => TransactionItem(
                productId: e['productId'],
                productName: e['product']?['name'] ?? "",
                price: e['price'],
                quantity: e['quantity'],
                image: e['product']?['image'],
              ))
          .toList(),
      payment: json['payment'] != null
          ? Payment.fromJson(json['payment'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "paymentType": paymentType,
      "discount": discount,
      "items": items
          .map((e) => {
                "productId": e.productId,
                "productName": e.productName,
                "price": e.price,
                "quantity": e.quantity,
              })
          .toList(),
    };
  }

  TransactionModel copyWith({
    String? id,
    String? paymentType,
    double? discount,
    List<TransactionItem>? items,
    Payment? payment,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      paymentType: paymentType ?? this.paymentType,
      discount: discount ?? this.discount,
      items: items ?? this.items,
      payment: payment ?? this.payment,
    );
  }
}
