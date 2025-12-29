import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

class GetSummaryRevenue {
  final ReportRepository repository;

  GetSummaryRevenue(this.repository);

  Future<List<ReportEntity>> call(String startDate, String endDate)  {
    return repository.getSummaryRevenue(
      startDate: startDate,
      endDate: endDate,
    );
  }
}
