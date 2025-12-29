import '../../entities/reports.dart';
import '../../repositories/report_repository.dart';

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
