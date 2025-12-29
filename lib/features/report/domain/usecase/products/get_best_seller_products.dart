import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

class GetBestSellerProducts {
  final ReportRepository repository;
  GetBestSellerProducts(this.repository);
  
  Future<List<ReportEntity>> call({
    required String startDate,
    required String endDate,
    int? take,
  }) {
    return repository.getBestSellerProducts(
      startDate: startDate,
      endDate: endDate,
      take: take,
    );
  }
}