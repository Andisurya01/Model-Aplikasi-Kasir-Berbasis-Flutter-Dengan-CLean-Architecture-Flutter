import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';
import '../../domain/entities/transaction_item.dart';
import '../controllers/transaction_controller.dart';

class ProductCartCard extends StatelessWidget {
  final TransactionItem item;
  const ProductCartCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<TransactionController>();

    return Container(
      height: 80,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.productName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textColorSecondary,
                      ),
                    ),
                    Text(
                      formatRupiah(item.price),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        cartController.removeFromCart(item.productId);
                      },
                      child: Container(
                        child: Icon(
                          Icons.close,
                          color: AppColors.textColorSecondary,
                        ),
                      ),
                    ),

                    Row(
                      spacing: 8,
                      children: [
                        GestureDetector(
                          onTap: () {
                            cartController.decreaseQuantity(item.productId);
                          },
                          child: Container(
                            // padding: const EdgeInsets.symmetric(
                            //   vertical: 4,
                            //   horizontal: 8,
                            // ),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.remove, color: AppColors.primary),
                          ),
                        ),
                        Text(
                          "${item.quantity}",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.textColorPrimary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            cartController.increaseQuantity(item.productId);
                          },
                          child: Container(
                            // padding: const EdgeInsets.symmetric(
                            //   vertical: 4,
                            //   horizontal: 8,
                            // ),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.add, color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
