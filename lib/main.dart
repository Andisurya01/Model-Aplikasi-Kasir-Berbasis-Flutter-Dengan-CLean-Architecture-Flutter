import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/app/bindings/app_binding.dart';
import 'package:project_skripsi/app/bindings/cashier_binding.dart';
import 'package:project_skripsi/app/bindings/inventory_binding.dart';
import 'package:project_skripsi/core/theme/theme.dart';
import 'package:project_skripsi/features/cashier/presentation/page/ProductGrid.dart';
import 'package:project_skripsi/features/cashier/presentation/page/detail_payment.dart';
import 'package:project_skripsi/features/inventory/presentation/pages/inventory.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      getPages: [
        GetPage(
          name: '/inventory',
          page: () => const Inventory(),
          binding: InventoryBinding(),
        ),
        GetPage(
          name: '/products',
          page: () => ProductGridPage(),
          binding: CashierBinding()
          // bisa tambahkan binding khusus kalau perlu
        ),
        GetPage(
          name: '/detail_payment',
          page: () => const DetailPayment(),
          binding: CashierBinding(),
        ),
      ],
      home: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed('/inventory'),
              child: const Text('Inventory'),
            ),
            ElevatedButton(
              onPressed: () => Get.toNamed('/products'),
              child: const Text('Cashier'),
            ),
            ElevatedButton(
              onPressed: () => Get.toNamed('/detail_payment'),
              child: const Text('Detail Payment'),
            ),
          ],
        ),
      ),
    );
  }
}
