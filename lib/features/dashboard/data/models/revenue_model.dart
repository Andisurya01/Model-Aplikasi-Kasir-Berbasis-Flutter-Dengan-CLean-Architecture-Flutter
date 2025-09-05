import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';

class DashboardRevenueModel extends DashboardRevenue {
  DashboardRevenueModel({required super.total});

  factory DashboardRevenueModel.fromJson(Map<String, dynamic> json) {
    return DashboardRevenueModel(total: json['_sum']?['total'] ?? 0);
  }

  Map<String, dynamic> toJson() {
    return {'total': total};
  }
}
