import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/widgets/search_input.dart';
import 'package:project_skripsi/features/inventory/presentation/widgets/product_card.dart';
import '../controllers/product_controller.dart';

class Inventory extends StatelessWidget {
  const Inventory({super.key});

  ProductController get controller => Get.find<ProductController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          children: [
            SearchInput(
              hintText: 'Search',
              onChanged: (value) {
                // logika filter produk bisa ditaruh di sini
                print('Searching: $value');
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
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemCount: controller.products.length,
                  itemBuilder: (_, index) {
                    final product = controller.products[index];
                    print(product);
                    return ProductCard(
                      imageUrl:
                          "${AppCrucial.baseImageUrl}uploads/1755537440467-759272933.png",
                      name: product.name,
                      stock: product.stock,
                      price: product.price.toString(),
                      category: "Category",
                      onDetail: () {
                        // Navigate to product detail page
                        Get.toNamed('/products/${product.id}');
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
          ],
        ),
      ),
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/products/create'),
        child: Icon(Icons.add),
      ),
    );
  }
}
