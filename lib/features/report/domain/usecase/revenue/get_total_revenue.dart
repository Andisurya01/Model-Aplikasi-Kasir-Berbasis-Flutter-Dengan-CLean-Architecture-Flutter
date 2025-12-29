import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

class GetTotalRevenue {
  final ReportRepository repository;

  GetTotalRevenue(this.repository);

  Future<ReportEntity> call(String? startDate, String? endDate) {
    return repository.getTotalRevenue(startDate, endDate);
  }
}