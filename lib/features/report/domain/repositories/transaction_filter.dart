import '../../../cashier/domain/entities/transaction.dart';

class TransactionResponse {
  final TransactionFilter filters;
  final Pagination pagination;
  final List<Transaction> data;

  TransactionResponse({
    required this.filters,
    required this.pagination,
    required this.data,
  });
}

class TransactionFilter {
  final String? status;
  final String? paymentType;
  final DateTime? startDate;
  final DateTime? endDate;

  TransactionFilter({
    this.status,
    this.paymentType,
    this.startDate,
    this.endDate,
  });
}

class Pagination {
  final int limit;
  final int skip;
  final int total;

  Pagination({
    required this.limit,
    required this.skip,
    required this.total,
  });
}
