import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
import 'package:project_skripsi/features/auth/data/repositories/api_login_repository.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';
import 'package:project_skripsi/features/auth/domain/usecase/checking_is_user_exist.dart';
import 'package:project_skripsi/features/auth/domain/usecase/login.dart';
import 'package:project_skripsi/features/auth/domain/usecase/request_otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/reset_password.dart';
import 'package:project_skripsi/features/auth/domain/usecase/verify_otp.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    //api
    Get.lazyPut(() => Dio(BaseOptions(baseUrl: AppCrucial.baseUrl)));
    Get.lazyPut<AuthApi>(() => AuthApi(Get.find<Dio>()));

    //repository
    Get.lazyPut<AuthRepository>(() => ApiAuthRepository(Get.find<AuthApi>()));

    // //service
    // Get.lazyPut<LocalStorageService>(
    //   () => LocalStorageService(Get.find<SharedPreferences>()),
    //   fenix: true,
    // );

    //usecase
    Get.lazyPut(() => Login(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(
      () => CheckingIsUserExist(Get.find<AuthRepository>()),
      fenix: true,
    );
    Get.lazyPut(() => RequestOtp(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => VerifyOtp(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => ResetPassword(Get.find<AuthRepository>()), fenix: true);

    //controller
    Get.lazyPut(
      () => AuthController(
        Get.find<Login>(),
        Get.find<LocalStorageService>(),
        Get.find<CheckingIsUserExist>(),
        Get.find<RequestOtp>(),
        Get.find<VerifyOtp>(),
        Get.find<ResetPassword>(),
      ),
      fenix: true,
    );
  }
}
