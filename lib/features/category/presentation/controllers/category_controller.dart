import 'package:get/get.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/usecase/create_category.dart';
import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
import 'package:project_skripsi/features/category/domain/usecase/update_category.dart';

class CategoryController extends GetxController {
  CategoryController(this.getCategories, this.updateCategory, this.createCategory);

  final GetCategories getCategories;
  final UpdateCategory updateCategory;
  final CreateCategory createCategory;

  final categories = <CategoryEntity>[].obs;
  final selectedCategory = ''.obs;
  final isLoading = false.obs;
  final isEditCategory = false.obs;
  final isAddCategory = false.obs;
  final categoryNameController = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      final fetchedCategories = await getCategories();
      categories.assignAll(fetchedCategories);
      if (categories.isNotEmpty) {
        selectedCategory.value = categories.first.id;
      }
    } catch (e) {
      // Handle error appropriately, e.g., logging or showing a message
      print('Error fetching categories: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUpdateCategory(String id, String name) async {
    try {
      await updateCategory(id, name);
      await fetchCategories();
      isEditCategory.value = false;
    } on ApiFailure catch (e) {
      // Handle error appropriately, e.g., logging or showing a message
      print('Error updating category: $e');
    } catch (e) {
      print('Unexpected error: $e');
    }
  }

  Future<void> fetchCreateCategory(String name) async {
    try {
      await createCategory(name);
      await fetchCategories();
      isAddCategory.value = false;
    } on ApiFailure catch (e) {
      // Handle error appropriately, e.g., logging or showing a message
      print('Error creating category: $e');
    } catch (e) {
      print('Unexpected error: $e');
    }
  }

  void selectCategory(String categoryId) {
    selectedCategory.value = categoryId;
  }
}
