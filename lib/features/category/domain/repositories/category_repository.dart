import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';

abstract class CategoryRepository {
  Future<List<CategoryEntity>> fetchCategories();
  Future<CategoryEntity> updateCategory(String id, String name);
  Future<CategoryEntity> createCategory(String name);
}