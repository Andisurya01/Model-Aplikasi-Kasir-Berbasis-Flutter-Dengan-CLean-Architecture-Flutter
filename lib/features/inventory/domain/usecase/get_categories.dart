import 'package:project_skripsi/features/inventory/domain/entities/category.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/category_repository.dart';

class GetCategoriesInventory {
  final CategoryRepositoryInventory repository;

  GetCategoriesInventory(this.repository);

  Future<List<CategoryInventory>> call() {
    return repository.fetchCategories();
  }
}
