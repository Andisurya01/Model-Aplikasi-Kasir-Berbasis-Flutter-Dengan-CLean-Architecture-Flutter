import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';

class Login {
  AuthRepository authRepository;

  Login(this.authRepository);

  Future<Auth> call(Auth auth) async {
    return await authRepository.login(auth);
  }
}
