import 'package:project_skripsi/features/inventory/domain/entities/category.dart';

abstract class CategoryRepositoryInventory {
  Future<List<CategoryInventory>> fetchCategories();
}