import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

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
