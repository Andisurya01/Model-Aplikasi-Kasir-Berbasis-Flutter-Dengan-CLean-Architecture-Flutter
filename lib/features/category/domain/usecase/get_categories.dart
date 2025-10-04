import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/repositories/category_repository.dart';

class GetCategories {
  GetCategories(this.repository);
  final CategoryRepository repository;

  Future<List<CategoryEntity>> call() {
    return repository.fetchCategories();
  }
}