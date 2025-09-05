import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';

class CheckingIsUserExist {
  final AuthRepository authRepository;

  CheckingIsUserExist(this.authRepository);

  Future<void> call(String email) async {
    return await authRepository.checkIsUserExist(email);
  }
}
