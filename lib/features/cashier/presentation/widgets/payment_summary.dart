import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';

class PaymentSummary extends StatelessWidget {
  final int? total;
  final int? amountPaid;
  final int? change;
  final List<TransactionItem>? items;
  PaymentSummary({
    super.key,
    this.total,
    this.amountPaid,
    this.change,
    this.items,
  });

  String formatCurrency(num value) {
    return 'Rp${value.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    final safeItems = items ?? [];
    return Container(
      alignment: Alignment.centerLeft,
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        alignment: Alignment.centerLeft,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.backgroundGrey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Summary',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textColorPrimary,
              ),
            ),
            const SizedBox(height: 12),
            safeItems.isEmpty
                ? Text(
                  "No items",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textColorSecondary,
                  ),
                )
                : Table(
                  columnWidths: const {
                    0: FlexColumnWidth(2),
                    1: FlexColumnWidth(1),
                    2: FlexColumnWidth(1),
                  },
                  children:
                      safeItems.map((item) {
                        print("ITEM ${item.productName}");
                        final qty = item.quantity;
                        print("QTY $qty");
                        final price = item.price;
                        print("PRICE $price");
                        final name = item.productName;
                        print("NAME $name");
                        final totalPrice = qty * price;

                        return TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                "$qty x $name",
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(
                                  color: AppColors.textColorSecondary,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                formatCurrency(price),
                                textAlign: TextAlign.end,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(
                                  color: AppColors.textColorPrimary,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                formatCurrency(totalPrice),
                                textAlign: TextAlign.end,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(
                                  color: AppColors.textColorPrimary,
                                ),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                ),
            const SizedBox(height: 4),

            // footer
            Container(
              padding: const EdgeInsets.only(top: 8.0),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.backgroundGrey),
                ),
              ),
              child: Column(
                children: [
                  _rowSummary(context, "Amount Paid", amountPaid ?? 0),
                  _rowSummary(context, "Change", change ?? 0),
                  _rowSummary(context, "Total Payment", total ?? 0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowSummary(BuildContext context, String label, int value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(color: AppColors.textColorSecondary),
        ),
        Text(
          formatCurrency(value),
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(color: AppColors.textColorPrimary),
        ),
      ],
    );
  }
}
