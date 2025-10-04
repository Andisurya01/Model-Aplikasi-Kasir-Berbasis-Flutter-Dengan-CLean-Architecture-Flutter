import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/widgets/category_list.dart';
import 'package:project_skripsi/core/widgets/search_input.dart';
import 'package:project_skripsi/features/inventory/presentation/widgets/product_card.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../controllers/inventory_controller.dart';

class Inventory extends StatelessWidget {
  const Inventory({super.key});

  InventoryController get controller => Get.find<InventoryController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
                Expanded(
                  child: SearchInput(
                    hintText: 'Search',
                    onChanged: (value) {
                      controller.searchInput.value = value;
                      print('Searching: $value');
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.fetchByCategoryAndSearch();
                  },
                  style: ElevatedButton.styleFrom(
                    // minimumSize: Size.fromHeight(height),
                    // side: BorderSide(color: AppColors.bluePrimary),
                    // shape: RoundedRectangleBorder(
                    //   borderRadius: BorderRadius.circular(12),
                    // ),
                    minimumSize: Size(80, 50),
                    padding: const EdgeInsets.symmetric(vertical: 9),
                  ),
                  child: Icon(Icons.search_rounded, size: 28),
                ),
              ],
            ),
            CategoryList(
              categories: controller.categories,
              selectedCategory: controller.selectedCategory,
              onCategorySelected: (categoryId) {
                controller.selectedCategory.value = categoryId;
                controller.fetchByCategoryAndSearch();
              },
              isLoading: controller.isLoading,
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return SizedBox(
                        height: 80,
                        child: Skeletonizer(
                          enableSwitchAnimation: true,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundWhite,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 8,
                              children: [
                                Container(
                                  height: 64,
                                  width: 64,
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.backgroundGrey,
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "name",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium?.copyWith(
                                              color: AppColors.textColorPrimary,
                                            ),
                                          ),
                                          Text(
                                            "Rpprice",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge?.copyWith(
                                              color: AppColors.textColorPrimary,
                                            ),
                                          ),
                                          Text(
                                            "category",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleSmall?.copyWith(
                                              color:
                                                  AppColors.textColorSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },

                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 8);
                    },
                    itemCount: 5,
                  ),
                );
              }
              if (controller.products.isEmpty) {
                print("No products found");
                return Expanded(
                  child: Center(
                    child: Text(
                      "No products",
                      style: TextStyle(color: AppColors.textColorPrimary),
                    ),
                  ),
                );
              }

              return Expanded(
                child: ListView.separated(
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 8),
                  itemCount: controller.products.length,
                  itemBuilder: (_, index) {
                    final product = controller.products[index];
                    print(product);
                    return ProductCard(
                      imageUrl:
                          "${AppCrucial.baseImageUrl}uploads/1755537440467-759272933.png",
                      name: product.name ?? '',
                      stock: product.stock ?? 0,
                      price: product.price?.toString() ?? '0',
                      category: product.category?.name ?? 'Uncategorized',
                      isActive: product.isActive ?? false,
                      onDetail: () {
                        // Navigate to product detail page
                        print(
                          "Navigating to detail page for product ID: ${product.id}",
                        );
                        Get.toNamed('/inventory/detail/${product.id}');
                      },
                    );
                    // ListTile(
                    //   title: Text(product.name),
                    //   subtitle: Text("Rp${product.price}"),
                    //   trailing: Switch(
                    //     value: product.isActive,
                    //     onChanged: (_) => controller.toggleStatus(product.id),
                    //   ),
                    // );
                  },
                ),
              );
            }),
            ElevatedButton(
              onPressed: () => Get.toNamed('/inventory/create'),
              child: const Text('Add Product'),
            ),
          ],
        ),
      ),
      // ),
    );
  }
}
