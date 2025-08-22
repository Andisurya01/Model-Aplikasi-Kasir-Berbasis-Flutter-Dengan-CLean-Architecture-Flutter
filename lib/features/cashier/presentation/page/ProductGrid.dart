import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/constant.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/cashier_product_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/cart.dart';
import 'package:project_skripsi/core/widgets/category.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/product_card.dart';
import 'package:project_skripsi/core/widgets/search_input.dart';

class ProductGridPage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      'imageUrl': 'https://picsum.photos/150',
      'name': 'Produk A',
      'price': 'Rp.100.000',
    },
    {
      'imageUrl': 'https://picsum.photos/150',
      'name': 'Produk B',
      'price': 'Rp.150.000',
    },
    {
      'imageUrl': 'https://picsum.photos/150',
      'name': 'Produk C',
      'price': 'Rp.200.000',
    },
    {
      'imageUrl': 'https://picsum.photos/150',
      'name': 'Produk D',
      'price': 'Rp.250.000',
    },
  ];

  ProductGridPage({super.key});
  CashierProductController get controller =>
      Get.find<CashierProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: ButtonCart(),
      appBar: AppBar(title: const Text('Produk')),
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
              spacing: 16,
              children: [
                SearchInput(
                  hintText: 'Search',
                  onChanged: (value) {
                    // logika filter produk bisa ditaruh di sini
                    print('Searching: $value');
                  },
                ),
                Row(
                  spacing: 8,
                  children: [
                    Category(
                      onPressed: () {
                        // Handle category selection here
                        print('Category pressed');
                      },
                      title: 'Category',
                      isSelected: true,
                    ),
                    Category(
                      onPressed: () {
                        // Handle category selection here
                        print('Category pressed');
                      },
                      title: 'Category',
                    ),
                    Category(
                      onPressed: () {
                        // Handle category selection here
                        print('Category pressed');
                      },
                      title: 'Category',
                    ),
                  ],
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
                            // cartController.fetchTransactionById(
                            //   product.id,
                            // );
                            cartController.addToCart(
                              TransactionItem(
                                productId: product.id,
                                productName: product.name,
                                price: product.price,
                                quantity: 1,
                                image: product.image ?? '',
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.name} ditambahkan ke cart!',
                                ),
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
