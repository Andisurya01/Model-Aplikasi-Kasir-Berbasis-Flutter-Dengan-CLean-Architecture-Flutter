import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Global Dio (bisa dipakai semua API)
    Get.lazyPut(
      () => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)),
      fenix: true,
    );
    Get.lazyPut(
      () => LocalStorageService(Get.find<SharedPreferences>()),
      fenix: true,
    );
  }
}
