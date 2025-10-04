import 'package:project_skripsi/features/cashier/domain/entities/category.dart';

class CategoryModelCashier extends Category {
  CategoryModelCashier({required super.id, required super.name});

  factory CategoryModelCashier.fromJson(Map<String, dynamic> json) {
    return CategoryModelCashier(id: json['id'], name: json['name']);
  }
}
