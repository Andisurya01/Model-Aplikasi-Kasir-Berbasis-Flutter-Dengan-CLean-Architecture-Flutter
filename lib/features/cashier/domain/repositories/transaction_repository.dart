
import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<Transaction> createTransaction(Transaction transaction);
  Future<Transaction> createCashTransaction(Transaction transaction);
  Future<Transaction> getTransactionById(String id);
  Future<List<Transaction>> getPendingTransaction(String? startDate, String? endDate, int limit, int skip);
}