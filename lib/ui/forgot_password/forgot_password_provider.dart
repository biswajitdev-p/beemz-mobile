part of 'forgot_password_view.dart';

class ForgotPasswordProvider extends BaseProvider {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  bool isForgotWithMobile = true;
  Country country;

  ForgotPasswordProvider(super.context, {required this.country});

  void onBackClick() {
    Navigator.of(context).pop();
  }

  void onNext() {
    if (formKey.currentState!.validate()) {
      var mobile = checkMobileNumber(mobileController.text.trim());
      /*if (mobile.startsWith("0")) {
        final RegExp regexp = RegExp(r'^0+(?=.)');
        mobile = mobile.replaceAll(regexp, '');
      }*/

      if (isForgotWithMobile) {
        var userName = getName();
        processData(_authRepository.checkMobileExistOrNot(userName: userName,isAvailable: 1,), onSuccess: (data) {
          handleLoader(true);
          sendVerificationCode(
            mobileNumber: "+${country.phoneCode}$mobile",
            onCodeSent: (verificationID) {
              handleLoader(false);
            //  Log.debug("GetVerificationId: $verificationID");
              var mobileData = MobileData(
                  number: mobile,
                  countryCode: country.phoneCode,
                  loginOrSignUp: LoginSignUpVerify.mobile,
                  userComeFrom: UserComeFrom.resetPassword,
                  isMobile: true,
                  verificationID: verificationID);
              Navigator.of(context).pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
            },
            onError: (exception) {
              handleLoader(false);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${exception.message}")));
            //  Log.debug("SendVerificationCodeException: ${exception.message}");
           //   Log.debug("SendVerificationCodeException: $exception");
            },
          );
        });
      } else {
        var getOtpReq = GetOtpReq(
          username: {
            UserNameType.email.index.toString(): emailController.text.trim(),
          },
          device: Platform.isAndroid ? 1 : 2,
          reason: ResendOtpType.forForgotPassword.name,
        );
        processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
          var mobileData = MobileData(
              email: emailController.text.toString().trim(),
              loginOrSignUp: LoginSignUpVerify.email,
              userComeFrom: UserComeFrom.resetPassword,
              isMobile: false);
          Navigator.of(context).pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
        });
      }

      /*var getOtpReq = GetOtpReq(
        username: isForgotWithMobile
            ? {
                UserNameType.mobile.index.toString(): "+${country.phoneCode}$mobile",
              }
            : {
                UserNameType.email.index.toString(): emailController.text.trim(),
              },
        device: Platform.isAndroid ? 1 : 2,
        reason: ResendOtpType.forForgotPassword.name,
      );

      processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
        if (isForgotWithMobile) {
          var mobileData = MobileData(
            number: mobile,
            countryCode: country.phoneCode,
            loginOrSignUp: LoginSignUpVerify.mobile,
            userComeFrom: UserComeFrom.resetPassword,
          );
          Navigator.of(context).pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
        } else {
          var mobileData = MobileData(
            email: emailController.text.toString().trim(),
            loginOrSignUp: LoginSignUpVerify.email,
            userComeFrom: UserComeFrom.resetPassword,
          );
          Navigator.of(context).pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
        }
      });*/
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void forgotPasswordChange() {
    isForgotWithMobile = !isForgotWithMobile;
    notifyListeners();
  }

  getName() {
    var mobile = checkMobileNumber(mobileController.text.trim());
    return {
      UserNameType.mobile.index.toString(): "+${country.phoneCode}$mobile",
    };
  }

/*  Future<void> sendVerificationCode({
    required String mobileNumber,
    required Function(String verificationId) onCodeSent,
    required Function(FirebaseAuthException authException) onError,
  }) async {
    Log.debug("MobileNumber: $mobileNumber");
    FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: mobileNumber,
      verificationCompleted: (PhoneAuthCredential credential) {
        Log.debug("verificationCompleted");
      },
      verificationFailed: onError,
      codeSent: (String verificationId, int? forceResendingToken) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );

    */ /*try {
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
    }*/ /*

  }*/
}
