import 'package:project_skripsi/features/cashier/domain/entities/category.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';

class GetCategoriesCashier {
  final CategoryRepositoryCashier _repository;

  GetCategoriesCashier(this._repository);

  Future<List<Category>> call() {
    return _repository.fetchCategories();
  }
}