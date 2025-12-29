import '../entities/auth.dart';
import '../repositories/auth_repository.dart';

class Login {
  AuthRepository authRepository;

  Login(this.authRepository);

  Future<Auth> call(Auth auth) async {
    return await authRepository.login(auth);
  }
}
