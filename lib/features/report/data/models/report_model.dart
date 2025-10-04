import 'package:project_skripsi/features/report/domain/entities/reports.dart';

class ReportModel extends ReportEntity{
  ReportModel({
    super.totalRevenue,
    super.totalTransactions,
    super.totalQuantity,
    super.productName,
    super.period,
    super.status,
    super.date,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      totalRevenue: json["total_revenue"],
      totalTransactions: json["total_transactions"],
      totalQuantity: json["total_qty_sold"],
      productName: json["product_name"],
      period: json["period"],
      status: json["status"],
      date: json["date"] != null ? DateTime.parse(json["date"]) : null,
    );
  }

  factory ReportModel.fromJsonSummary(Map<String, dynamic> json) {
    return ReportModel(
      totalRevenue: json["total_revenue"],
      totalTransactions: json["total_transactions"],
      totalQuantity: json["total_qty_sold"],
      date: json["date"] != null ? DateTime.parse(json["date"]) : null,
    );
  }

  factory ReportModel.fromJsonTotal(Map<String, dynamic> json) {
    return ReportModel(
      totalRevenue: json["_sum"]["total"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "startDate": date?.toIso8601String(),
      "endDate": date?.toIso8601String(),
    };
  }
}