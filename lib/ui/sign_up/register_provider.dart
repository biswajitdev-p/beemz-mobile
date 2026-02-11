part of 'register_view.dart';

class RegisterProvider extends BaseProvider {
  bool isShow = false;
  bool isShowConfirm = false;
  bool isTermSelect = false;
  bool isSignUpWithMobile = true;
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  ValueNotifier<bool> isLoading = ValueNotifier(false);
  TextEditingController confirmPasswordController = TextEditingController();
  AutovalidateMode autoValidate = AutovalidateMode.disabled;
  Country country;
  bool isForceSocialLogin = false;
  int loginType = 0;

  RegisterProvider(super.context, {required this.country});

  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  hideShowPassword() {
    isShow = !isShow;
    notifyListeners();
  }

  hideShowConfirmPassword() {
    isShowConfirm = !isShowConfirm;
    notifyListeners();
  }

  onChangeCheckBox(bool? value) {
    isTermSelect = !isTermSelect;
    notifyListeners();
  }

  onSignUp() async {
    if (formKey.currentState!.validate()) {
      if (isTermSelect) {
        var deviceToken = await Singletons.I<FirebaseUtils>().getToken();

        var registerRequest = RegisterRequest(
          username: {
            UserNameType.email.index.toString(): emailController.text.trim(),
          },
          fullName: fullNameController.text.trim(),
          password: passwordController.text.trim(),
          confirmPassword: confirmPasswordController.text.trim(),
          pushToken: deviceToken ?? "",
          device: Platform.isAndroid ? 1 : 2,
          terms: isTermSelect ? 1 : 0,
        );
        processData<LoginResponse>(
            _authRepository.userRegister(registerRequest), onSuccess: (data) {
          // if (isSignUpWithMobile) {
          //   handleLoader(true);
          //   sendVerificationCode(
          //     mobileNumber: "+${country.phoneCode}$mobile",
          //     onCodeSent: (verificationID) {
          //       handleLoader(false);
          //       //Log.debug("GetVerificationId: $verificationID");
          //       var mobileData = MobileData(
          //           number: mobile,
          //           countryCode: country.phoneCode,
          //           loginOrSignUp: LoginSignUpVerify.mobile,
          //           userComeFrom: UserComeFrom.signup,
          //           isMobile: true,
          //           verificationID: verificationID);
          //       Navigator.of(context).pushReplacementNamed(
          //           MainView.routeName,
          //           arguments: mobileData);
          //       clearData();
          //     },
          //     onError: (exception) {
          //       handleLoader(false);
          //       ScaffoldMessenger.of(context).showSnackBar(
          //           SnackBar(content: Text("${exception.message}")));
          //       //Log.debug("SendVerificationCodeException: ${exception.message}");
          //       //Log.debug("SendVerificationCodeException: $exception");
          //     },
          //   );
          // } else {

          // var mobileData = MobileData(
          //     email: emailController.text.toString().trim(),
          //     loginOrSignUp: LoginSignUpVerify.email,
          //     userComeFrom: UserComeFrom.signup,
          //     isMobile: false);
          if (data.isVerify == 0) {
                  pref.isVerifyShow = false;
                  pref.isLogin = true;
                  pref.isGuestLogin = false;
                  pref.userData = data.userData;
                  Navigator.of(context).pushNamed(MainView.routeName).then((value) {
                  if (value == true) {
                    autoValidate = AutovalidateMode.disabled;
                  }
                  });
              } else {
                pref.isVerifyShow = true;
                pref.isLogin = true;
                pref.isGuestLogin = false;
                pref.userData = data.userData;
                Navigator.of(context).pushNamed(MainView.routeName).then((value) {
                if (value == true) {
                  autoValidate = AutovalidateMode.disabled;
                }
                });
              }
              clearData();
            });
      } else {
        showErrorMessage(
            S.of(context).pleaseAcceptTheTermsAndConditionsToProceed);
      }
    } else {
      autoValidate = AutovalidateMode.always;
      notifyListeners();
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void signupChange() {
    isSignUpWithMobile = !isSignUpWithMobile;
    notifyListeners();
  }

  void clearData() {
    passwordController.clear();
    confirmPasswordController.clear();
    mobileController.clear();
    emailController.clear();
    fullNameController.clear();
    isTermSelect = false;
    notifyListeners();
  }

  void openDialogue() {
    var dialogTheme = context.theme.dialogTheme;
    showDialog(
        context: context,
        builder: (ctx) => Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(S.current.termsOfUse,
                        style: dialogTheme.titleTextStyle,
                        textAlign: TextAlign.center),
                    const Gap(12),
                    Text(
                      S.current.termsOfUseDialogue,
                      style: dialogTheme.contentTextStyle,
                      textAlign: TextAlign.start,
                    ),
                    const Gap(20),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    color: context.colorScheme.primary),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              S.of(context).btnRead,
                              style: context.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: context.colorScheme.primary),
                            ),
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                                backgroundColor: context.colorScheme.primary,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8))),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              S.of(context).btnAccept,
                              style: context.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: context.colorScheme.background),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ));
  }

  void signInWithGoogle() async {
    isLoading.value = true;

    try {
      await GoogleSignIn().signOut();

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser != null) {
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final credential = fbauth.GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        var userCredential =
            await fbauth.FirebaseAuth.instance.signInWithCredential(credential);

        // Handle signed in user
        await getCurrentUser(socialLoginType: SocialLogin.google.value);
      }
    } catch (e) {
      // Handle error
      print("Error signing in with Google: $e");
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  void signInWithFacebook() async {
    isLoading.value = true;

    try {
      final LoginResult result = await FacebookAuth.instance.login();

      switch (result.status) {
        case LoginStatus.success:
          final AuthCredential facebookCredential =
              FacebookAuthProvider.credential(result.accessToken!.token);
          final userCredential = await fbauth.FirebaseAuth.instance
              .signInWithCredential(facebookCredential);
          //Log.debug(
          // "GetUserCredential: \nAccessToken: ${userCredential.credential?.accessToken},\nToken: ${userCredential.credential?.token},\nSignInMethod: ${userCredential.credential?.signInMethod},\nProviderId: ${userCredential.credential?.providerId}");
          await getCurrentUser(socialLoginType: SocialLogin.faceBook.value);
          break;
        case LoginStatus.cancelled:
          //Log.debug("FacebookLoginCancelled");
          break;
        case LoginStatus.failed:
          //Log.debug("FacebookLoginFailed: ${result.message}");
          break;
        default:
          break;
      }
    } on FirebaseAuthException catch (e) {
      //Log.debug("GetErrorInFaceBookLogin: ${e.message}");
      //Log.debug("GetErrorInFaceBookLogin: ${e.code}");
      print("Error signing in with Facebook: ${e.message}");
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithApple() async {
    isLoading.value = true;

    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      //Log.debug("GetAppleCredential: \nName: ${credential.givenName}\nFamilyName: ${credential.familyName}\nEmail: ${credential.email}");

      final oauthCredential = fbauth.OAuthProvider("apple.com").credential(
        idToken: credential.identityToken,
      );

      var userCredential = await fbauth.FirebaseAuth.instance
          .signInWithCredential(oauthCredential);

      //Log.debug(
      //   "GetUserCredential: \nAccessToken: ${userCredential.credential?.accessToken},\nToken: ${userCredential.credential?.token},\nSignInMethod: ${userCredential.credential?.signInMethod},\nProviderId: ${userCredential.credential?.providerId}");
      await getCurrentUser(
        socialLoginType: SocialLogin.apple.value,
        fullName: credential.givenName ?? "",
        email: credential.email ?? "",
      );
    } catch (e) {
      // Handle error
      print("Error signing in with Apple: $e");
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getCurrentUser(
      {required int socialLoginType, String? fullName, String? email}) async {
    var currentUser = fbauth.FirebaseAuth.instance.currentUser;
    loginType = socialLoginType;
    if (currentUser != null) {
      //Log.debug(
      // "GetCurrentUserInfo: \nUserUId: ${currentUser.uid},\nName: ${currentUser.displayName},\nEmail: ${currentUser.email},\nPhoto: ${currentUser.photoURL},\nPhoneNumber: ${currentUser.phoneNumber}");
      await socialUserLogin(
        socialLoginType: socialLoginType,
        currentUser: currentUser,
        fullName: fullName ?? currentUser.displayName ?? "",
        email: email ?? "",
      );
      /*if ((currentUser.displayName ?? "").isEmpty) {
        getNewUserName(
            currentUser: currentUser,
            onSuccess: (fullName) {
              socialUserLogin(socialLoginType: socialLoginType, currentUser: currentUser, fullName: fullName);
            });
      } else {
        socialUserLogin(
          socialLoginType: socialLoginType,
          currentUser: currentUser,
          fullName: currentUser.displayName ?? "",
        );
      }*/
    }
  }

  getNewUserName({
    required void Function(String fullName) onSuccess,
    required fbauth.User currentUser,
  }) {
    var fullName = "";
    if ((currentUser.email ?? "").isNotEmpty) {
      fullName =
          (currentUser.email ?? "").split(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))[0];
    }
    onSuccess(fullName);

    //Log.debug("GetUserFullName: $fullName");

    /*showDialog(
        context: context,
        builder: (_) {
          return ChangeNotifierProvider<LoginProvider>.value(
            value: this,
            child: Dialog(insetPadding: const EdgeInsets.symmetric(horizontal: 20), child: ChangeFullName(fullName: fullName)),
          );
        });*/
  }

  Future<void> socialUserLogin(
      {required int socialLoginType,
      required fbauth.User currentUser,
      required String fullName,
      String? email}) async {
    var deviceToken = await Singletons.I<FirebaseUtils>().getToken();
    var loginRequest = LoginRequest(
      password: "",
      userMobile: currentUser.phoneNumber ?? "",
      userEmail: email ?? currentUser.email ?? "",
      fullName: fullName,
      username: getUserName(
          socialLoginType: socialLoginType, currentUser: currentUser),
      pushToken: deviceToken ?? "",
      device: Platform.isAndroid ? 1 : 2,
      terminateSession: isForceSocialLogin,
    );

    await callLoginApi(loginRequest: loginRequest, fullName: fullName);
  }

  Map<dynamic, dynamic> getUserName(
      {required int socialLoginType, required fbauth.User currentUser}) {
    if (socialLoginType == SocialLogin.google.value) {
      return {
        UserNameType.googleId.index.toString(): currentUser.uid,
      };
    } else if (socialLoginType == SocialLogin.faceBook.value) {
      return {
        UserNameType.faceBookId.index.toString(): currentUser.uid,
      };
    } else if (socialLoginType == SocialLogin.apple.value) {
      return {
        UserNameType.appleId.index.toString(): currentUser.uid,
      };
    } else {
      return {
        UserNameType.googleId.index.toString(): currentUser.uid,
      };
    }
  }

  Future<void> callLoginApi(
      {required LoginRequest loginRequest, String? fullName}) async {
    processData<LoginResponse>(_authRepository.userLogin(loginRequest),
        onSuccess: (data) async {
      // if (data.type == 2) {
      //Log.debug("data.userData!.isDeleted ==> ${data.userData?.isDeleted}");

      if (data.session) {
        var forceLogin = await showAlreadyLoginDialog();
        if (forceLogin == true) {
          isForceSocialLogin = true;
          await getCurrentUser(socialLoginType: loginType);
        }
      } else {
        fbauth.FirebaseAuth.instance.signOut();
        if (data.userData?.isDeleted == 1) {
          //Log.debug("data.userData!.isDeleted ==> ${data.userData?.isDeleted}");
          showDialog(
            context: context,
            builder: (ctx) => RequestDialog(
              id: data.userData?.email,
              mobile: data.userData?.mobile,
            ),
          );
        } else {
          if (data.isVerify == 0) {
            if (isSignUpWithMobile) {
              /*var mobileData = MobileData(
                  number: checkMobileNumber(mobileController.text.trim()),
                  countryCode: country.phoneCode,
                  loginOrSignUp: LoginSignUpVerify.mobile,
                  userComeFrom: UserComeFrom.login,
                );*/
              handleLoader(true);
              var mobile = checkMobileNumber(mobileController.text.trim());
              sendVerificationCode(
                mobileNumber: "+${country.phoneCode}$mobile",
                onCodeSent: (verificationID) {
                  handleLoader(false);
                  //Log.debug("GetVerificationId: $verificationID");
                  var mobileData = MobileData(
                      number: mobile,
                      countryCode: country.phoneCode,
                      loginOrSignUp: LoginSignUpVerify.mobile,
                      userComeFrom: UserComeFrom.login,
                      isMobile: true,
                      verificationID: verificationID);
                  Navigator.of(context)
                      .pushNamed(MainView.routeName, arguments: mobileData)
                      .then((value) {
                    autoValidate = AutovalidateMode.disabled;
                  });
                },
                onError: (exception) {
                  handleLoader(false);
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${exception.message}")));
                  //Log.debug("SendVerificationCodeException: ${exception.message}");
                  //Log.debug("SendVerificationCodeException: $exception");
                },
              );
            } else {
              var mobileData = MobileData(
                  email: emailController.text.toString().trim(),
                  loginOrSignUp: LoginSignUpVerify.email,
                  userComeFrom: UserComeFrom.login,
                  isMobile: false);
              Navigator.of(context)
                  .pushNamed(MainView.routeName, arguments: mobileData);
            }
          } else {
            pref.isLogin = true;
            /*if(loginType == SocialLogin.apple.value && (fullName ?? "").isEmpty){
              pref.isAppleLoginFirst = true;
            }*/
            pref.isGuestLogin = false;
            pref.userData = data.userData;
            checkChatBackupAvailable();
          }
        }
        clearData();
      }
    });
  }

  Future<void> checkChatBackupAvailable() async {
    Log.debug(
        "CheckChatBackupAvailable---------------------------------------------------: ${await database.checkRestoreBackUp(pref.userData?.id ?? "")}");
    var isBackUpAvailable =
        await database.checkRestoreBackUp(pref.userData?.id ?? "");
    if (isBackUpAvailable) {
      showChatRestoreDialog();
    } else {
      openMainView();
    }
  }

  void showChatRestoreDialog() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "chat restore",
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    "restore your old chats?",
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.surfaceVariant,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                            openMainView();
                          },
                          child: Text(S.of(context).cancel),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            chatBackUpRestore();
                          },
                          child: Text(S.of(context).ok),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  void chatBackUpRestore() async {
    bool dbFolder = await database.checkRestoreBackUp(pref.userData?.id ?? "");

    if (dbFolder) {
      String databasesPath = await database.chatBackUp();
      var dbPath = "$databasesPath/backup/beemz_${pref.userData?.id}.sqlite";
      if (dbPath.isNotEmpty && await File(dbPath).exists()) {
        File source = File("$databasesPath/app_database.sqlite");
        Uint8List bytes = await File(dbPath).readAsBytes();
        await source.writeAsBytes(bytes);
        /*ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                S.of(context).chatBackupRestoreSuccessfully,
                textAlign: TextAlign.center,
              )),
        );*/
        openMainView();
      }
    } else {
      //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(S.of(context).noBackupFound)));
      openMainView();
    }
  }

  void openMainView() {
    Navigator.of(context).pushReplacementNamed(MainView.routeName);
  }

  Future<bool?> showAlreadyLoginDialog() {
    return showDialog<bool>(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).alreadyLogin,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    S.of(context).thisUserAreAlreadyLoginInAnotherDeviceIfYou,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop(false);
                          },
                          style: OutlinedButton.styleFrom(
                              backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S.of(context).btnCancel),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop(true);
                            // userLogin(terminateSession: true);
                          },
                          child: Text(S.of(context).btnContinue),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }
}
