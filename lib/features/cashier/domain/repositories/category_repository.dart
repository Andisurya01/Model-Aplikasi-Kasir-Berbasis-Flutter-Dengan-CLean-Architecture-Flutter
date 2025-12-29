import '../entities/category.dart';

abstract class CategoryRepositoryCashier {
  Future<List<Category>> fetchCategories();
}