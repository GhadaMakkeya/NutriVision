
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth;

  FirebaseAuthService(this._auth);

  User? get currentUser => _auth.currentUser;

  bool get isLoggedIn => currentUser != null;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Email & Password Login
  Future<UserCredential> login({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Register
  Future<UserCredential> register({
    required String email,
    required String password,
  }) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Google / Social Authentication
  Future<UserCredential> signInWithCredential(
    AuthCredential credential,
  ) {
    return _auth.signInWithCredential(credential);
  }

  // Logout
  Future<void> logout() {
    return _auth.signOut();
  }

  // Password Reset
  Future<void> sendResetPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  // Email Verification
  Future<void> verifyEmail() async {
    final user = currentUser;

    if (user == null || user.emailVerified) return;

    await user.sendEmailVerification();
  }

  // Reload User
  Future<User?> reloadUser() async {
    await currentUser?.reload();
    return currentUser;
  }

  // Delete Account
  Future<void> deleteAccount() async {
    final user = currentUser;

    if (user == null) return;

    await user.delete();
  }
}
