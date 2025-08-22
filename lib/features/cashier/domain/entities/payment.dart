class Payment {
  final String? redirectUrl;
  final String? paymentType;
  final String? midtransOrderId;

  Payment({this.redirectUrl, this.paymentType, this.midtransOrderId});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      redirectUrl: json['rawResponse']?['redirect_url'],
      paymentType: json['paymentType'],
      midtransOrderId: json['midtransOrderId'],
    );
  }

  Payment copyWith({String? redirectUrl}) {
    return Payment(
      redirectUrl: redirectUrl ?? this.redirectUrl,
      paymentType: paymentType,
      midtransOrderId: midtransOrderId,
    );
  }
}
