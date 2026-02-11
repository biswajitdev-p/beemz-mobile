part of 'otp_verify_view.dart';

class OtpVerifyProvider extends BaseProvider {
  TextEditingController otpController = TextEditingController();
  bool hasError = false;
  String errorText = "";
  String replaceEmailOrMobile = "";
  MobileData mobileData;
  int secondsRemaining = 30;
  bool enableResend = false;
  Timer? timer;

  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  OtpVerifyProvider(super.context, {required this.mobileData}) {
    Timer.run(() {
      if (mobileData.loginOrSignUp == LoginSignUpVerify.mobile) {
        mobileNumberReplace(
            number: mobileData.number!, countryCode: mobileData.countryCode!);
      } else {
        emailReplace(email: mobileData.email!);
      }
    });
  }

  void mobileNumberReplace(
      {required String number, required String countryCode}) {
    var replaceNumber = number.replaceRange(0, 7, "*****");
    replaceEmailOrMobile =
        S.current.decVerifyOtp("+$countryCode $replaceNumber");
  }

  void emailReplace({required String email}) {
    var replaceEmail = email.replaceRange(2, email.lastIndexOf("."), "****");
    replaceEmailOrMobile = S.current.decVerifyOtp(replaceEmail);
  }

  void onOtpChange(String text) {
    hasError = false;
    notifyListeners();
  }

  void onVerifyOtp() {
    //Log.debug(mobileData.verificationID ?? "");
    //Log.debug("GetUserComeFrom: ${mobileData.userComeFrom}");
    var mobile = (mobileData.number ?? "").trim();
    if (mobile.startsWith("0")) {
      final RegExp regexp = RegExp(r'^0+(?=.)');
      mobile = mobile.replaceAll(regexp, '');
    }

    if (mobileData.userComeFrom == UserComeFrom.resetPassword) {
      if (mobileData.isMobile) {
        verifyMobileOtp(
            code: otpController.text,
            verificationId: mobileData.verificationID ?? "");
      } else {
        var verifyOtp = VerifyOtpReq(
          otp: otpController.text,
          username: {
            UserNameType.email.index.toString(): mobileData.email!.trim(),
          },
          device: Platform.isAndroid ? 1 : 2,
        );

        processData<VerifyOtpResponse>(
          _authRepository.verifyOtp(verifyOtp),
          onSuccess: (data) {
            timer?.cancel();
            Navigator.of(context).pushReplacementNamed(
                NewPasswordView.routeName,
                arguments: data);
          },
        );
      }
    } else {
      if (mobileData.isMobile) {
        verifyMobileOtp(
            code: otpController.text,
            verificationId: mobileData.verificationID ?? "");
      } else {
        verifySignUpOtp(isFromEmail: true);
      }
    }

/*    var verifyOtp = VerifyOtpReq(
      otp: otpController.text,
      username: mobileData.loginOrSignUp == LoginSignUpVerify.mobile
          ? {
              UserNameType.mobile.index.toString(): "+${mobileData.countryCode}$mobile",
            }
          : {
              UserNameType.email.index.toString(): mobileData.email!.trim(),
            },
      device: Platform.isAndroid ? 1 : 2,
    );

    if (mobileData.userComeFrom == UserComeFrom.resetPassword) {
      processData<VerifyOtpResponse>(
        _authRepository.verifyOtp(verifyOtp),
        onSuccess: (data) {
          timer?.cancel();
          Navigator.of(context).pushReplacementNamed(NewPasswordView.routeName, arguments: data);
        },
        */ /*onFailure: (data) {
          timer!.cancel();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(data.message ?? "")));
          notifyListeners();
        },*/ /*
      );
    } else {
      processData<LoginResponse>(
        _authRepository.signupVerifyOTP(verifyOtp),
        onSuccess: (data) {
          pref.isLogin = true;
          pref.isGuestLogin = false;
          pref.userData = data.userData;
          timer?.cancel();
          Navigator.of(context).pushNamedAndRemoveUntil(MainView.routeName, (route) => false);
          notifyListeners();
        },
        */ /*onFailure: (data) {
          timer!.cancel();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(data.message ?? "")));
          notifyListeners();
        },*/ /*
      );
    }*/
  }

  Future<DataEvent<UserCredential>> verifyMobileOtp({
    required String code,
    required String verificationId,
  }) async {
    //Log.debug(code);
    //Log.debug(verificationId);
    handleLoader(true);
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationId, smsCode: code);
      var userCredentials =
          await FirebaseAuth.instance.signInWithCredential(credential);
      //Log.debug(userCredentials);
      var currentUserToken =
          (await FirebaseAuth.instance.currentUser?.getIdTokenResult())?.token;
      handleLoader(false);
      processData<FirebaseOTPResponse>(
          _authRepository.verifyFirebaseOtp(
              firebaseOTPRequest: FirebaseOTPRequest(
                  verificationToken: currentUserToken ?? "",
                  isForgot:
                      mobileData.userComeFrom == UserComeFrom.resetPassword,
                  device: mobileData.userComeFrom == UserComeFrom.resetPassword
                      ? (Platform.isAndroid ? 1 : 2)
                      : 0)), onSuccess: (data) {
        //Log.debug("Data are ::- ${data.token}");
        timer?.cancel();
        if (mobileData.userComeFrom == UserComeFrom.resetPassword) {
          Navigator.of(context).pushReplacementNamed(NewPasswordView.routeName,
              arguments: VerifyOtpResponse(token: data.token));
        } else {
          verifySignUpOtp(isFromEmail: false);
        }
      });
      //Log.debug("currentUserToken : $currentUserToken");
      return SuccessEvent(userCredentials);
    } on Exception catch (exception) {
      handleLoader(false);
      //Log.debug("error");
      //Log.debug((exception as FirebaseAuthException).message);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(/*(exception).message ?? */ S
              .of(context)
              .otpIncorrectOrSomeThingWentWrong)));
      return FailureEvent(exception as ApiException);
    }
  }

  void resendOtp() {
    if (mobileData.isMobile) {
      resendFirebaseOTP();
    } else {
      var getOtpReq = GetOtpReq(
        username: mobileData.loginOrSignUp == LoginSignUpVerify.mobile
            ? {
                UserNameType.mobile.index.toString():
                    "+${mobileData.countryCode}${mobileData.number!.trim()}",
              }
            : {
                UserNameType.email.index.toString(): mobileData.email!.trim(),
              },
        device: Platform.isAndroid ? 1 : 2,
        reason: mobileData.userComeFrom == UserComeFrom.resetPassword
            ? ResendOtpType.forForgotPassword.name
            : ResendOtpType.forSignUp.name,
      );

      processData(_authRepository.resendOtp(getOtpReq), showLoading: true,
          onSuccess: (data) {
        onResendSuccess();
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void verifySignUpOtp({required bool isFromEmail}) {
    var verifyOtp = VerifyOtpReq(
      otp: isFromEmail ? otpController.text : "",
      username: isFromEmail
          ? {
              UserNameType.email.index.toString(): mobileData.email!.trim(),
            }
          : {
              UserNameType.mobile.index.toString():
                  "+${mobileData.countryCode}${checkMobileNumber((mobileData.number ?? "").trim())}",
            },
      device: Platform.isAndroid ? 1 : 2,
    );
    processData<LoginResponse>(
      _authRepository.signupVerifyOTP(verifyOtp),
      onSuccess: (data) {
        onSignUpSuccess(data);
      },
      showErrorMsg: true,
      onFailure: (exception) => commonSnackBar(
          "incorrect OTP. please check the number and try again."),
    );
  }

  void onSignUpSuccess(LoginResponse? data) {
    pref.isLogin = true;
    pref.isGuestLogin = false;
    pref.userData = data?.userData;
    if (data?.isVerify == 1) {
      pref.isVerifyShow = true;
    } else {
      pref.isVerifyShow = false;
    }
    timer?.cancel();
    Navigator.of(context)
        .pushNamedAndRemoveUntil(MainView.routeName, (route) => false);
    notifyListeners();
  }

  commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  Future<void> resendFirebaseOTP() async {
    context.hideKeyboard();
    handleLoader(true);
    sendVerificationCode(
      mobileNumber:
          '+${mobileData.countryCode}${checkMobileNumber((mobileData.number ?? "").trim())}',
      onCodeSent: (String verificationId) {
        handleLoader(false);
        mobileData = mobileData.copyWith(verificationID: verificationId);
        notifyListeners();
        onResendSuccess();
      },
      onError: (exception) {
        handleLoader(false);
      },
    );
  }

  void onResendSuccess() {
    otpController.clear();
    secondsRemaining = 30;
    enableResend = false;
    hasError = false;
    notifyListeners();
  }

  int getPinBoxLength() {
    return mobileData.isMobile ? 6 : 6;
  }
}

class MobileData {
  final String? number;
  final String? countryCode;
  final String? email;
  final String? verificationID;
  final bool isMobile;
  final LoginSignUpVerify loginOrSignUp;
  final UserComeFrom userComeFrom;

  const MobileData({
    this.number,
    this.countryCode,
    this.email,
    this.verificationID,
    this.isMobile = true,
    required this.loginOrSignUp,
    required this.userComeFrom,
  });

  MobileData copyWith({
    String? number,
    String? countryCode,
    String? email,
    String? verificationID,
    bool? isMobile,
    LoginSignUpVerify? loginOrSignUp,
    UserComeFrom? userComeFrom,
  }) {
    return MobileData(
      number: number ?? this.number,
      countryCode: countryCode ?? this.countryCode,
      email: email ?? this.email,
      verificationID: verificationID ?? this.verificationID,
      isMobile: isMobile ?? this.isMobile,
      loginOrSignUp: loginOrSignUp ?? this.loginOrSignUp,
      userComeFrom: userComeFrom ?? this.userComeFrom,
    );
  }
}
