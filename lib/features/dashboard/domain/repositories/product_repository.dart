import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';

abstract class ProductRepositoryDashboard {
  Future<List<Product>> getTopProducts({
    required String startDate,
    required String endDate,
    int take = 10,
    String orderBy = "desc",
  });
  Future<DashboardRevenue> getRevenueToday();
}