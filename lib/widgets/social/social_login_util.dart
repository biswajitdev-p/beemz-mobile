import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:beemz/widgets/widgets.dart';

abstract class SocialLoginUtil {
  Future<bool> get isSignedIn;

  Future<UserCredential?> signIn(BuildContext context) async {
    // LoadingDialog.instance.show();
    try {
      var credentials = await handleSignIn();
      // Log.debug("UserCredential -> $credentials");
      return credentials;
    } on FirebaseAuthException catch (authException) {
      // Log.debug(authException.message);
      if (authException.message != null) {
        Timer.run(() {
          LoadingDialog();
          //Log.debug(authException.message);
          // showErrorDialog(authException.message!);
        });
      }
    } on Exception catch (e) {
    //  Log.debug(e);
    } finally {
      //LoadingDialog.instance.dismiss();
      LoadingDialog();
    }
    return null;
  }

  Future<void> signOut();

  @protected
  Future<UserCredential?> handleSignIn();
}
