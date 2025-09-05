import 'package:get/get.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_revenue_today_usecase.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_top_product_usecase.dart';

class DashboardController extends GetxController {
  DashboardController(this.getTopProductUsecase, this.getRevenueTodayUsecase);
  final GetTopProductUsecase getTopProductUsecase;
  final GetRevenueTodayUsecase getRevenueTodayUsecase;

  final topProducts = <Product>[].obs;
  final isLoading = false.obs;

  final revenueToday = 0.obs ;

  @override
  void onInit() {
    super.onInit();
    fetchTopProducts();
    fetchRevenueToday();
    _initSocketListeners();
  }

  void _initSocketListeners() {
    final socket = Get.find<SocketService>().socket;

    socket?.on("transaction midtrans created", (data) {
      print("📦 Socket event: transaction midtrans created → $data");
      fetchTopProducts();
      fetchRevenueToday();
    });
  }

  void fetchTopProducts() async {
    try {
      final products = await getTopProductUsecase(
        startDate: '2023-01-01',
        endDate: '2025-12-31',
      );
      print(topProducts.length);
      this.topProducts.value = products;
    } catch (e) {
      print('Error fetching top products: $e');
    }
  }

  void fetchRevenueToday() async {
    try {
      final revenue = await getRevenueTodayUsecase();
      print(revenue);
      revenueToday.value = revenue.total;
      print('Revenue today: ${revenue.total}');
    } catch (e) {
      print('Error fetching revenue today: $e');
    }
  }
}
