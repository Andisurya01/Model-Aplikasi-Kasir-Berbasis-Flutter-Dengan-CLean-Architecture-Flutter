import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

class GetSlowMovingProducts {
  final ReportRepository repository;
  GetSlowMovingProducts(this.repository);

  Future<List<ReportEntity>> call({
    required String startDate,
    required String endDate,
    int? take,
  }) {
    return repository.getSlowMovingProducts(
      startDate: startDate,
      endDate: endDate,
      take: take,
    );
  }
}