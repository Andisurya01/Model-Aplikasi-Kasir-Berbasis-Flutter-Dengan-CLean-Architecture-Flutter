import 'package:project_skripsi/features/inventory/domain/entities/category.dart';

class CategoryModelInventory extends CategoryInventory {
  CategoryModelInventory({required super.id, required super.name});

  factory CategoryModelInventory.fromJson(Map<String, dynamic> json) {
    return CategoryModelInventory(id: json['id'], name: json['name']);
  }
}
