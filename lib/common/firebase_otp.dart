import 'package:firebase_auth/firebase_auth.dart';
import 'package:helpers/helpers.dart';

Future<void> sendVerificationCode({
  required String mobileNumber,
  required Function(String verificationId) onCodeSent,
  required Function(FirebaseAuthException authException) onError,
}) async {
  //Log.debug("MobileNumber: $mobileNumber");
  FirebaseAuth.instance.verifyPhoneNumber(
    phoneNumber: mobileNumber,
    verificationCompleted: (PhoneAuthCredential credential) {
     // Log.debug("verificationCompleted");
    },
    verificationFailed: onError,
    codeSent: (String verificationId, int? forceResendingToken) {
      onCodeSent(verificationId);
    },
    codeAutoRetrievalTimeout: (String verificationId) {},
  );

  /*try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: "bhavesh@mailinator.com",
        password: "12345678",
      );
    } on FirebaseAuthException catch (e) {
      Log.debug('FirebaseAuthExceptionEmail: ${e.code}');
      if (e.code == 'weak-password') {
        Log.debug('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        Log.debug('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }*/
}
