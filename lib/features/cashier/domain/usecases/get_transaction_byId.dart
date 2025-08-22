import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';

class GetTransactionByid {
  final TransactionRepository repository;

  GetTransactionByid(this.repository);

  Future<Transaction> call(String id) {
    return repository.getTransactionById(id);
  }
}
