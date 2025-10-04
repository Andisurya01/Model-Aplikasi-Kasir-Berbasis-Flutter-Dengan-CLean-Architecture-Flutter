import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/constant.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/cashier_product_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/cart.dart';
import 'package:project_skripsi/core/widgets/category_list.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/product_card.dart';
import 'package:project_skripsi/core/widgets/search_input.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductGridPage extends StatelessWidget {
  const ProductGridPage({super.key});

  CashierProductController get controller =>
      Get.find<CashierProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: ButtonCart(),
      appBar: AppBar(
        title: const Text('Produk'),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Get.offNamed('/main');
              },
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: () {
              Get.toNamed('/history_transaction');
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount;

          if (constraints.maxWidth < 600) {
            crossAxisCount = 2; // Smartphone
          } else if (constraints.maxWidth < 900) {
            crossAxisCount = 3; // Tablet
          } else {
            crossAxisCount = 4; // Desktop atau layar besar
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Row(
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
                ),
                // Obx(
                //   () => CategoryList(
                //     categories: controller.categories,
                //     selectedCategory: controller.selectedCategory,
                //     onCategorySelected: (categoryId) {
                //       controller.selectedCategory.value = categoryId;
                //       controller.fetchByCategoryAndSearch();
                //     },
                //     isLoading: controller.isLoading,
                //   ),
                // ),
                Obx(() {
                  if (controller.isLoading.value) {
                    return Expanded(
                      child: Skeletonizer(
                        enabled: true,
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.793,
                          ),
                          itemCount: 6, // Jumlah placeholder yang ingin ditampilkan
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Card(
                                color: AppColors.backgroundLight,
                                shadowColor: AppColors.backgroundGrey,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        padding: const EdgeInsets.all(8.0),
                                        clipBehavior: Clip.antiAlias,
                                        child: Image.asset(
                                          'assets/images/tes.png',
                                          height: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    ListTile(
                                      title: Text('Item number'),
                                      subtitle: const Text('Subtitle here'),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }
                  if (controller.products.isEmpty) {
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
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.793, // menyesuaikan proporsi card
                      ),
                      itemCount: controller.products.length,
                      itemBuilder: (context, index) {
                        print('Product count: ${controller.products.length}');
                        final product = controller.products[index];
                        return ProductCard(
                          name: product.name,
                          imageUrl:
                              "${AppCrucial.baseImageUrl}uploads/1755537440467-759272933.png",
                          price: product.price.toString(),
                          onAdd: () {
                            final cartController =
                                Get.find<TransactionController>();
                            cartController.addToCart(
                              TransactionItem(
                                productId: product.id,
                                productName: product.name,
                                price: product.price,
                                quantity: 1,
                                image: product.image ?? '',
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
