import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import '../models/auth_model.dart';
import '../../domain/entities/otp.dart';

class AuthApi {
  final Dio dio;
  AuthApi(this.dio);

  Future<dynamic> login(AuthModel authModel) async {
    try {
      final response = await dio.post('/auth/login', data: authModel.toJson());
      print('test api${response.data['data']['user']}');
      return response.data;
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;
      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }
      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<void> checkIsUserExist(String email) async {
    try {
      final response = await dio.get('/users/email/$email');
      print("DEBUG: Check user exist response $response");
      print(response.statusCode);
      if (response.statusCode == 200) {
        return; // user exists
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unknown error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      String msg;
      final data = e.response?.data;

      if (data is Map && data.containsKey("message")) {
        msg = data["message"];
      } else if (data is String) {
        msg = data;
      } else {
        msg = e.message ?? "Unknown error";
      }

      throw ApiFailure(msg, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }

  Future<OtpEntity> requestOtp(String email) async {
    try {
      final res = await dio.post("/auth/otp/generate", data: {"email": email});

      if (res.statusCode == 200 || res.statusCode == 201) {
        return OtpEntity(
          email: email,
          status: "success",
          message: res.data["message"] ?? "OTP sent successfully",
        );
      } else {
        throw ApiFailure(
          res.data["message"] ?? "Unexpected error",
          statusCode: res.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ApiFailure(
          e.response?.data["message"] ?? "Request failed",
          statusCode: e.response?.statusCode,
        );
      } else {
        throw ApiFailure("Network error: ${e.message}");
      }
    }
  }

  Future<OtpEntity> verifyOtp(OtpEntity otp) async {
    try {
      final res = await dio.post(
        "/auth/otp/verify",
        data: {"email": otp.email, "code": otp.code},
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        return OtpEntity(
          email: otp.email,
          code: otp.code,
          status: "success",
          message: res.data["message"] ?? "OTP verified successfully",
        );
      } else {
        throw ApiFailure(
          res.data["message"] ?? "Unexpected error",
          statusCode: res.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ApiFailure(
          e.response?.data["message"] ?? "Verification failed",
          statusCode: e.response?.statusCode,
        );
      } else {
        throw ApiFailure("Network error: ${e.message}");
      }
    }
  }

  Future<dynamic> resetPassword(AuthModel auth) async {
    try {
      final response = await dio.post(
        '/users/reset_password',
        data: auth.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        return response.data;
      } else {
        throw ApiFailure(
          response.data["message"] ?? "Unexpected error",
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan. Coba lagi.';
      final status = e.response?.statusCode;

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        message = data['message'].toString();
      } else if (e.message != null) {
        message = e.message!;
      }

      throw ApiFailure(message, statusCode: status);
    } catch (_) {
      throw ApiFailure('Gagal terhubung ke server');
    }
  }
}
