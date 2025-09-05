import 'package:dio/dio.dart';
import 'package:project_skripsi/features/dashboard/data/models/revenue_model.dart';

class DashboardApiDashboard {
  final Dio _dio;
  DashboardApiDashboard(this._dio);

  Future<List<dynamic>> getTopProducts({
    required String startDate,
    required String endDate,
    int take = 10,
    String orderBy = "desc",
  }) async {
    try {
      print("DEBUG: Fetching top products from API ${_dio.options.baseUrl}");
      final response = await _dio.get(
        "/reports/top-products",
        queryParameters: {
          "startDate": startDate,
          "endDate": endDate,
          "take": take,
          "orderBy": orderBy,
        },
      );

      print("DEBUG: Dio response ${response.data}");

      // pastikan response.data berupa List
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Unexpected response format: ${response.data}");
      }
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }

  Future<dynamic> getRevenueToday() async {
    try {
      print("DEBUG: Fetching revenue today from API ${_dio.options.baseUrl}");
      final response = await _dio.get("/reports/revenue/today");
      print("DEBUG: Dio response ${response.data}");
      print("DEBUG: Dio status code ${response.statusCode}");
      if (response.statusCode == 200) {
        print("DEBUG: Successfully fetched revenue today");
        return response.data;
      } else {
        throw Exception("Unexpected response format: ${response.data}");
      }
    } catch (e) {
      print("DEBUG: Dio error tes $e");
      rethrow;
    }
  }
}
