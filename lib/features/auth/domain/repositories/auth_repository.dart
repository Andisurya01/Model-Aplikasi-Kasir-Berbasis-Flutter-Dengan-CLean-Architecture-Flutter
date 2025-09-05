import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';

abstract class AuthRepository {
  Future<Auth> login(Auth auth);
  Future<void> checkIsUserExist(String email);
  Future<OtpEntity> requestOtp(String email);
  Future<OtpEntity> verifyOtp(OtpEntity otp);
  Future<Auth> resetPassword(Auth auth);
}
