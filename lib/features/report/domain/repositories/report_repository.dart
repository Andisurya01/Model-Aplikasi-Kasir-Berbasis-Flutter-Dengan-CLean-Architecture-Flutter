import 'package:project_skripsi/features/report/domain/entities/reports.dart';

abstract class ReportRepository {
  Future<ReportEntity> getCashRevenue(String? startDate, String? endDate);
  Future<ReportEntity> getNonCashRevenue(String? startDate, String? endDate);
  Future<List<ReportEntity>> getTopProductsByRevenue({
    required String startDate,
    required String endDate,
    int? take,
    int? skip,
  });
  Future<List<ReportEntity>> getBestSellerProducts({
    required String startDate,
    required String endDate,
    int? take,
  });
  Future<List<ReportEntity>> getSlowMovingProducts({
    required String startDate,
    required String endDate,
    int? take,
  });
  Future<List<ReportEntity>> getSummaryRevenue({
    required String startDate,
    required String endDate,
  });
  Future<ReportEntity> getTotalRevenue(String? startDate, String? endDate);
}