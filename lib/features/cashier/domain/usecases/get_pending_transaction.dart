import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';

class GetPendingTransaction {
  final TransactionRepository repository;

  GetPendingTransaction(this.repository);

  Future<List<Transaction>> call(String? startDate, String? endDate, int limit, int skip) async {
    return await repository.getPendingTransaction(startDate, endDate, limit, skip);
  }
}