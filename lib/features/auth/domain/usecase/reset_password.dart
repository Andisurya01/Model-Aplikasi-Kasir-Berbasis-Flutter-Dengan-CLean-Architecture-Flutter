import '../entities/auth.dart';
import '../repositories/auth_repository.dart';

class ResetPassword {
  AuthRepository authRepository;

  ResetPassword(this.authRepository);

  Future<Auth> call(Auth auth) async {
    return await authRepository.resetPassword(auth);
  }
}