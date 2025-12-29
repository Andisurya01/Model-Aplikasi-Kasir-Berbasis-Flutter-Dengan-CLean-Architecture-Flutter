import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';
import 'package:project_skripsi/core/widgets/number_field.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/price_option.dart';

class PaymentCashPage extends StatelessWidget {
  PaymentCashPage({super.key});
  final TransactionController transactionController =
      Get.find<TransactionController>();
  final cartController = Get.find<TransactionController>();
  final _priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      ever(transactionController.amountPaid, (value) {
        _priceController.text = value.toString();
      });

      return Scaffold(
        appBar: AppBar(title: const Text('Cash Payment')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                Text(
                  "Total ${formatRupiah(cartController.total)}",
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textColorPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Insert Amount',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textColorPrimary,
                  ),
                ),
                CustomNumberField(
                  controller: _priceController,
                  labelText: "Amount",
                  hintText: "Enter amount",
                  onChanged: (value) {
                    final intValue = int.tryParse(value) ?? 0;
                    transactionController.amountPaid.value = intValue;
                    print(
                      "Amount Paid Updated: ${transactionController.amountPaid.value}",
                    );
                  },
                ),
                Text(
                  'Or choose from the preset options below:',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textColorPrimary,
                  ),
                ),
                GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 2.5,
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    PriceOptionCard(text: "Rp.5000", value: 5000),
                    PriceOptionCard(text: "Rp.10.000", value: 10000),
                    PriceOptionCard(text: "Rp.20.000", value: 20000),
                    PriceOptionCard(text: "Rp.50.000", value: 50000),
                    PriceOptionCard(text: "Rp.75.000", value: 75000),
                    PriceOptionCard(text: "Rp.100.000", value: 100000),
                  ],
                ),
                ElevatedButton(
                  onPressed: () => transactionController.cashTransaction(),
                  child: Text("Check Out"),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
