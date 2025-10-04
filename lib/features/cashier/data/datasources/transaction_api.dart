import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';
import 'package:project_skripsi/features/cashier/domain/entities/payment.dart';
import '../models/transaction_model.dart';

class TransactionApi {
  TransactionApi(this.dio);
  final Dio dio;
  AuthController authController = Get.find<AuthController>();

  Future<TransactionModel> createTransaction(
    TransactionModel transaction,
  ) async {
    final response = await dio.post(
      "/transactions/midtrans",
      data: transaction.toJson(),
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${authController.storage.getToken() ?? ''}',
        },
      ),
    );

    debugPrint(
      "Transaction API Response: ${jsonEncode(response.data)}",
      wrapWidth: 1024,
    );

    final data = response.data;

    // ambil object transaction
    final trx = TransactionModel.fromJson(data['transaction']);

    // merge redirect_url dari root kalau ada
    final redirectUrlFromRoot = data['redirect_url'];
    if (redirectUrlFromRoot != null) {
      return trx.copyWith(
        payment:
            trx.payment?.copyWith(redirectUrl: redirectUrlFromRoot) ??
            Payment(redirectUrl: redirectUrlFromRoot),
      );
    }

    return trx;
  }

  Future<TransactionModel> getTransactionById(String id) async {
    // 🔥 baru
    print("Fetching transaction by ID di api: $id");
    final response = await dio.get("/transactions/$id");

    print("DEBUG: Transaction API response: ${response.data["id"]}");
    print("DEBUG: Transaction API response: ${response.data}");
    print("DEBUG: Transaction API response: ${response.statusCode}");
    print("DEBUG: Transaction API response: ${response.extra}");
    debugPrint(
      "Get Transaction by ID Response: ${jsonEncode(response.data)}",
      wrapWidth: 1024,
    );
    final result = TransactionModel.fromJson(response.data);
    print("RESULT TYPE: ${result.runtimeType}");
    print("RESULT PAYMENT TYPE: ${result.payment.runtimeType}");

    return result;
  }

  Future<List<dynamic>> getPendingTransaction(
    String? startDate,
    String? endDate,
    int limit,
    int skip,
  ) async {
    try {
      final response = await dio.get(
        "/transactions/status/pending",
        queryParameters: {
          if (startDate != null) 'startDate': startDate,
          if (endDate != null) 'endDate': endDate,
          "limit": limit,
          "skip": skip,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Bearer ${authController.storage.getToken() ?? ''}',
          },
        ),
      );
      if (response.statusCode == 200) {
        return response.data['data'];
      } else {
        throw ApiFailure('Failed to load pending transactions');
      }
    } on DioException catch (e) {
      print("DEBUG: Pending Transaction API error: ${e.message}");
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
      print("DEBUG: Pending Transaction API error: Gagal terhubung ke server");
      throw ApiFailure('Gagal terhubung ke server');
    }
  }
}
