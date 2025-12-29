import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

class GetCashRevenue {
  GetCashRevenue(this.repository);
  final ReportRepository repository;

  Future<ReportEntity> call(String? startDate, String? endDate) {
    return repository.getCashRevenue(startDate, endDate);
  }
}