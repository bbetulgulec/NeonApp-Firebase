import 'package:firebase_app/features/firebase_app/domain/repositories/auth_repository.dart';

class ResetPasswordUserUsecase {
  final AuthRepository repository;

  ResetPasswordUserUsecase(this.repository);

  Future<void> execute(String email) {
    return repository.resetPassword(email);
  }
}
