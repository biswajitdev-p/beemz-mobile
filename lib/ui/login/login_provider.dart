part of 'login_view.dart';

class LoginProvider extends BaseProvider {
  bool isShow = false;
  bool isRemember = false;
  bool isLoginWithMobile = true;
  bool isForceSocialLogin = false;
  GlobalKey<FormState> formKey = GlobalKey();
  GlobalKey<FormState> formConfirmationKey = GlobalKey();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  ValueNotifier<bool> isLoading = ValueNotifier(false);
  TextEditingController passwordController = TextEditingController();
  AutovalidateMode autoValidate = AutovalidateMode.disabled;
  Country country;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  String deviceId = "";
  int loginType = 0;

  LoginProvider(super.context, {required this.country}) {
    pref.userToken = "";
    unSubscribeTopic();
    getDeviceId();
    if (pref.isRememberMe) {
      mobileController.text = pref.rememberData?.mobile ?? "";
      emailController.text = pref.rememberData?.email ?? "";
      passwordController.text = pref.rememberData?.password ?? "";
      country = CountryPickerUtils.getCountryByPhoneCode(
          pref.rememberData?.countryCode ?? "");
      isRemember = true;
    }
  }

  void unSubscribeTopic() {
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAll);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzIos);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAndroid);
  }

  hideShowPassword() {
    isShow = !isShow;
    notifyListeners();
  }

  onChangeCheckBox(bool? value) {
    isRemember = !isRemember;
    rememberData();
    notifyListeners();
  }

  loginChange() {
    isLoginWithMobile = !isLoginWithMobile;
    notifyListeners();
  }

  void guestLogin() {
    var guestLoginRequest = GuestLoginRequest(
        device: Platform.isAndroid ? 1 : 2, deviceId: deviceId);

    processData(
      _authRepository.guestLogin(guestLoginRequest),
      onSuccess: (data) {
        pref.isGuestLogin = true;
        Navigator.of(context).pushReplacementNamed(MainView.routeName);
      },
    );
  }

  Future<void> getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      deviceId = iosDeviceInfo.identifierForVendor ?? ""; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      deviceId = androidDeviceInfo.id ?? ""; // unique ID on Android
    } else {
      deviceId = "";
    }
  }

  Future<void> userLogin({bool terminateSession = false}) async {
    var deviceToken = await Singletons.I<FirebaseUtils>().getToken();
    print("Token data  ==   ${deviceToken}");
    //Log.debug("GetDeviceToken: $deviceToken");
    //Navigator.of(context).pushReplacementNamed(HomePageView.routeName);
    if (formKey.currentState!.validate()) {
      var loginRequest = LoginRequest(
        password: passwordController.text.trim(),
        // username: isLoginWithMobile
        //     ? {
        //         UserNameType.mobile.index.toString():
        //             "+${country.phoneCode}${checkMobileNumber(mobileController.text.trim())}",
        //       }
        //     : {
        //         UserNameType.email.index.toString():
        //             emailController.text.trim(),
        //       },
        username:
              {
                UserNameType.email.index.toString():
                    emailController.text.trim(),
              },
        pushToken: deviceToken ?? "",
        device: Platform.isAndroid ? 1 : 2,
        terminateSession: terminateSession,
      );

      await callLoginApi(loginRequest: loginRequest);
    } else {
      autoValidate = AutovalidateMode.always;
      notifyListeners();
    }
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

  void forgotPassword() {
    Navigator.of(context).pushNamed(ForgotPasswordView.routeName);
  }

  void register() {
    Navigator.of(context).pushNamed(RegisterView.routeName);
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void clearData() {
    passwordController.clear();
    mobileController.clear();
    emailController.clear();
    isRemember = false;
    notifyListeners();
  }

  void rememberData() {
    //Log.debug("RememberData");
    pref.isRememberMe = isRemember;
    if (pref.isRememberMe) {
      // if (isLoginWithMobile) {
      //   var rememberData = RememberData(
      //     mobile: checkMobileNumber(mobileController.text.toString().trim()),
      //     countryCode: country.phoneCode,
      //     password: passwordController.text.toString().trim(),
      //   );
      //   pref.rememberData = rememberData;
      // } else {
        var rememberData = RememberData(
          email: emailController.text.toString().trim(),
          password: passwordController.text.toString().trim(),
        );
        pref.rememberData = rememberData;
      // }
    } else {
      pref.rememberData = RememberData();
    }
  }

  Future<void> userLoginForce() async {
    var deviceToken = await Singletons.I<FirebaseUtils>().getToken();
    //Log.debug("deviceToken :$deviceToken");
    var loginRequest = LoginRequest(
      password: passwordController.text.trim(),
      // username: isLoginWithMobile
      //     ? {
      //         UserNameType.mobile.index.toString():
      //             "+${country.phoneCode}${checkMobileNumber(mobileController.text.trim())}",
      //       }
      //     : {
      //         UserNameType.email.index.toString(): emailController.text.trim(),
      //       },
            username: 
            {
              UserNameType.email.index.toString(): emailController.text.trim(),
            },
      pushToken: deviceToken ?? "",
      device: Platform.isAndroid ? 1 : 2,
      terminateSession: true,
    );

    processData<LoginResponse>(_authRepository.userLogin(loginRequest),
        onSuccess: (data) async {
      if (data.isVerify == 0) {
        // if (isLoginWithMobile) {
        //   pref.isVerifyShow = false;
        //   var mobile = checkMobileNumber(mobileController.text.trim());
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
        //           userComeFrom: UserComeFrom.login,
        //           isMobile: true,
        //           verificationID: verificationID);
        //       Navigator.of(context)
        //           .pushNamed(OtpVerifyView.routeName, arguments: mobileData);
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
          pref.isVerifyShow = false;
          pref.isLogin = true;
          pref.isGuestLogin = false;
          pref.userData = data.userData;
          Navigator.of(context)
              .pushNamed(MainView.routeName);
        // }
      } else {
        pref.isVerifyShow = true;
        pref.isLogin = true;
        pref.isGuestLogin = false;
        pref.userData = data.userData;
        Navigator.of(context).pushReplacementNamed(MainView.routeName);
      }
      clearData();
    });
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
      //  "GetCurrentUserInfo: \nUserUId: ${currentUser.uid},\nName: ${currentUser.displayName},\nEmail: ${currentUser.email},\nPhoto: ${currentUser.photoURL},\nPhoneNumber: ${currentUser.phoneNumber}");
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
    print(
        "11111111111111111111111111111111111111111111111111111111111111111111111111111");
    await processData<LoginResponse>(_authRepository.userLogin(loginRequest),
        onSuccess: (data) async {
          // if (data.type == 2) {
          //Log.debug("data.userData!.isDeleted ==> ${data.userData?.isDeleted}");
          inspect(data.userData);
          if (data.session) {
            var forceLogin = await showAlreadyLoginDialog();
            if (forceLogin == true) {
              if (loginType == 0) {
                userLoginForce();
              } else {
                isForceSocialLogin = true;
                getCurrentUser(socialLoginType: loginType);
              }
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
                pref.isVerifyShow = false;
                // if (isLoginWithMobile) {
                //   pref.isVerifyShow = false;
                //   /*var mobileData = MobileData(
                //   number: checkMobileNumber(mobileController.text.trim()),
                //   countryCode: country.phoneCode,
                //   loginOrSignUp: LoginSignUpVerify.mobile,
                //   userComeFrom: UserComeFrom.login,
                // );*/
                //   handleLoader(true);
                //   var mobile = checkMobileNumber(mobileController.text.trim());
                //   sendVerificationCode(
                //     mobileNumber: "+${country.phoneCode}$mobile",
                //     onCodeSent: (verificationID) {
                //       handleLoader(false);
                //       //Log.debug("GetVerificationId: $verificationID");
                //       var mobileData = MobileData(
                //           number: mobile,
                //           countryCode: country.phoneCode,
                //           loginOrSignUp: LoginSignUpVerify.mobile,
                //           userComeFrom: UserComeFrom.login,
                //           isMobile: true,
                //           verificationID: verificationID);
                //       Navigator.of(context)
                //           .pushNamed(MainView.routeName,
                //               arguments: mobileData)
                //           .then((value) {
                //         autoValidate = AutovalidateMode.disabled;
                //       });
                //     },
                //     onError: (exception) {
                //       handleLoader(false);
                //       commonSnackBar("${exception.message}");
                //       // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${exception.message}")));
                //       //Log.debug("SendVerificationCodeException: ${exception.message}");
                //       //Log.debug("SendVerificationCodeException: $exception");
                //     },
                //   );
                // } else {
                  pref.isVerifyShow = false;
                  var mobileData = MobileData(
                      email: emailController.text.toString().trim(),
                      loginOrSignUp: LoginSignUpVerify.email,
                      userComeFrom: UserComeFrom.login,
                      isMobile: false);
                  Navigator.of(context).pushNamed(MainView.routeName,
                      arguments: mobileData);
                // }
              } 
              else {
                print(
                    "${pref.isLogin},pref.isLoginpref.isLoginpref.isLoginpref.isLoginpref.isLoginpref.isLoginpref.isLoginpref.isLoginpref.isLogin");
                pref.isLogin = true;
                pref.isVerifyShow = true;
                pref.isGuestLogin = false;
                pref.userData = data.userData;
                checkChatBackupAvailable();
              }
            }
            clearData();
          }
        },
        showErrorMsg: true,
        onFailure: (exception) {
          // commonSnackBar(isLoginWithMobile
          //     ? "Invalid mobile or password"
          //     : "Invalid email or password");

          commonSnackBar("Invalid email or password");
          notifyListeners();
        }
      );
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

  Future<void> checkChatBackupAvailable() async {
    Log.debug(
        "CheckChatBackupAvailable: ${await database.checkRestoreBackUp(pref.userData?.id ?? "")}");
    var isBackUpAvailable =
        await database.checkRestoreBackUp(pref.userData?.id ?? "");
    //  print("${isBackUpAvailable},gggggggggggggggggisBackUpAvailableisBackUpAvailableisBackUpAvailableisBackUpAvailableisBackUpAvailablegggggggggggggggggggggggggggggggggggggggggggg");
    // if (isBackUpAvailable) {
    // print("issssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss");
    showChatRestoreDialog();
    // } else {
    //   openMainView();
    // }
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
    print(dbFolder);
    print(
        "dbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolderdbFolder");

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
}

class ChangeFullName extends StatelessWidget {
  final String fullName;
  const ChangeFullName({Key? key, required this.fullName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding:
            const EdgeInsets.only(left: 24, right: 24, top: 31, bottom: 26),
        child: Form(
          key: context.read<LoginProvider>().formConfirmationKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "change full name",
                style: context.textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.primary, fontSize: 20),
              ),
              const Gap(14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "please change your full name. $fullName name will be show at all if you don't change",
                  style: context.textTheme.labelMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ),
              const Gap(20),
              TextFormField(
                controller: context.read<LoginProvider>().fullNameController,
                maxLines: 1,
                decoration:
                    InputDecoration(hintText: S.of(context).textFullName),
                validator: (value) {
                  if (value!.isEmpty) {
                    return S.of(context).errorEnterFullName;
                  }
                  return null;
                },
              ),
              const Gap(30),
              ElevatedButton(
                onPressed: () {
                  //context.read<LoginProvider>().onTapSendRequest();
                },
                child: Text(
                  S.of(context).sendDeleteRequest,
                  style: context.textTheme.labelMedium?.copyWith(
                      fontSize: 16, color: context.colorScheme.surface),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
