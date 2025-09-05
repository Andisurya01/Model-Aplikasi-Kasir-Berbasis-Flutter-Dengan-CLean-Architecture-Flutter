import 'package:project_skripsi/features/cashier/data/models/transaction_model.dart';

import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<Transaction> createTransaction(Transaction transaction);
  Future<Transaction> getTransactionById(String id);
}