import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

class GetTopProductsByRevenue {
  final ReportRepository repository;
  GetTopProductsByRevenue(this.repository);

  Future<List<ReportEntity>> call({
    required String startDate,
    required String endDate,
    int? take,
    int? skip,
  }) {
    return repository.getTopProductsByRevenue(
      startDate: startDate,
      endDate: endDate,
      take: take,
      skip: skip,
    );
  }
}
