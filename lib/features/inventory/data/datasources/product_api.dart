import 'dart:io';

import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import '../models/product.dart';
import '../../domain/entities/product.dart';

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

  Future<InventoryProductModel> createProduct(
    InventoryProductModel product,
  ) async {
    try {
      print('Creating product: ${product.name}');
      print('Image file: ${product.imageFile?.path}');

      final form = await product.toFormData();

      // Debug FormData
      print('FormData fields:');
      for (var field in form.fields) {
        print('  ${field.key}: ${field.value}');
      }
      for (var file in form.files) {
        print('  ${file.key}: ${file.value.filename}');
      }

      final response = await _dio.post(
        '/products',
        data: form,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Product created successfully');
        return InventoryProductModel.fromJson(response.data);
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unexpected error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      print('Response: ${e.response?.data}');

      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      final data = e.response?.data;

      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (e) {
      print('Unexpected error: $e');
      throw ApiFailure('Gagal terhubung ke server');
    }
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
      print("Product data to update: ${product.price}");
      // gunakan toFormData dari model
      final form = await product.toFormData();
      // // Debug FormData
      // print('FormData fields:');
      // for (var field in form.fields) {
      //   print('  ${field.key}: ${field.value}');
      // }
      // for (var file in form.files) {
      //   print('  ${file.key}: ${file.value.filename}');
      // }
      final response = await _dio.put(
        '/products/${product.id}',
        data: form,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      print('tes');

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Product created successfully');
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

  Future<dynamic> getProductById(String id) async {
    try {
      final response = await _dio.get('/products/$id');
      return response.data;
    } on DioException catch (e) {
      print("DEBUG: Dio error $e");
      // Ambil pesan dari body API kalau ada
      String message = 'Terjadi kesalahan. Coba lagi.';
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

  Future<List<dynamic>> getProductsByCategoryAndSearchInventory(
    String category,
    String searchQuery,
  ) async {
    try {
      final response = await _dio.post(
        "/products/inventory/search",
        queryParameters: {"category": category, "search": searchQuery},
      );
      print("DEBUG: Dio response ${response.data}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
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
