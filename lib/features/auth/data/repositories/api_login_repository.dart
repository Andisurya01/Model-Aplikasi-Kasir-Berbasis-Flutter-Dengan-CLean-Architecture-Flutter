import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
import 'package:project_skripsi/features/auth/data/models/auth_model.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';

class ApiAuthRepository implements AuthRepository {
  final AuthApi authApi;

  ApiAuthRepository(this.authApi);

  @override
  Future<Auth> login(Auth auth) async {
    final model = AuthModel(email: auth.email, password: auth.password);
    final response = await authApi.login(model);
    return Auth(
      username: response.username,
      password: response.password,
      email: response.email,
      token: response.token,
      message: response.message,
      status: response.status,
    );
  }

  @override
  Future<void> checkIsUserExist(String email) async {
    return await authApi.checkIsUserExist(email);
  }

  @override
  Future<OtpEntity> requestOtp(String email) async {
    return await authApi.requestOtp(email);
  }

  @override
  Future<OtpEntity> verifyOtp(OtpEntity otp) async {
    return await authApi.verifyOtp(otp);
  }

  @override
  Future<Auth> resetPassword(Auth auth) async {
    final model = AuthModel(email: auth.email, password: auth.password);
    final response = await authApi.resetPassword(model);
    return Auth(
      password: response.password,
      email: response.email,
      message: response.message,
      status: response.status,
    );
  }
}
