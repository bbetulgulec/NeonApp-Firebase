import 'package:firebase_app/features/firebase_app/domain/repositories/auth_repository.dart';
import 'package:firebase_app/features/firebase_app/domain/entity/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Future<Users> register(String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await credential.user!.sendEmailVerification();

    return Users(uid: credential.user!.uid, email: email, password: password);
  }

  @override
  Future<Users> login(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return Users(
      uid: credential.user!.uid,
      email: credential.user!.email ?? email,
      password: password,
    );
  }

  @override
  Future<void> loginWithMail(String email) async {
    final actionCodeSettings = ActionCodeSettings(
      url: 'https://neonapp-7c3ae.firebaseapp.com',
      handleCodeInApp: true,
      androidPackageName: "com.example.firebase_app",
      androidInstallApp: true,
      androidMinimumVersion: '21',
    );

    await _auth.sendSignInLinkToEmail(
      email: email,
      actionCodeSettings: actionCodeSettings,
    );
  }

  @override
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
