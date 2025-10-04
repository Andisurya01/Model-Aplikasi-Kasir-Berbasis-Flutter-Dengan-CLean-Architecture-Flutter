import 'package:project_skripsi/features/cashier/domain/entities/payment.dart';

class PaymentModel extends Payment {
  PaymentModel({
    super.redirectUrl,
    super.paymentType,
    super.midtransOrderId,
    super.transactionStatus,
    super.transactionTime,
    super.issuer,
    super.transactionId,
    super.change,
    super.amountPaid,
    super.updatedAt,
    super.createdAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      transactionId: json['transactionId'],
      redirectUrl: json['rawResponse']?['redirect_url'],
      paymentType: json['paymentType'],
      midtransOrderId: json['midtransOrderId'],
      transactionStatus: json['transactionStatus'],
      transactionTime: json['transactionTime'],
      issuer: json['rawResponse']?['payment_type'],
      change: json['change'],
      amountPaid: json['amountPaid'],
      updatedAt: json['updatedAt'],
      createdAt: json['createdAt'],
    );
  }

  PaymentModel copyWith({
    String? redirectUrl,
    String? paymentType,
    String? midtransOrderId,
    String? transactionStatus,
    String? transactionTime,
    String? issuer,
    String? transactionId,
    int? change,
    int? amountPaid,
    String? updatedAt,
    String? createdAt,
  }) {
    return PaymentModel(
      redirectUrl: redirectUrl ?? this.redirectUrl,
      paymentType: paymentType ?? this.paymentType,
      midtransOrderId: midtransOrderId ?? this.midtransOrderId,
      transactionStatus: transactionStatus ?? this.transactionStatus,
      transactionTime: transactionTime ?? this.transactionTime,
      issuer: issuer ?? this.issuer,
      transactionId: transactionId ?? this.transactionId,
      change: change ?? this.change,
      amountPaid: amountPaid ?? this.amountPaid,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
