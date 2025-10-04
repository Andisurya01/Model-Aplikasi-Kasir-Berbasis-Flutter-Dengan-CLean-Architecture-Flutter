import 'package:project_skripsi/features/report/data/datasources/report_api.dart';
import 'package:project_skripsi/features/report/data/models/report_model.dart';
import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';

class ApiReportRepository implements ReportRepository{
  ApiReportRepository(this.api);
  final ReportApi api;

  @override
  Future<ReportEntity> getCashRevenue(String? startDate, String? endDate) async {
    final data = await api.getCashRevenue(startDate, endDate);
    return ReportModel.fromJson(data);
  }
  @override
  Future<ReportEntity> getNonCashRevenue(String? startDate, String? endDate) async {
    final data = await api.getNonCashRevenue(startDate, endDate);
    return ReportModel.fromJson(data);
  }

  @override
  Future<List<ReportEntity>> getTopProductsByRevenue({
    required String startDate,
    required String endDate,
    int? take,
    int? skip,
  }) async {
    final response = await api.getTopProductsByRevenue(
      startDate: startDate,
      endDate: endDate,
      take: take,
      skip: skip,
    );
    return response.map((json) => ReportModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<ReportEntity>> getBestSellerProducts({
    required String startDate,
    required String endDate,
    int? take,
  }) async {
    final response = await api.getTopProductsBestSeller(
      startDate: startDate,
      endDate: endDate,
      take: take,
    );
    return response.map((json) => ReportModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<ReportEntity>> getSlowMovingProducts({
    required String startDate,
    required String endDate,
    int? take,
  }) async {
    final response = await api.getSlowMovingProducts(
      startDate: startDate,
      endDate: endDate,
      take: take,
    );
    return response.map((json) => ReportModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<ReportEntity>> getSummaryRevenue({
    required String startDate,
    required String endDate,
  }) async {
    final response = await api.getSummaryRevenue(
      startDate: startDate,
      endDate: endDate,
    );
    return response.map((json) => ReportModel.fromJsonSummary(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<ReportEntity> getTotalRevenue(String? startDate, String? endDate) async {
    final data = await api.getTotalRevenue(startDate, endDate);
    return ReportModel.fromJsonTotal(data);
  }
}