import '../entities/product.dart';
import '../entities/revenue.dart';

abstract class ProductRepositoryDashboard {
  Future<List<Product>> getTopProducts({
    required String startDate,
    required String endDate,
    int take,
    String orderBy,
  });
  Future<DashboardRevenue> getRevenueToday();
}