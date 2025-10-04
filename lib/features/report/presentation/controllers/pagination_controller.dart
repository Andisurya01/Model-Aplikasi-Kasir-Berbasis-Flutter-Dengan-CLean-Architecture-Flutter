import 'package:get/get.dart';

class PaginationController extends GetxController {
  final currentPage = 1.obs;
  final totalPages = 5.obs; // misalnya ada 5 halaman, bisa di-set dinamis

  void nextPage() {
    if (currentPage.value < totalPages.value) {
      currentPage.value++;
    }
  }

  void prevPage() {
    if (currentPage.value > 1) {
      currentPage.value--;
    }
  }
}
