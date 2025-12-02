import 'package:firebase_app/features/firebase_app/data/repositories/firebase_auth_repository.dart';

class SignoutUserUsecase {
  final FirebaseAuthRepository repository;

  SignoutUserUsecase(this.repository);

  Future<void> execute() {
    return repository.signOut();
  }
}
