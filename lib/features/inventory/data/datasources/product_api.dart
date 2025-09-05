import 'dart:io';

import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/inventory/data/models/product.dart';
import 'package:project_skripsi/features/inventory/domain/entities/product.dart';

class ProductApiInventory {
  ProductApiInventory(this._dio);
  final Dio _dio;

  Future<List<dynamic>> getProducts() async {
    try {
      final response = await _dio.get("/products");
      return response.data;
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createProduct(
    Map<String, dynamic> body, {
    File? imageFile,
  }) async {
    final form = FormData.fromMap({
      ...body,
      if (imageFile != null)
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
    });

    final response = await _dio.post('/products', data: form);
    print("DEBUG: API create product response: ${response.data}");
    return response.data;
  }

  Future<InventoryProductModel> changeStatus(String id) async {
    try {
      final response = await _dio.post('/products/change_status/$id');
      if (response.statusCode == 200) {
        return InventoryProductModel.fromJson(response.data);
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unexpected error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;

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

  Future<InventoryProductModel> updateProduct(
    InventoryProductModel product,
  ) async {
    print("🟡 UpdateProduct API call: ${product.id}");

    try {
      print("Product data to update: ${product.name}");
      // gunakan toFormData dari model
      final form = await product.toFormData();

      final r = await _dio.put('/products/${product.id}', data: form);

      print("✅ API Response: ${r.data}");

      if (r.statusCode == 200) {
        return InventoryProductModel.fromJson(r.data);
      } else {
        throw ApiFailure(
          r.data["message"] ?? "Unexpected error",
          statusCode: r.statusCode,
        );
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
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

  Future<InventoryProduct> getProductById(String id) async {
    try {
      final response = await _dio.get('/products/$id');
      return InventoryProductModel.fromJson(response.data);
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

      throw Exception(message);
    } catch (e) {
      print("DEBUG: Dio error $e");
      rethrow;
    }
  }

  Future<InventoryProductModel> addStock(String id, int quantityToAdd) async {
    try {
      final response = await _dio.post(
        '/products/add_stock/$id',
        data: {'quantity': quantityToAdd},
      );
      if (response.statusCode == 200) {
        return InventoryProductModel.fromJson(response.data);
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unexpected error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;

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

  Future<List<InventoryProductModel>> getProductsByCategoryAndSearchInventory(
    String category,
    String searchQuery,
  ) async {
    print(
      "DEBUG: getProductsByCategoryAndSearch called with category=$category, searchQuery=$searchQuery",
    );
    try {
      print("DEBUG: Fetching products from API ${_dio.options.baseUrl}");
      final response = await _dio.post(
        "/products/inventory/search",
        queryParameters: {"category": category, "search": searchQuery},
      );
      print("DEBUG: Dio response ${response.data}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return (response.data as List)
            .map((item) => InventoryProductModel.fromJson(item))
            .toList();
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unexpected error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;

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
