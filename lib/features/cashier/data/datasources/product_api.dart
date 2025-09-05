import 'package:dio/dio.dart';

class ProductApi {
  ProductApi(this._dio);
  final Dio _dio;

  Future<List<dynamic>> getProducts() async {
    try {
      print("DEBUG: Fetching products from API ${_dio.options.baseUrl}");
      final response = await _dio.get("/products");
      print("DEBUG: Dio response ${response.data}");
      return response.data;
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }

  Future<List<dynamic>> getProductsByCategoryAndSearch(String category, String searchQuery) async {
    print("DEBUG: getProductsByCategoryAndSearch called with category=$category, searchQuery=$searchQuery");
    try {
      print("DEBUG: Fetching products from API ${_dio.options.baseUrl}");
      final response = await _dio.post("/products/search", queryParameters: {
        "category": category,
        "search": searchQuery,
      });
      print("DEBUG: Dio response ${response.data}");
      return response.data;
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }
}
