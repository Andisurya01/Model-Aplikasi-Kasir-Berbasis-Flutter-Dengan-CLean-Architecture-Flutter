import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class UpdateCategory {
  UpdateCategory(this.repository);
  final CategoryRepository repository;

  Future<CategoryEntity> call(String id,String name) async {
    return await repository.updateCategory( id, name);
  }
}