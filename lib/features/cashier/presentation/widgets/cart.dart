import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/product_cart_card.dart';

class ButtonCart extends StatelessWidget {
  const ButtonCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FloatingActionButton(
          child: Icon(
            Icons.shopping_cart_outlined,
            color: AppColors.backgroundLight,
          ),
          onPressed: () {
            final cartController = Get.find<TransactionController>();
            showModalBottomSheet(
              barrierColor: AppColors.backgroundDark.withOpacity(0.2),
              backgroundColor: Color.fromARGB(0, 255, 255, 255),
              context: context,
              isScrollControlled: true,
              builder: (_) {
                return Obx(
                  () => Container(
                    margin: const EdgeInsets.only(left: 24),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                    child: Column(
                      spacing: 8,
                      children: [
                        Expanded(
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 8);
                            },
                            itemCount: cartController.cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartController.cartItems[index];
                              return ProductCartCard(item: item);
                            },
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.backgroundLight,
                          ),
                          child: Text(
                            "Total Rp.100.000",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.textColorPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Row(
                          // spacing: 8,
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 50,
                                child: OutlinedButton(
                                  onPressed: () {
                                    Navigator.pop(
                                      context,
                                    ); // close bottom sheet
                                  },
                                  child: const Text("Cancel"),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12), // jarak antar tombol
                            Expanded(
                              child: SizedBox(
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // checkout logic
                                    // cartController.printCart();
                                    cartController.submitTransaction();
                                    
                                  },
                                  child: const Text("Checkout"),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
        Positioned(
          right: -4,
          top: -4,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white, // background badge
              shape: BoxShape.circle,
            ),
            constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
            child: Center(
              child: Text(
                '1',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
