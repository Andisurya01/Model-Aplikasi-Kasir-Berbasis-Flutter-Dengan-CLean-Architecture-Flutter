import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';

class ResetPassword {
  AuthRepository authRepository;

  ResetPassword(this.authRepository);

  Future<Auth> call(Auth auth) async {
    return await authRepository.resetPassword(auth);
  }
}