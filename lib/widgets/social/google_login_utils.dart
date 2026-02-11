import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'social_login_util.dart';

/// [GoogleLoginUtils]
/// Helper class for easily implementing google login with [FirebaseAuth]
class GoogleLoginUtils extends SocialLoginUtil {
  static final _instance = GoogleLoginUtils._();

  factory GoogleLoginUtils() => _instance;

  GoogleLoginUtils._();

  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  Future<bool> get isSignedIn => _googleSignIn.isSignedIn();

  @override
  Future<UserCredential?> handleSignIn() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser != null) {
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      var userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      signOut();
      return userCredential;
    }
    return null;
  }

  @override
  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    await _googleSignIn.signOut();
  }
}
