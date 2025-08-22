import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_api.dart';
import '../models/transaction_model.dart';

class ApiTransactionRepository implements TransactionRepository {
  final TransactionApi api;

  ApiTransactionRepository(this.api);

  @override
  Future<Transaction> createTransaction(Transaction transaction) async {
    final model = TransactionModel(
      paymentType: transaction.paymentType,
      discount: transaction.discount,
      items: transaction.items,
    );

    final result = await api.createTransaction(model);
    print("Transaction created: ${result.id}");
    return result; // langsung return TransactionModel (extends Transaction)
  }

  @override
  Future<Transaction> getTransactionById(String id) async { // 🔥 baru
    return await api.getTransactionById(id);
  }
}
