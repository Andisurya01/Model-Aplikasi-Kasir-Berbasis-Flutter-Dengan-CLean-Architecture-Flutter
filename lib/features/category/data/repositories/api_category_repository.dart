import 'package:project_skripsi/features/category/data/datasources/category_api.dart';
import 'package:project_skripsi/features/category/data/models/category_model.dart';
import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/repositories/category_repository.dart';

class ApiCategoryRepository implements CategoryRepository {
  ApiCategoryRepository(this.api);
  final CategoryApi api;

  @override
  Future<List<CategoryEntity>> fetchCategories() async {
    final response = await api.fetchCategories();
    return response
        .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<CategoryEntity> updateCategory(String id, String name) async {
    final response = await api.updateCategory(id, name);
    return CategoryModel.fromJson(response as Map<String, dynamic>);
  }

  @override
  Future<CategoryEntity> createCategory(String name) async {
    final response = await api.createCategory(name);
    return CategoryModel.fromJson(response as Map<String, dynamic>);
  }
}
