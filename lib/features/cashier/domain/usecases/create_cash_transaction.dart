import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';

class CreateCashTransaction {
  final TransactionRepository repository;

  CreateCashTransaction(this.repository);

  Future<Transaction> call(Transaction transaction) {
    return repository.createCashTransaction(transaction);
  }
}