import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/category/presentation/controllers/category_controller.dart';
import 'package:project_skripsi/features/category/presentation/widgets/card_category.dart';
import 'package:project_skripsi/features/category/presentation/widgets/modal_add_category.dart';
import 'package:project_skripsi/features/category/presentation/widgets/modal_edit_category.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});
  CategoryController get controller => Get.find<CategoryController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.isAddCategory.value = true;
        },
        child: Icon(Icons.add),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backgroundWhite,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              SizedBox(
                                width: 16,
                                height: 36,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              Text(
                                'Category',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textColorPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Name Category',
                              style: Theme.of(
                                context,
                              ).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textColorSecondary,
                              ),
                            ),
                            Text(
                              'Action',
                              style: Theme.of(
                                context,
                              ).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textColorSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(),
                      Obx(() {
                        if (controller.isLoading.value) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          );
                        }

                        if (controller.categories.isEmpty) {
                          return Center(
                            child: Text(
                              "Tidak ada kategori",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textColorSecondary,
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.only(top: 0),
                          shrinkWrap: true,
                          itemCount: controller.categories.length,
                          separatorBuilder:
                              (context, index) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            return CardCategory(
                              id: controller.categories[index].id,
                              name: controller.categories[index].name,
                              onEdit: () {
                                print('Edit tapped for Category $index');
                              },
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () =>
                controller.isEditCategory.value
                    ? ModalEditCategory()
                    : const SizedBox.shrink(),
          ),
          Obx(
            () =>
                controller.isAddCategory.value
                    ? ModalAddCategory()
                    : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
