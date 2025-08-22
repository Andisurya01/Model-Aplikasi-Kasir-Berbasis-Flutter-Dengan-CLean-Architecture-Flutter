import 'package:dio/dio.dart';
import 'package:project_skripsi/core/constant/crucial.dart';

class DioProvider {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppCrucial.baseUrl, // BASE_URL
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    // Logging ringan (opsional, tetap minimal lib karena bawaan Dio)
    dio.interceptors.add(LogInterceptor(responseBody: false));
    return dio;
  }
}
