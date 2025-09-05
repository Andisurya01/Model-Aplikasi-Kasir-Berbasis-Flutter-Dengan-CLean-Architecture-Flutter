import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';
class PaymentWebView extends StatefulWidget {
  final String paymentUrl;
  const PaymentWebView({super.key, required this.paymentUrl});

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  final trxController = Get.find<TransactionController>();

  late final WebViewController webViewCtrl;

  @override
  void initState() {
    super.initState();

    webViewCtrl = WebViewController()
  ..setJavaScriptMode(JavaScriptMode.unrestricted)
  ..setNavigationDelegate(
    NavigationDelegate(
      onNavigationRequest: (request) {
        print("Navigating to: ${request.url}");

        // if (request.url.contains("${AppCrucial.baseUrl}/api/transactions/midtrans/success")) {
        //   Get.offAll(() => DetailPayment());
        //   return NavigationDecision.prevent;
        // }

        // if (request.url.contains("${AppCrucial.baseUrl}/api/transactions/midtrans/failed")) {
        //   Get.offAll(() => DetailPayment());
        //   return NavigationDecision.prevent;
        // }

        // if (request.url.contains("${AppCrucial.baseUrl}/api/transactions/midtrans/pending")) {
        //   Get.offAll(() => DetailPayment());
        //   return NavigationDecision.prevent;
        // }

        return NavigationDecision.navigate;
      },
    ),
  )
  ..loadRequest(Uri.parse(widget.paymentUrl));

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Midtrans Payment")),
      body: WebViewWidget(controller: webViewCtrl),
    );
  }
}

