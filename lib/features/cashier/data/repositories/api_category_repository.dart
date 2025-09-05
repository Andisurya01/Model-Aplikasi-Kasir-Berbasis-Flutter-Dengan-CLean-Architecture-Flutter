import 'package:project_skripsi/features/cashier/data/datasources/category_api.dart';
import 'package:project_skripsi/features/cashier/data/models/category_model.dart';
import 'package:project_skripsi/features/cashier/domain/entities/category.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';

class ApiCategoryRepository implements CategoryRepository {
  final CategoryApiCashier _categoryApi;

  ApiCategoryRepository(this._categoryApi);

  @override
  Future<List<Category>> fetchCategories() async {
    final list = await _categoryApi.fetchCategories();
    return list.map((item) => CategoryModel.fromJson(item)).toList();
  }
}
