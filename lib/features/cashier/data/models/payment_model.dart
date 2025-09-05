class PaymentModel {
  final String? redirectUrl;
  final String? paymentType;
  final String? midtransOrderId;
  final String? transactionStatus;
  final String? transactionTime;
  final String? issuer;
  final String? transactionId;
  final int? change;
  final int? amountPaid;
  final String? updatedAt;

  PaymentModel({
    this.redirectUrl,
    this.paymentType,
    this.midtransOrderId,
    this.transactionStatus,
    this.transactionTime,
    this.issuer,
    this.transactionId,
    this.change,
    this.amountPaid,
    this.updatedAt,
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
    );
  }
}
