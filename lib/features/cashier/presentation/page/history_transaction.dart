import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';
import 'package:project_skripsi/core/widgets/pagination_widget.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/transaction_history_card.dart';

class HistoryTransactionPage extends StatelessWidget {
  const HistoryTransactionPage({super.key});
  TransactionController get controller => Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History Transaction')),
      body: Container(
        decoration: BoxDecoration(
          // color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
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
                      'Pending Transactions',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: GridView(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4, // 4 kolom
                          childAspectRatio: 4, // rasio lebar:tinggi
                        ),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Date",
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: AppColors.textColorSecondary),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Amount",
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: AppColors.textColorSecondary),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Type",
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: AppColors.textColorSecondary),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Status",
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: AppColors.textColorSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(),
            Obx(() {
              if (controller.pendingTransactions.isEmpty) {
                return Center(
                  child: Text(
                    "No transactions available",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textColorSecondary,
                    ),
                  ),
                );
              }
              if (controller.isLoading.value) {
                return Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              return ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  if (controller.pendingTransactions.isEmpty) {
                    return Center(
                      child: Text(
                        "No transactions available",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textColorSecondary,
                        ),
                      ),
                    );
                  }
                  ;
                  final transaction = controller.pendingTransactions[index];
                  return TransactionCard(
                    id: transaction.id ?? '',
                    date: formatDate(transaction.payment!.createdAt),
                    amount: formatRupiah(transaction.payment!.amountPaid),
                    paymentMethod: transaction.paymentType ?? '',
                    status: transaction.payment!.transactionStatus ?? '',
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 8);
                },
                itemCount: controller.pendingTransactions.length,
              );
            }),
            PaginationWidget(controller: controller)
          ],
        ),
      ),
    );
  }
}
