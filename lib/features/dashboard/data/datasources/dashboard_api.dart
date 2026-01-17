import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';

class DashboardApiDashboard {
  final Dio _dio;
  DashboardApiDashboard(this._dio);

  Future<List<dynamic>> getTopProducts({
    required String startDate,
    required String endDate,
    int? take,
    String? orderBy,
  }) async {
    try {
      final response = await _dio.get(
        "/reports/top-products",
        queryParameters: {
          "startDate": startDate,
          "endDate": endDate,
          "limit": take,
          "order": orderBy,
        },
      );

      print("DEBUG: Response get top products ${response.data}");

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Unexpected response format: ${response.data}");
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }
      print("DEBUG: Dio error tes $e");
      throw ApiFailure(message, statusCode: status);
    } catch (e) {
      print("DEBUG: Dio error tes $e");
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<dynamic> getRevenueToday() async {
    try {
      final response = await _dio.get("/reports/revenue/today");
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Unexpected response format: ${response.data}");
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }
      print("DEBUG: Dio error tes $e");
      throw ApiFailure(message, statusCode: status);
    } catch (e) {
      print("DEBUG: Dio error tes $e");
      throw ApiFailure('Gagal terhubung ke server');
    }
  }
}
