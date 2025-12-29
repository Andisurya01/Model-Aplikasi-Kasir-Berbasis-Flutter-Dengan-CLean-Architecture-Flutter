import '../../domain/repositories/transaction_filter.dart';
import '../../../cashier/data/models/transaction_model.dart';

class TransactionResponseModel extends TransactionResponse {
  TransactionResponseModel({
    required super.filters,
    required super.pagination,
    required super.data,
  });

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) {
    return TransactionResponseModel(
      filters: TransactionFilterModel.fromJson(json['filters'] ?? {}),
      pagination: PaginationModel.fromJson(json['pagination'] ?? {}),
      data: (json['data'] as List<dynamic>)
          .map((e) => TransactionModel.fromJson(e))
          .toList(),
    );
  }
}

class TransactionFilterModel extends TransactionFilter {
  TransactionFilterModel({
    super.status,
    super.paymentType,
    super.startDate,
    super.endDate,
  });

  factory TransactionFilterModel.fromJson(Map<String, dynamic> json) {
    return TransactionFilterModel(
      status: json['status'],
      paymentType: json['paymentType'],
      startDate:
          json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
    );
  }
}

class PaginationModel extends Pagination {
  PaginationModel({
    required super.limit,
    required super.skip,
    required super.total,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      limit: json['limit'] ?? 0,
      skip: json['skip'] ?? 0,
      total: json['total'] ?? 0,
    );
  }
}
