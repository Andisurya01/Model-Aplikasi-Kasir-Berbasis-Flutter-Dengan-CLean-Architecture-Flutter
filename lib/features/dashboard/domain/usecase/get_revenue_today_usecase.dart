import '../entities/revenue.dart';
import '../repositories/product_repository.dart';

class GetRevenueTodayUsecase {
  final ProductRepositoryDashboard repository;

  GetRevenueTodayUsecase(this.repository);

  Future<DashboardRevenue> call() async {
    return await repository.getRevenueToday();
  }
}
