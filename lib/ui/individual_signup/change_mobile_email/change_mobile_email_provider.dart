part of 'change_mobile_email_view.dart';

class ChangeMobileEmailProvider extends BaseProvider {
  ChangeMobileEmailProvider(super.context, {required this.changeData});

  TextEditingController newEmailController = TextEditingController();
  TextEditingController newMobileController = TextEditingController();
  TextEditingController newFullNameController = TextEditingController();
  Country newCountry = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  TextEditingController otpController = TextEditingController();
  TextEditingController mobileOtpController = TextEditingController();
  TextEditingController emailOtpController = TextEditingController();
  bool isGetOtpEnable = false;
  bool isSentOtp = false;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  // ChangeData changeData;
  ChangeMobileEmailData changeData;
  LoginSignUpVerify loginSignUpVerify = LoginSignUpVerify.mobile;
  bool hasError = true;
  bool mobileOtpError = true;
  bool emailOtpError = true;
  var verificationId = "";

  void checkOtpEnable({required String val, required ChangeData change}) {
    if (change == ChangeData.mobile) {
      if (val.length >= 8 && val.length <= 12) {
        isGetOtpEnable = true;
      } else {
        isGetOtpEnable = false;
      }
    } else if (change == ChangeData.email) {
      if (validateEmail(val) == null) {
        isGetOtpEnable = true;
      } else {
        isGetOtpEnable = false;
      }
    } else if (change == ChangeData.fullName) {
      if (validateFullName(val) == null) {
        isGetOtpEnable = true;
      } else {
        isGetOtpEnable = false;
      }
    }
    notifyListeners();
  }

  void getOtp({bool isNameChange = false, LoginSignUpVerify loginSignup = LoginSignUpVerify.mobile}) {
    otpController.text = "";
    if (changeData.changeData == ChangeData.verifyEmail || changeData.changeData == ChangeData.verifyMobile) {
      getMobileEmailOtp(changeDataMobileData: changeData.changeData, businessId: changeData.businessId);
    } else if (changeData.changeData == ChangeData.alternativeMobile || changeData.changeData == ChangeData.secondaryMobile) {
      getOptionalMobileOtp(changeOptionalData: changeData.changeData);
    } else if (changeData.changeData == ChangeData.parentEmailVerify || changeData.changeData == ChangeData.parentMobileVerify) {
      getOtpForIdVerification(changeMobileData: changeData.changeData);
    } else {
      if (isNameChange) {
        loginSignUpVerify = loginSignup;
        notifyListeners();
        getOtpData();
      } else {
        getOtpData();
      }
      notifyListeners();
    }
  }

  void getOtpForIdVerification({required ChangeData changeMobileData}) {
    if (changeMobileData == ChangeData.parentMobileVerify) {
      var mobile = changeData.mobile.toString().trim();
      sendOtpOnMobile(mobile: mobile);
      return;
    }
    var getIdOtpRequest = GetIdOtpRequest(username: getUserName());
    processData(
      _authRepository.getOtpForIdVerification(
        getIdOtpRequest: getIdOtpRequest,
      ),
      onSuccess: (data) {},
    );
  }

  void getMobileEmailOtp({required ChangeData changeDataMobileData, String? businessId}) {
    if (changeDataMobileData == ChangeData.verifyMobile) {
      var mobile = changeData.mobile.toString().trim();
      sendOtpOnMobile(mobile: mobile);
      return;
    }
    var verifyBusinessRequest = VerifyBusinessRequest(
      businessId: businessId ?? "",
      device: Platform.isAndroid ? 1 : 2,
      userName: getUserName(),
    );

    processData(
      _authRepository.getBusinessOtp(verifyBusinessRequest: verifyBusinessRequest),
      onSuccess: (data) {},
    );
  }

  void getOptionalMobileOtp({required ChangeData changeOptionalData}) {
    var optionalMobileRequest = OptionalMobileRequest(
      device: Platform.isAndroid ? 1 : 2,
      userName: getUserName(),
      mobileType: getOptionalMobileType(),
      businessId: changeData.isBusiness ? changeData.businessId : "" ,
    );

    processData<dynamic>(
      _authRepository.getOptionalMobileOtp(optionalMobileRequest: optionalMobileRequest),
      onSuccess: (data) {
          commonSnackBar(data["message"]);
       
        if (changeOptionalData == ChangeData.alternativeMobile || changeOptionalData == ChangeData.secondaryMobile) {
          var mobile = "+${newCountry.phoneCode}${checkMobileNumber(newMobileController.text.trim())}";
          sendOtpOnMobile(mobile: mobile);
        } else {
          isSentOtp = true;
          notifyListeners();
        }
      },
    );
  }

  void verifyOtp() {
    if (changeData.changeData == ChangeData.alternativeMobile || changeData.changeData == ChangeData.secondaryMobile) {
      verifyMobileOtp(onSuccess: (token) {
        var optionalMobileRequest = OptionalMobileRequest(
          device: Platform.isIOS ? 2 : 1,
          // otp: otpController.text,
          token: token,
          userName: getUserName(),
          mobileType: getOptionalMobileType(),
          businessId: changeData.isBusiness ? changeData.businessId : "" ,
        );
        processData(
          _authRepository.verifyOptionalMobileOtp(optionalMobileRequest: optionalMobileRequest),
          onSuccess: (data) {
            commonSnackBar(S.of(context).otpSuccessfullyVerify);
          
            var changeMobileEmailData = ChangeMobileEmailData(
                changeData: changeData.changeData, mobile: checkMobileNumber(newMobileController.text.trim()), country: newCountry);
            Navigator.of(context).pop(changeMobileEmailData);
          },
        );
      }, onFailure: (error) {
        commonSnackBar(error);
      });
    } else {
      if (changeData.changeData == ChangeData.fullName) {
        if(loginSignUpVerify == LoginSignUpVerify.mobile){
          verifyMobileOtp(onSuccess: (token) {
            changeFullNameName(token: token);
          }, onFailure: (error) {
              commonSnackBar(error);
           
          });
        } else {
          changeFullNameName();
        }
      } else {
        if (changeData.changeData == ChangeData.mobile) {
          verifyMobileOtp(onSuccess: (token) {
            changeMobileAndEmailAPI(token: token);
          }, onFailure: (error) {
              commonSnackBar(error);
          });
          return;
        } else {
          changeMobileAndEmailAPI();
        }
      }
    }
  }

  String getOtpSentDesc() {
    if (changeData.changeData == ChangeData.mobile ||
        changeData.changeData == ChangeData.secondaryMobile ||
        changeData.changeData == ChangeData.alternativeMobile) {
      return S.of(context).descOtpSentMobile;
    } else if (changeData.changeData == ChangeData.email) {
      return S.of(context).descOtpSent;
    } else if (changeData.changeData == ChangeData.fullName) {
      if (loginSignUpVerify == LoginSignUpVerify.mobile) {
        return S.of(context).enterSentOtp(changeData.mobile.toString());
      } else {
        return S.of(context).enterSentOtp(changeData.email.toString());
      }
    } else if (changeData.changeData == ChangeData.verifyMobile || changeData.changeData == ChangeData.parentMobileVerify) {
      return S.of(context).enterSentOtp(changeData.mobile.toString());
    } else if (changeData.changeData == ChangeData.verifyEmail || changeData.changeData == ChangeData.parentEmailVerify) {
      return S.of(context).enterSentOtp(changeData.email.toString());
    } else {
      return "";
    }
  }

  void selectedNewCountry(Country value) {
    //Log.debug("SelectedCountry: $value");
    newCountry = value;
    notifyListeners();
  }

  void onOtpChange(String text) {
    // if (text.length == 4) {
    if (text.length == getPinBoxLength()) {
      hasError = false;
    } else {
      hasError = true;
    }

    notifyListeners();
  }

  void onMobileOtpChange(String text) {
    // if (text.length == 4) {
    if (text.length == getPinBoxLength()) {
      mobileOtpError = false;
    } else {
      mobileOtpError = true;
    }

    notifyListeners();
  }

  void onEmailOtpChange(String text) {
    // if (text.length == 4) {
    if (text.length == getPinBoxLength()) {
      emailOtpError = false;
    } else {
      emailOtpError = true;
    }

    notifyListeners();
  }

  String getTitleName() {
    if (changeData.changeData == ChangeData.mobile) {
      return S.of(context).titleChangeMobileNumber;
    } else if (changeData.changeData == ChangeData.email) {
      return S.of(context).titleChangeEmailAddress;
    } else if (changeData.changeData == ChangeData.fullName) {
      if (changeData.isBusiness) {
        return S.of(context).titleChangeBusinessName;
      } else {
        return S.of(context).titleChangeFullName;
      }
    } else if (changeData.changeData == ChangeData.createBusiness) {
      return S.of(context).titleVerifyMobileAndEmail;
    } else if (changeData.changeData == ChangeData.verifyMobile) {
      return S.of(context).titleVerifyMobile;
    } else if (changeData.changeData == ChangeData.verifyEmail) {
      return S.of(context).titleVerifyEmail;
    } else if (changeData.changeData == ChangeData.parentEmailVerify) {
      return S.of(context).titleVerifyParentEmailAddress;
    } else if (changeData.changeData == ChangeData.parentMobileVerify) {
      return S.of(context).titleVerifyParentMobileNumber;
    } else if (changeData.changeData == ChangeData.secondaryMobile) {
      return S.of(context).secondaryMobileNumber;
    } else if (changeData.changeData == ChangeData.alternativeMobile) {
      return S.of(context).alternativeMobileNumber;
    } else {
      return "";
    }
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

  void getOtpData() {
    var changeMobileEmailRequest = ChangeMobileEmailRequest(
      device: Platform.isIOS ? 2 : 1,
      username: getUserName(),
      businessId: changeData.isBusiness ? changeData.businessId : "",
      choice: loginSignUpVerify == LoginSignUpVerify.mobile ? 2 : 1,
    );

    if (changeData.changeData == ChangeData.fullName) {
      processData<dynamic>(
        _authRepository.changeFullName(changeMobileEmailRequest: changeMobileEmailRequest),
        onSuccess: (data) {
           commonSnackBar(data["message"]);
        
          if(loginSignUpVerify == LoginSignUpVerify.mobile){
            var mobile = changeData.mobile.toString().trim();
            sendOtpOnMobile(mobile: mobile);
          } else {
            isSentOtp = true;
            notifyListeners();
          }
        },
      );
    } else {
      processData<dynamic>(
        _authRepository.changeEmailMobile(changeMobileEmailRequest: changeMobileEmailRequest),
        onSuccess: (data) {
                 commonSnackBar(data["message"]);
       
          if (changeData.changeData == ChangeData.mobile) {
            var mobile = "+${newCountry.phoneCode}${checkMobileNumber(newMobileController.text.trim())}";
            sendOtpOnMobile(mobile: mobile);
          } else {
            isSentOtp = true;
            notifyListeners();
          }
        },
      );
      /*if (changeData.changeData == ChangeData.mobile) {
        var userName = {
          UserNameType.mobile.index.toString(): "+${newCountry.phoneCode}${checkMobileNumber(newMobileController.text.trim())}",
        };
        processData(_authRepository.checkMobileExistOrNot(userName: userName,isAvailable: 0,isBusiness: changeData.isBusiness ? 1 : 0), onSuccess: (data) {
          var mobile = "+${newCountry.phoneCode}${checkMobileNumber(newMobileController.text.trim())}";
          sendOtpOnMobile(mobile: mobile);
        });
      } else {
        processData(
          _authRepository.changeEmailMobile(changeMobileEmailRequest: changeMobileEmailRequest),
          onSuccess: (data) {
            isSentOtp = true;
            notifyListeners();
          },
        );
      }*/
    }
  }

  Map<dynamic, dynamic> getUserName() {
    if (changeData.changeData == ChangeData.mobile ||
        changeData.changeData == ChangeData.secondaryMobile ||
        changeData.changeData == ChangeData.alternativeMobile) {
      return {
        UserNameType.mobile.index.toString(): "+${newCountry.phoneCode}${checkMobileNumber(newMobileController.text.trim())}",
      };
    } else if (changeData.changeData == ChangeData.email) {
      return {
        UserNameType.email.index.toString(): newEmailController.text.trim(),
      };
    } else if (changeData.changeData == ChangeData.verifyMobile || changeData.changeData == ChangeData.parentMobileVerify) {
      return {
        UserNameType.mobile.index.toString(): changeData.mobile.toString().trim(),
      };
    } else if (changeData.changeData == ChangeData.verifyEmail || changeData.changeData == ChangeData.parentEmailVerify) {
      return {
        UserNameType.email.index.toString(): changeData.email.toString().trim(),
      };
    } else /*if (changeData.changeData == ChangeData.fullName)*/ {
      return {
        UserNameType.username.index.toString(): newFullNameController.text.trim(),
        if (loginSignUpVerify == LoginSignUpVerify.mobile)
          UserNameType.mobile.index.toString(): changeData.mobile.toString().trim()
        else
          UserNameType.email.index.toString(): changeData.email.toString().trim(),
      };
    }
  }

  Future<void> verifyCreateOtp() async {
    if (changeData.changeData == ChangeData.parentEmailVerify || changeData.changeData == ChangeData.parentMobileVerify) {
      if (changeData.changeData == ChangeData.parentMobileVerify) {
        verifyMobileOtp(
            onSuccess: (token) {},
            onFailure: (error) {
                     commonSnackBar(error);
           
            });
        return;
      }
      processData(
          _authRepository.verifyOtpForIdVerification(
            otp: otpController.text,
            userName: getUserName(),
            choice: changeData.changeData == ChangeData.parentMobileVerify ? 2 : 1,
          ), onSuccess: (data) {
        var changeMobileEmailData = ChangeMobileEmailData(changeData: changeData.changeData);
        Navigator.of(context).pop(changeMobileEmailData);
      });
    } else {
      if (changeData.changeData == ChangeData.verifyMobile) {
        verifyMobileOtp(
          onSuccess: (token) {
            //Log.debug("verifyMobile: $token");
            verifyBusinessMobileAndEmailAPI(token: token);
          },
          onFailure: (error) {
                 commonSnackBar(error);
            
          },
        );
        return;
      }
      verifyBusinessMobileAndEmailAPI();
    }
  }

  int getPinBoxLength() {
    if (changeData.changeData == ChangeData.mobile ||
        changeData.changeData == ChangeData.verifyMobile ||
        changeData.changeData == ChangeData.secondaryMobile ||
        changeData.changeData == ChangeData.alternativeMobile ||
        changeData.changeData == ChangeData.parentMobileVerify ||
        (loginSignUpVerify == LoginSignUpVerify.mobile && changeData.changeData == ChangeData.fullName)) {
      return 6;
    } else {
      return 6;
    }
  }

  void sendOtpOnMobile({required String mobile}) {
    handleLoader(true);
    sendVerificationCode(
      mobileNumber: mobile,
      onCodeSent: (verificationID) {
        handleLoader(false);
        //Log.debug("GetVerificationId: $verificationID");
        verificationId = verificationID;
        isSentOtp = true;
        notifyListeners();
      },
      onError: (exception) {
        handleLoader(false);
        //Log.debug("SendVerificationCodeException: ${exception.code}");
        //Log.debug("SendVerificationCodeException: $exception");
      },
    );
  }

  Future<void> verifyMobileOtp({required void Function(String token) onSuccess, required void Function(String error) onFailure}) async {
    try {
      handleLoader(true);
      PhoneAuthCredential credential =
      PhoneAuthProvider.credential(verificationId: changeData.verificationId ?? verificationId, smsCode: otpController.text);
      var userCredentials = await FirebaseAuth.instance.signInWithCredential(credential);
      //Log.debug(userCredentials);
      var currentUserToken = (await FirebaseAuth.instance.currentUser?.getIdTokenResult())?.token;
      handleLoader(false);
      if ((currentUserToken ?? "").isNotEmpty) {
        onSuccess(currentUserToken!);
      } else {
        onFailure(S.of(context).otpIncorrectOrSomeThingWentWrong);
      }
    } on Exception catch (exception) {
      handleLoader(false);
           commonSnackBar(S.of(context).otpIncorrectOrSomeThingWentWrong);
   
    }
  }

  void verifyBusinessMobileAndEmailAPI({String? token}) {
    VerifyBusinessRequest verifyBusinessRequest;

    if (changeData.changeData == ChangeData.verifyEmail) {
      verifyBusinessRequest = VerifyBusinessRequest(
        otp: otpController.text,
        businessId: changeData.businessId ?? "",
        device: Platform.isAndroid ? 1 : 2,
        choice: changeData.changeData == ChangeData.verifyMobile ? 2 : 1,
        email: changeData.changeData == ChangeData.verifyEmail ? changeData.email?.trim() : null,
        mobile: changeData.changeData == ChangeData.verifyMobile ? changeData.mobile?.trim() : null,
      );
    } else {
      verifyBusinessRequest = VerifyBusinessRequest(
        businessId: changeData.businessId ?? "",
        device: Platform.isAndroid ? 1 : 2,
        choice: changeData.changeData == ChangeData.verifyMobile ? 2 : 1,
        mobile: changeData.changeData == ChangeData.verifyMobile ? changeData.mobile?.trim() : null,
        token: token,
      );
    }

    processData(_authRepository.verifyBusiness(verifyBusinessRequest: verifyBusinessRequest), onSuccess: (data) {
      if (changeData.changeData == ChangeData.verifyMobile) {
        pref.businessData = pref.businessData?.copyWith(isMobileVerified: 1);
      } else {
        pref.businessData = pref.businessData?.copyWith(isEmailVerified: 1);
      }
      Navigator.of(context).pop(true);
    });
  }

  void changeMobileAndEmailAPI({String? token}) {
    ChangeMobileEmailRequest changeMobileEmailRequest;

    if (changeData.changeData == ChangeData.mobile) {
      changeMobileEmailRequest = ChangeMobileEmailRequest(
        device: Platform.isIOS ? 2 : 1,
        username: getUserName(),
        businessId: changeData.isBusiness ? changeData.businessId : "",
        choice: loginSignUpVerify == LoginSignUpVerify.mobile ? 2 : 1,
        token: token,
      );
    } else {
      changeMobileEmailRequest = ChangeMobileEmailRequest(
        device: Platform.isIOS ? 2 : 1,
        otp: otpController.text,
        username: getUserName(),
        businessId: changeData.isBusiness ? changeData.businessId : "",
        choice: loginSignUpVerify == LoginSignUpVerify.mobile ? 2 : 1,
      );
    }

    processData(
      _authRepository.verifyChangeEmailMobile(changeMobileEmailRequest: changeMobileEmailRequest),
      onSuccess: (data) {
        commonSnackBar(S.of(context).otpSuccessfullyVerify);
       
        if (changeData.changeData == ChangeData.mobile) {
          var changeMobileEmailData = ChangeMobileEmailData(
              changeData: changeData.changeData, mobile: checkMobileNumber(newMobileController.text.trim()), country: newCountry);
          Navigator.of(context).pop(changeMobileEmailData);
        } else if (changeData.changeData == ChangeData.email) {
          var changeMobileEmailData = ChangeMobileEmailData(changeData: changeData.changeData, email: newEmailController.text.trim());
          Navigator.of(context).pop(changeMobileEmailData);
        } else if (changeData.changeData == ChangeData.fullName) {
          var changeMobileEmailData = ChangeMobileEmailData(changeData: changeData.changeData, name: newFullNameController.text.trim());
          Navigator.of(context).pop(changeMobileEmailData);
        }
      },
    );
  }

  void changeFullNameName({String? token}) {
    ChangeMobileEmailRequest changeMobileEmailRequest;
    if(loginSignUpVerify == LoginSignUpVerify.mobile){
      changeMobileEmailRequest = ChangeMobileEmailRequest(
        device: Platform.isIOS ? 2 : 1,
        token:token,
        username: getUserName(),
        businessId: changeData.isBusiness ? changeData.businessId : "",
        choice: loginSignUpVerify == LoginSignUpVerify.mobile ? 2 : 1,
      );
    } else{
      changeMobileEmailRequest = ChangeMobileEmailRequest(
        device: Platform.isIOS ? 2 : 1,
        otp: otpController.text,
        username: getUserName(),
        businessId: changeData.isBusiness ? changeData.businessId : "",
        choice: loginSignUpVerify == LoginSignUpVerify.mobile ? 2 : 1,
      );
    }

    processData(
      _authRepository.verifyFullName(changeMobileEmailRequest: changeMobileEmailRequest),
      onSuccess: (data) {
        commonSnackBar(S.of(context).otpSuccessfullyVerify);
       
        var changeMobileEmailData = ChangeMobileEmailData(changeData: changeData.changeData, name: newFullNameController.text.trim());
        Navigator.of(context).pop(changeMobileEmailData);
      },
    );
  }

  int getOptionalMobileType() {
    return changeData.changeData == ChangeData.secondaryMobile ? MobileType.secondaryMobile.value : MobileType.alternativeMobile.value;
  }
}

class ChangeMobileEmailData {
  final ChangeData changeData;
  final String? email;
  final String? mobile;
  final String? name;
  final String? businessId;
  final String? verificationId;
  final Country? country;
  final bool isBusiness;

  const ChangeMobileEmailData({
    required this.changeData,
    this.email,
    this.mobile,
    this.name,
    this.country,
    this.businessId,
    this.verificationId,
    this.isBusiness = false,
  });
}
