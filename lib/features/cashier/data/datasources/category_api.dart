import 'package:dio/dio.dart';

class CategoryApiCashier {
  final Dio _dio;

  CategoryApiCashier(this._dio);

  Future<List<dynamic>> fetchCategories() async {
    try {
      final response = await _dio.get("/categories");
      return response.data;
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }
}