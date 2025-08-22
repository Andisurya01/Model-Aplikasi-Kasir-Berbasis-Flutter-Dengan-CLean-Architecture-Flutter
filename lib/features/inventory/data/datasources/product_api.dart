import 'package:dio/dio.dart';

class ProductApi {
  ProductApi(this._dio);
  final Dio _dio;

  Future<List<dynamic>> getProducts() async {
    try {
      print("DEBUG: Calling API /products...");
      final response = await _dio.get("/products");
      print("DEBUG: API raw response: ${response.data.runtimeType}");
      print("DEBUG: API raw response: ${response.data}");
      return response.data;
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createProduct(
    Map<String, dynamic> body, {
    String? imagePath,
  }) async {
    final form = FormData.fromMap({
      ...body,
      if (imagePath != null) 'image': await MultipartFile.fromFile(imagePath),
    });
    final r = await _dio.post('/products', data: form);
    return r.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> changeStatus(String id) async {
    final r = await _dio.post('/products/change_status/$id');
    return r.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateProduct(
    String id,
    Map<String, dynamic> body, {
    String? imagePath,
  }) async {
    final form = FormData.fromMap({
      ...body,
      if (imagePath != null) 'image': await MultipartFile.fromFile(imagePath),
    });
    // Catatan: jika backend memakai PATCH, ganti ke patch.
    final r = await _dio.put('/products/$id', data: form);
    return r.data as Map<String, dynamic>;
  }
}
