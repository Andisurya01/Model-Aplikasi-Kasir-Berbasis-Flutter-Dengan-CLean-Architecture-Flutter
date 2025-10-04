import 'package:project_skripsi/features/dashboard/data/datasources/dashboard_api.dart';
import 'package:project_skripsi/features/dashboard/data/models/product_model.dart';
import 'package:project_skripsi/features/dashboard/data/models/revenue_model.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';
import 'package:project_skripsi/features/dashboard/domain/repositories/product_repository.dart';

class ApiProductRepositoryDashboard implements ProductRepositoryDashboard {
  ApiProductRepositoryDashboard(this.productApi);
  final DashboardApiDashboard productApi;

  @override
  Future<List<Product>> getTopProducts({
    required String startDate,
    required String endDate,
    int take = 10,
    String orderBy = "desc",
  }) async {
    final response = await productApi.getTopProducts(
      startDate: startDate,
      endDate: endDate,
      take: take,
      orderBy: orderBy,
    );
    return response.map((json) => ProductModel.fromJsonTopProduct(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<DashboardRevenue> getRevenueToday() async {
    final response = await productApi.getRevenueToday();
    return DashboardRevenueModel.fromJson(response);
  }
}