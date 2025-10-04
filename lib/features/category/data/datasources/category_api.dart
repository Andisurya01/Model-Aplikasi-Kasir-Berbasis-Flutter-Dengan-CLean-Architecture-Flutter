import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';

class CategoryApi {
  final Dio dio;
  CategoryApi(this.dio);

  Future<List<dynamic>> fetchCategories() async {
    try {
      final response = await dio.get('/categories');
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Failed to load categories');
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

  Future<dynamic> updateCategory(String id, String name) async {
    try {
      print('Updating category: $id with name: $name');
      final response = await dio.put(
        '/categories/$id',
        data: {'name': name, 'description': 'category description'},
      );
      print('Response status: ${response.statusCode}, data: ${response.data}');
      if (response.statusCode == 201) {
        return response.data;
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
      throw ApiFailure(message, statusCode: status);
    } catch (e) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<dynamic> createCategory(String name) async {
    try {
      final response = await dio.post(
        '/categories',
        data: {'name': name, 'description': 'category description'},
      );
      if (response.statusCode == 201) {
        return response.data;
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
      throw ApiFailure(message, statusCode: status);
    } catch (e) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }
}
