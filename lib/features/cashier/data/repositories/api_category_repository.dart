import 'package:project_skripsi/features/cashier/data/datasources/category_api.dart';
import 'package:project_skripsi/features/cashier/data/models/category_model.dart';
import 'package:project_skripsi/features/cashier/domain/entities/category.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';

class ApiCategoryRepositoryCashier implements CategoryRepositoryCashier {
  final CategoryApiCashier _categoryApi;

  ApiCategoryRepositoryCashier(this._categoryApi);

  @override
  Future<List<Category>> fetchCategories() async {
    final list = await _categoryApi.fetchCategories();
    return list.map((item) => CategoryModelCashier.fromJson(item)).toList();
  }
}
