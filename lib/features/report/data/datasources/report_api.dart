import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/report/data/models/report_model.dart';

class ReportApi {
  final Dio dio;
  ReportApi(this.dio);

  Future<ReportModel> productSummary() async {
    try {
      final response = await dio.get('/reports/product-summary');

      print("DEBUG: Product summary response $response");

      return ReportModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      // Ambil pesan dari body API kalau ada
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<dynamic> slowMovingProduct(String? startDate, String? endDate) async {
    try {
      final response = await dio.get(
        '/reports/slow-moving',
        queryParameters: {
          if (startDate != null) 'startDate': startDate,
          if (endDate != null) 'endDate': endDate,
        },
      );

      print("DEBUG: Slow moving product response $response");

      return ReportModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<dynamic> getCashRevenue(String? startDate, String? endDate) async {
    try {
      final response = await dio.get(
        '/reports/revenue/cash',
        queryParameters: {
          if (startDate != null) 'startDate': startDate,
          if (endDate != null) 'endDate': endDate,
        },
      );

      print("DEBUG: Cash revenue response $response");

      return response.data;
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<dynamic> getNonCashRevenue(String? startDate, String? endDate) async {
    try {
      final response = await dio.get(
        '/reports/revenue/non-cash',
        queryParameters: {
          if (startDate != null) 'startDate': startDate,
          if (endDate != null) 'endDate': endDate,
        },
      );

      print("DEBUG: Non-cash revenue response $response");

      return response.data;
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<List<dynamic>> getTopProductsByRevenue({
    required String startDate,
    required String endDate,
    int? take,
    int? skip,
  }) async {
    print(
      "DEBUG: Fetching top products by revenue for $startDate to $endDate, take: $take, skip: $skip",
    );
    try {
      final response = await dio.get(
        "/reports/top-products-by-revenue",
        queryParameters: {
          "startDate": startDate,
          "endDate": endDate,
          "limit": take,
          "skip": skip,
        },
      );

      if (response.statusCode == 200) {
        print("DEBUG: Top products by revenue response ${response.data}");
        return response.data['products'];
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

  Future<List<dynamic>> getTopProductsBestSeller({
    required String startDate,
    required String endDate,
    int? take,
  }) async {
    try {
      final response = await dio.get(
        "/reports/top-products-by-revenue",
        queryParameters: {
          "startDate": startDate,
          "endDate": endDate,
          "limit": take,
        },
      );

      if (response.statusCode == 200) {
        return response.data['products'];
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

  Future<List<dynamic>> getSlowMovingProducts({
    required String startDate,
    required String endDate,
    int? take,
  }) async {
    try {
      final response = await dio.get(
        "/reports/slow-moving",
        queryParameters: {
          "startDate": startDate,
          "endDate": endDate,
          "limit": take,
        },
      );

      if (response.statusCode == 200) {
        return response.data['slow_moving'];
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

  Future<List<dynamic>> getSummaryRevenue({
    required String startDate,
    required String endDate,
  }) async {
    print("DEBUG: Fetching summary revenue for $startDate to $endDate");
    try {
      final response = await dio.get(
        "/reports/summary",
        queryParameters: {"startDate": startDate, "endDate": endDate},
      );

      if (response.statusCode == 200) {
        return response.data['summary'];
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

  Future<dynamic> getTotalRevenue(String? startDate, String? endDate) async {
    try {
      final response = await dio.get(
        '/reports/revenue',
        queryParameters: {
          if (startDate != null) 'startDate': startDate,
          if (endDate != null) 'endDate': endDate,
        },
      );

      print("DEBUG: Total revenue response $response");

      return response.data;
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      print("DEBUG: Dio error $e");

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }
}
