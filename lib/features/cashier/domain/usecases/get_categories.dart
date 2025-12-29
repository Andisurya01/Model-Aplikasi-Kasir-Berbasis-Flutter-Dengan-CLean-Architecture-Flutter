import '../entities/category.dart';
import '../repositories/category_repository.dart';

class GetCategoriesCashier {
  final CategoryRepositoryCashier _repository;

  GetCategoriesCashier(this._repository);

  Future<List<Category>> call() {
    return _repository.fetchCategories();
  }
}