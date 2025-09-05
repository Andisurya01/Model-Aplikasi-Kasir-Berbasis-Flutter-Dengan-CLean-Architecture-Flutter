import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/feedback.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/checking_is_user_exist.dart';
import 'package:project_skripsi/features/auth/domain/usecase/login.dart';
import 'package:project_skripsi/features/auth/domain/usecase/request_otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/reset_password.dart';
import 'package:project_skripsi/features/auth/domain/usecase/verify_otp.dart';

class AuthController extends GetxController {
  final LocalStorageService storage;
  final Login loginUseCase;
  final CheckingIsUserExist checkingIsUserExist;
  final RequestOtp requestOtpUsecase;
  final VerifyOtp verifyOtpUsecase;
  final ResetPassword resetPasswordUsecase;

  AuthController(
    this.loginUseCase,
    this.storage,
    this.checkingIsUserExist,
    this.requestOtpUsecase,
    this.verifyOtpUsecase,
    this.resetPasswordUsecase,
  );

  final isLoading = false.obs;
  final isLoggedIn = false.obs;
  final errorMessage = ''.obs;
  final email = "".obs;
  final otp = "".obs;

  @override
  void onInit() {
    super.onInit();
    checkToken();
  }

  void checkToken() {
    final token = storage.getToken();
    final loggedIn = storage.isLoggedIn();
    print(token);
    print(loggedIn);
    if (token != null && loggedIn) {
      isLoggedIn.value = true;
    }
  }

  void login(String email, String password) async {
    isLoading.value = true;
    try {
      final auth = await loginUseCase.call(
        Auth(email: email, password: password),
      );

      if (auth.status == 'LOGIN SUCCESS') {
        await storage.saveToken(auth.token!);
        await storage.setLoggedIn(true);
        isLoggedIn.value = true;
        Get.offAllNamed('/main');
      } else {
        // backend balikin 200 tapi status gagal
        errorMessage.value = auth.message ?? 'Login gagal';
      }
    } on ApiFailure catch (e) {
      // ini nangkap error dari Dio (401, 404, dll)
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
      errorMessage.value = e.message;
    } catch (e) {
      // fallback kalau ada error lain
      errorMessage.value = 'Terjadi kesalahan tidak terduga';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkEmail(String email) async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      await checkingIsUserExist(email);
      // print(response);
      // kalau sukses → lanjut ke UI berikutnya
      Get.snackbar("Sukses", "User ditemukan");
    } on ApiFailure catch (e) {
      // tangkap error custom
      errorMessage.value = e.message;
      Get.snackbar("Error", e.message);
    } catch (e) {
      // fallback error lain
      errorMessage.value = "Terjadi kesalahan tak terduga";
      Get.snackbar("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> requestOtp() async {
    isLoading.value = true;
    try {
      final result = await requestOtpUsecase(email.value);
      Get.snackbar("Success", result.message ?? "OTP sent!");
      Get.toNamed("/otp");
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
    } catch (e) {
      AppFeedback.showDialog(title: "Unexpected Error", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp() async {
    isLoading.value = true;
    try {
      final otpEntity = OtpEntity(email: email.value, code: otp.value);
      final result = await verifyOtpUsecase(otpEntity);

      Get.snackbar("Success", result.message ?? "OTP verified!");
      Get.toNamed("/reset_password"); // atau redirect ke halaman reset password
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
    } catch (e) {
      AppFeedback.showDialog(title: "Unexpected Error", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword(String password) async {
    isLoading.value = true;
    try {
      final result = await resetPasswordUsecase(
        Auth(email: email.value, password: password),
      );
      print(result.status);
      if (result.status == "PASSWORD RESET SUCCESS") {
        Get.snackbar("Success", result.message ?? "Password reset successful!");
        Get.offAllNamed('/login');
      }
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
    } catch (e) {
      AppFeedback.showDialog(title: "Unexpected Error", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    storage.clearToken();
    storage.setLoggedIn(false);
    isLoggedIn.value = false;
    Get.offAllNamed('/login');
  }
}
