import 'package:firebase_app/features/firebase_app/domain/repositories/auth_repository.dart';

class CreateUserUsecase {
  final AuthRepository repository;

  CreateUserUsecase(this.repository);

  Future<void> execute(String email, String password) {
    return repository.register(email, password);
  }
}
