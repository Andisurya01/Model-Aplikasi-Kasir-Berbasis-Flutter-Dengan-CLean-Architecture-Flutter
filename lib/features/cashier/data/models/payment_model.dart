class Payment {
  final String? redirectUrl;

  Payment({this.redirectUrl});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      redirectUrl: json['rawResponse']?['redirect_url'],
    );
  }

  Payment copyWith({String? redirectUrl}) {
    return Payment(
      redirectUrl: redirectUrl ?? this.redirectUrl,
    );
  }
}
