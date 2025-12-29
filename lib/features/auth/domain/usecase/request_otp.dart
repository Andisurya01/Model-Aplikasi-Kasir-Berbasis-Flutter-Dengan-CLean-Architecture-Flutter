import '../entities/otp.dart';

import '../repositories/auth_repository.dart';

class RequestOtp {
  AuthRepository repository;

  RequestOtp(this.repository);

  Future<OtpEntity> call(String email) async {
    return await repository.requestOtp(email);
  }
}
