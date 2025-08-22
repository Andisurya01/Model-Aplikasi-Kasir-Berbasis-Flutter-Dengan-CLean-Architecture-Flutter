import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<Transaction> createTransaction(Transaction transaction);
  Future<Transaction> getTransactionById(String id);
}