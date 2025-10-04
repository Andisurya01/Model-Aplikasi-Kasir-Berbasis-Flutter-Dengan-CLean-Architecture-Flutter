import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

class GetTotalRevenue {
  final ReportRepository repository;

  GetTotalRevenue(this.repository);

  Future<ReportEntity> call(String? startDate, String? endDate) {
    return repository.getTotalRevenue(startDate, endDate);
  }
}