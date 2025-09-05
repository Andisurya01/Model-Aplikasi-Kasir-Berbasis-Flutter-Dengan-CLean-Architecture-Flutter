class Payment {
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

  Payment({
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

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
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

  Payment copyWith({
    String? transactionId,
    String? redirectUrl,
    String? paymentType,
    String? midtransOrderId,
    String? transactionStatus,
    String? transactionTime,
    String? issuer,
    String? updatedAt,
    int? change,
    int? amountPaid,
  }) {
    return Payment(
      transactionId: transactionId ?? this.transactionId,
      redirectUrl: redirectUrl ?? this.redirectUrl,
      paymentType: paymentType,
      midtransOrderId: midtransOrderId,
      transactionStatus: transactionStatus ?? this.transactionStatus,
      transactionTime: transactionTime ?? this.transactionTime,
      issuer: issuer ?? this.issuer,
      change: change,
      amountPaid: amountPaid ?? this.amountPaid,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
