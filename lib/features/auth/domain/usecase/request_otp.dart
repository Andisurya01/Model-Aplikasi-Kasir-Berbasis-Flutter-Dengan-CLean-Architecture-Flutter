import 'package:project_skripsi/features/auth/domain/entities/otp.dart';

import '../repositories/auth_repository.dart';

class RequestOtp {
  AuthRepository repository;

  RequestOtp(this.repository);

  Future<OtpEntity> call(String email) async {
    return await repository.requestOtp(email);
  }
}
