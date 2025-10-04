import 'package:project_skripsi/features/cashier/domain/entities/category.dart';

abstract class CategoryRepositoryCashier {
  Future<List<Category>> fetchCategories();
}