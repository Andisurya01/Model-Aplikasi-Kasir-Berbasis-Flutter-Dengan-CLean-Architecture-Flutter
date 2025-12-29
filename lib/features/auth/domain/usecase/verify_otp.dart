import '../entities/otp.dart';
import '../repositories/auth_repository.dart';

class VerifyOtp {
  AuthRepository repository;

  VerifyOtp(this.repository);

  Future<OtpEntity> call(OtpEntity otp) async {
    return await repository.verifyOtp(otp);
  }
}
