abstract class AuthRepository {
  Future<void> register(String email, String password);
  Future<void> login(String email, String password);
  Future<void> resetPassword(String email);
  Future<void> signOut();
  Future<void> loginWithMail(String email);
}
