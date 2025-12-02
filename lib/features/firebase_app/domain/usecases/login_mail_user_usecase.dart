import 'package:firebase_app/features/firebase_app/data/repositories/firebase_auth_repository.dart';

class LoginMailUserUsecase {
  final FirebaseAuthRepository repository;

  LoginMailUserUsecase(this.repository);

  Future<void> execute(String email) {
    return repository.loginWithMail(email);
  }
}
