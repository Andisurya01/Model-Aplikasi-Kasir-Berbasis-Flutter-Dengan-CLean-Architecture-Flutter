import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/features/category/data/datasources/category_api.dart';
import 'package:project_skripsi/features/category/data/repositories/api_category_repository.dart';
import 'package:project_skripsi/features/category/domain/repositories/category_repository.dart';
import 'package:project_skripsi/features/category/domain/usecase/create_category.dart';
import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
import 'package:project_skripsi/features/category/domain/usecase/update_category.dart';
import 'package:project_skripsi/features/category/presentation/controllers/category_controller.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryApi>(() => CategoryApi(Get.find<Dio>()), fenix: true);

    //repository
    Get.lazyPut<CategoryRepository>(
      () => ApiCategoryRepository(Get.find<CategoryApi>()),
      fenix: true,
    );

    //usecase
    Get.lazyPut(
      () => GetCategories(Get.find<CategoryRepository>()),
      fenix: true,
    );
    Get.lazyPut(() => UpdateCategory(Get.find<CategoryRepository>()));
    Get.lazyPut(() => CreateCategory(Get.find<CategoryRepository>()));
    //controller
    Get.lazyPut<CategoryController>(
      () => CategoryController(
        Get.find<GetCategories>(),
        Get.find<UpdateCategory>(),
        Get.find<CreateCategory>(),
      ),
      fenix: true,
    );
  }
}
