import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

class GetNonCashRevenue {
  GetNonCashRevenue(this.repository);
  final ReportRepository repository;

  Future<ReportEntity> call(String? startDate, String? endDate) {
    return repository.getNonCashRevenue(startDate, endDate);
  }
}