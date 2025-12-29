import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

class GetNonCashRevenue {
  GetNonCashRevenue(this.repository);
  final ReportRepository repository;

  Future<ReportEntity> call(String? startDate, String? endDate) {
    return repository.getNonCashRevenue(startDate, endDate);
  }
}