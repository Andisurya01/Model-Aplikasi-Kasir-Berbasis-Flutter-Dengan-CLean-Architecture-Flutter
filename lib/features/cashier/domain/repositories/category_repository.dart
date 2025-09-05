import 'package:project_skripsi/features/cashier/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> fetchCategories();
}