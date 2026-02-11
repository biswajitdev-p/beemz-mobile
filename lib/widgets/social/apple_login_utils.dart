/*

import 'package:firebase_auth/firebase_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:wise/generated/l10n.dart';
import 'package:wise/utils/common_utils.dart';

import 'social_login_util.dart';

/// [AppleLoginUtils]
/// Helper class for easily implementing apple login with [FirebaseAuth]
class AppleLoginUtils extends SocialLoginUtil {
  static final _instance = AppleLoginUtils._();

  factory AppleLoginUtils() => _instance;

  AppleLoginUtils._();

  @override
  Future<bool> get isSignedIn => throw UnimplementedError();

  @override
  Future<UserCredential?> handleSignIn() async {
    bool isAvailable = await SignInWithApple.isAvailable();
    if (isAvailable) {
      var appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final credential = OAuthProvider("apple.com").credential(idToken: appleCredential.identityToken);
      var userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      signOut();
      return userCredential;
    } else {
      CommonUtils.showErrorDialog(S.current.errorAppleSignInNotAvailable);
    }
  }

  @override
  Future<void> signOut() async {
    return FirebaseAuth.instance.signOut();
  }
}
*/
