import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';
import 'package:project_skripsi/features/dashboard/domain/repositories/product_repository.dart';

class GetRevenueTodayUsecase {
  final ProductRepositoryDashboard repository;

  GetRevenueTodayUsecase(this.repository);

  Future<DashboardRevenue> call() async {
    return await repository.getRevenueToday();
  }
}
