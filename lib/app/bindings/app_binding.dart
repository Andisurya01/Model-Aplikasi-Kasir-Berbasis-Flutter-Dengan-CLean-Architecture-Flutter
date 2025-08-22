import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:project_skripsi/core/constant/crucial.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Global Dio (bisa dipakai semua API)
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
  }
}
