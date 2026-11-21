
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInService {
  GoogleSignInService({
    GoogleSignIn? googleSignIn,
  }) : _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final GoogleSignIn _googleSignIn;

  Future<void>? _initialization;

  Future<void> initialize() {
    return _initialization ??= _googleSignIn.initialize();
  }

  Future<String> getIdToken() async {
    await initialize();

    if (!_googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError(
        'Google authentication is not supported on this platform.',
      );
    }

    final googleUser = await _googleSignIn.authenticate();

    final idToken = googleUser.authentication.idToken;

    if (idToken == null || idToken.isEmpty) {
      throw const FormatException(
        'Google Sign-In returned an empty ID token.',
      );
    }

    return idToken;
  }

  Future<void> signOut() async {
    await initialize();
    await _googleSignIn.signOut();
  }
}
