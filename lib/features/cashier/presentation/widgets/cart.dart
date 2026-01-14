import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';
import '../controllers/transaction_controller.dart';
import 'option_payment.dart';
import 'product_cart_card.dart';

class ButtonCart extends StatelessWidget {
  ButtonCart({super.key});
  final TransactionController transactionController =
      Get.find<TransactionController>();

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
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) {
                return Obx(() {
                  return Container(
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
                      mainAxisSize: MainAxisSize.min, // tinggi mengikuti isi
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Daftar produk
                        if (cartController.cartItems.isNotEmpty)
                          ListView.separated(
                            shrinkWrap: true, // biar fit ke konten
                            physics:
                                const NeverScrollableScrollPhysics(), // disable scroll dalam list kecil
                            separatorBuilder:
                                (context, index) => const SizedBox(height: 8),
                            itemCount: cartController.cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartController.cartItems[index];
                              return ProductCartCard(item: item);
                            },
                          ),

                        const SizedBox(height: 12),

                        // Total
                        Container(
                          width: double.minPositive,
                          padding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundWhite,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "Total ${formatRupiah(cartController.total)}",
                            textAlign: TextAlign.right,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textColorPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Tombol
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 50,
                                child: OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel"),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (transactionController
                                        .cartItems
                                        .isNotEmpty) {
                                      print(transactionController.cartItems);
                                      showDialog(
                                        context: context,
                                        builder: (_) {
                                          return Center(
                                            child: OptionPayment(
                                              onCash: () {
                                                Get.toNamed('/payment/cash');
                                              },
                                              onNonCash: () {
                                                cartController
                                                    .submitTransaction();
                                              },
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      print("alah kosong");
                                      print(transactionController.cartItems.length);
                                    }
                                    ;
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        cartController.cartItems.isNotEmpty
                                            ? AppColors.primary
                                            : AppColors.backgroundLight,
                                  ),
                                  child: const Text("Checkout"),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  );
                });
              },
            );
          },
        ),
        Obx(
          () =>
              transactionController.cartItems.isNotEmpty
                  ? Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white, // background badge
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 20,
                        minHeight: 20,
                      ),
                      child: Center(
                        child: Text(
                          '${transactionController.cartItems.length}',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  )
                  : SizedBox.shrink(),
        ),
      ],
    );
  }
}
