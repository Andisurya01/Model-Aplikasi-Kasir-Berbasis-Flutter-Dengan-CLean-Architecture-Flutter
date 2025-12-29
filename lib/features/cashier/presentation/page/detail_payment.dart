import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transaction_controller.dart';
import '../widgets/order_id_card.dart';
import '../widgets/payment_summary.dart';

class DetailPayment extends StatefulWidget {
  DetailPayment({super.key});

  final TransactionController transactionController =
      Get.find<TransactionController>();

  String get id => transactionController.transactionId.value;

  @override
  State<DetailPayment> createState() => _DetailPaymentState();
}

class _DetailPaymentState extends State<DetailPayment> {
  @override
  void initState() {
    super.initState();
    // 🚀 Fetch data pertama kali
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.transactionController.fetchTransactionById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (widget.transactionController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final trx = widget.transactionController.transaction.value;
        if (trx == null) {
          return const Center(child: Text("Tidak ada data transaksi"));
        }

        return RefreshIndicator(
          onRefresh: () async {
            await widget.transactionController.fetchTransactionById(widget.id);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OrderIdCard(
                    orderId: trx.payment?.midtransOrderId,
                    paymentMethod: trx.payment?.issuer,
                    cashierName: trx.cashierName,
                    dateTime: trx.payment?.updatedAt,
                  ),
                  PaymentSummary(
                    total: trx.payment?.amountPaid,
                    amountPaid: trx.payment?.amountPaid,
                    change: trx.payment?.change,
                    items: trx.items,
                  ),
                  OutlinedButton(
                    onPressed: () async {
                      await widget.transactionController.fetchTransactionById(
                        widget.id,
                      );
                    },
                    child: const Text('Print'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Reset data transaksi
                      final transactionController =
                          Get.find<TransactionController>();
                      transactionController
                          .clearTransaction(); // Bikin method ini
                      transactionController.amountPaid.value = 0;

                      // Navigate dengan hapus semua kecuali main
                      Get.offNamedUntil(
                        '/cashier',
                        ModalRoute.withName('/main'),
                      );
                    },
                    child: const Text('Confirm Payment'),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
