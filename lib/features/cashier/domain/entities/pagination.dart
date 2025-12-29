import 'transaction.dart';

class PaginationEntity {
  final int totalData;
  final List<Transaction> data;


  PaginationEntity({
    required this.totalData,
    required this.data,
  });

  
}