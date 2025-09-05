import 'package:project_skripsi/features/cashier/domain/entities/category.dart';
import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';

class GetCategories {
  final CategoryRepository _repository;

  GetCategories(this._repository);

  Future<List<Category>> call() {
    return _repository.fetchCategories();
  }
}