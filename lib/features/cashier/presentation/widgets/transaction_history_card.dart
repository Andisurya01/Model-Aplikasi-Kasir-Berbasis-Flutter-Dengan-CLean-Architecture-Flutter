import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';

class TransactionCard extends StatelessWidget {
  const TransactionCard({
    super.key,
    required this.id,
    required this.date,
    required this.amount,
    required this.paymentMethod,
    required this.status,
  });
  final String id;
  final String date;
  final String amount;
  final String paymentMethod;
  final String status;

  TransactionController get controller => Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.resubmitTransaction(id);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: GridView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 kolom
                  childAspectRatio: 3, // rasio lebar:tinggi
                ),
                children: [
                  Align(
                    widthFactor: 1.0,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      date,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                  ),
                  Align(
                    widthFactor: 1.0,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      amount,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      paymentMethod,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                status,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
