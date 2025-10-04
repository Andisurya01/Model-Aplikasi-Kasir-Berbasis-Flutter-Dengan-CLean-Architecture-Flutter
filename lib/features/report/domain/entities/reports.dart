class ReportEntity {
  final int? totalRevenue;
  final int? totalTransactions;
  final int? totalQuantity;
  final String? productName;
  final String? period;
  final String? status;
  final DateTime? date;

  ReportEntity({
    this.totalRevenue,
    this.totalTransactions,
    this.totalQuantity,
    this.productName,
    this.period,
    this.status,
    this.date,
  });
}
