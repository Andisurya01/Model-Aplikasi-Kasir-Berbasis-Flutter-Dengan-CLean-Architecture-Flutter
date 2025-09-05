import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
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
}
