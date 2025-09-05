import 'package:project_skripsi/features/inventory/data/datasources/category_api.dart';
import 'package:project_skripsi/features/inventory/data/models/category_model.dart';
import 'package:project_skripsi/features/inventory/domain/entities/category.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/category_repository.dart';

class ApiCategoryRepositoryInventory implements CategoryRepositoryInventory {
  final CategoryApiInventory _categoryApi;

  ApiCategoryRepositoryInventory(this._categoryApi);

  @override
  Future<List<CategoryInventory>> fetchCategories() async {
    final response = await _categoryApi.fetchCategories();
    return response
        .map((json) => CategoryModelInventory.fromJson(json))
        .toList();
  }
}
