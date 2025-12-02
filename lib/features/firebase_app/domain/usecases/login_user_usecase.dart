import 'package:firebase_app/features/firebase_app/domain/repositories/auth_repository.dart';

class LoginUserUsecase {
  final AuthRepository repository;

  LoginUserUsecase(this.repository);

  Future<void> execute(String email, String password) {
    return repository.login(email, password);
  }
}
