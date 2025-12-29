import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/app/bindings/auth_binding.dart';
import 'package:project_skripsi/app/bindings/cashier_binding.dart';
import 'package:project_skripsi/app/bindings/category_binding.dart';
import 'package:project_skripsi/app/bindings/dashboard_binding.dart';
import 'package:project_skripsi/app/bindings/inventory_binding.dart';
import 'package:project_skripsi/app/bindings/report_binding.dart';
import 'package:project_skripsi/core/pages/splash_screen.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/theme/theme.dart';
import 'package:project_skripsi/features/auth/presentation/pages/email_verification.dart';
import 'package:project_skripsi/features/auth/presentation/pages/login.dart';
import 'package:project_skripsi/features/auth/presentation/pages/otp.dart';
import 'package:project_skripsi/features/auth/presentation/pages/reset_password.dart';
import 'package:project_skripsi/features/cashier/presentation/page/ProductGrid.dart';
import 'package:project_skripsi/features/cashier/presentation/page/detail_payment.dart';
import 'package:project_skripsi/features/cashier/presentation/page/history_transaction.dart';
import 'package:project_skripsi/features/cashier/presentation/page/payment_cash.dart';
import 'package:project_skripsi/features/category/presentation/pages/category.dart';
import 'package:project_skripsi/features/inventory/presentation/pages/create_product.dart';
import 'package:project_skripsi/features/inventory/presentation/pages/detail_product.dart';
import 'package:project_skripsi/features/inventory/presentation/pages/edit_product.dart';
import 'package:project_skripsi/features/inventory/presentation/pages/inventory.dart';
import 'package:project_skripsi/features/dashboard/presentation/pages/home.dart';
import 'package:project_skripsi/features/report/presentation/pages/date_range_dropdown.dart';
import 'package:project_skripsi/features/report/presentation/pages/product/product.dart';
import 'package:project_skripsi/features/report/presentation/pages/revenue/revenue.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final socketService = SocketService();
  socketService.connect();
  Get.put(socketService, permanent: true);
  final prefs = await SharedPreferences.getInstance();
  await initializeDateFormatting('id_ID', null);


  Get.put(LocalStorageService(prefs), permanent: true);
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialBinding: AuthBinding(),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(
          name: '/main',
          page: () => Home(),
          bindings: [DashboardBinding(),CategoryBinding(), CashierBinding(), InventoryBinding(), AuthBinding()],
        ),
        GetPage(
          name: '/inventory',
          page: () => const Inventory(),
          bindings: [InventoryBinding(), CashierBinding(), CategoryBinding()],
        ),
        GetPage(
          name: '/inventory/detail/:id',
          page: () => const DetailProductInventory(),
          bindings: [InventoryBinding(), CategoryBinding()],
        ),
        GetPage(
          name: '/inventory/create',
          page: () => const CreateProductPage(),
          bindings: [InventoryBinding()],
        ),
        GetPage(
          name: '/inventory/edit/:id',
          page: () => const EditProductPage(),
          bindings: [InventoryBinding()],
        ),
        GetPage(
          name: '/cashier',
          page: () => ProductGridPage(),
          bindings: [CashierBinding(), AuthBinding(), CategoryBinding()],
        ),
        GetPage(
          name: '/history_transaction',
          page: () => HistoryTransactionPage(),
          bindings: [CashierBinding(), AuthBinding()],
        ),
        GetPage(
          name: '/detail_payment',
          page: () => DetailPayment(),
          binding: CashierBinding(),
        ),
        GetPage(
          name: '/payment/cash',
          page: () => PaymentCashPage(),
          bindings : [CashierBinding(), AuthBinding()],
        ),
        GetPage(
          name: '/login',
          page: () => LoginPage(),
          binding: AuthBinding(),
        ),
        GetPage(
          name: '/verification_email',
          page: () => EmailVerificationPage(),
          binding: AuthBinding(),
        ),
        GetPage(name: '/otp', page: () => OtpPage(), binding: AuthBinding()),
        GetPage(name: '/reset_password', page: () => ResetPasswordPage(),binding: AuthBinding()),
        GetPage(
          name: '/report/revenue',
          page: () => RevenueReport(),
          bindings: [ReportBinding()],
        ),
        GetPage(
          name: '/report/product',
          page: () => ProductReport(),
          binding: ReportBinding(),
        ),
        GetPage(name: '/date_range', page: () => const DateRangeDropdown()),
        GetPage(
          name: '/category',
          page: () => const CategoryPage(),
          binding: CategoryBinding(),
        ),
        
      ],
    );
  }
}
