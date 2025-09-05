import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/widgets/category_list.dart';
import 'package:project_skripsi/core/widgets/search_input.dart';
import 'package:project_skripsi/features/inventory/presentation/widgets/product_card.dart';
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
            ),
            Obx(() {
              if (controller.isLoading.value) {
                print("Loading products...");
                return Center(child: CircularProgressIndicator());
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
