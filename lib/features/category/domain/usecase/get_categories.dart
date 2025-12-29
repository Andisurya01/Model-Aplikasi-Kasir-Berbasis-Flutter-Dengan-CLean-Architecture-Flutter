import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class GetCategories {
  GetCategories(this.repository);
  final CategoryRepository repository;

  Future<List<CategoryEntity>> call() {
    return repository.fetchCategories();
  }
}