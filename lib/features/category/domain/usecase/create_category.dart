import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class CreateCategory {
  final CategoryRepository repository;

  CreateCategory(this.repository);

  Future<CategoryEntity> call(String name) async {
    return await repository.createCategory(name);
  }
}