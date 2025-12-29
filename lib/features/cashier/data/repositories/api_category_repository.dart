import '../datasources/category_api.dart';
import '../models/category_model.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';

class ApiCategoryRepositoryCashier implements CategoryRepositoryCashier {
  final CategoryApiCashier _categoryApi;

  ApiCategoryRepositoryCashier(this._categoryApi);

  @override
  Future<List<Category>> fetchCategories() async {
    final list = await _categoryApi.fetchCategories();
    return list.map((item) => CategoryModelCashier.fromJson(item)).toList();
  }
}
