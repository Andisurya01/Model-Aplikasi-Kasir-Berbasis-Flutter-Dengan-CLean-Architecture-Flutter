import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:project_skripsi/features/cashier/domain/entities/payment.dart';
import '../models/transaction_model.dart';

class TransactionApi {
  final Dio dio;
  TransactionApi(this.dio);

  Future<TransactionModel> createTransaction(
    TransactionModel transaction,
  ) async {
    final response = await dio.post(
      "/transactions/midtrans",
      data: transaction.toJson(),
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjdiOWIzNzFlLTU3NWUtNGRmNy1hMzg2LTYwZWZkZTljNGQxMiIsImlhdCI6MTc1NTcxMjUyMSwiZXhwIjoxNzU1NzQ4NTIxfQ.9AF_sA1Q_reK5BTGB1cLP3WGCB3blYQWdM_wHz2aOMU',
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
    if (kDebugMode) {
      print("Fetching transaction by ID: $id");
    }
    final response = await dio.get(
      "/transactions/17769589-98c4-4c2b-aea8-e542a9e9158c",
    );
    // debugPrint(
    //   "Get Transaction by ID Response: ${jsonEncode(response.data)}",
    //   wrapWidth: 1024,
    // );
    return TransactionModel.fromJson(response.data);
  }
}
