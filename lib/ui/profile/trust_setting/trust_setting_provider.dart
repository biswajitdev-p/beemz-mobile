part of 'trust_setting_view.dart';

class TrustSettingProvider extends BaseProvider {
  List<TrustDefinition> trustDefinitionList = [];
  UserData? userData;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  bool isBiometricsAvailable = false;
  DateTime currentServerDate = DateTime.now();

  TrustSettingProvider(super.context) {
    userData = pref.userData;
    getTrustDetails();
    notificationRead();
    trustDefinitionList = [
      TrustDefinition(trustName: S.current.notTrusted, trustLevel: 0),
      TrustDefinition(trustName: S.current.notVerified, trustLevel: 1),
      TrustDefinition(trustName: S.current.almostTrust, trustLevel: 2),
      TrustDefinition(trustName: S.current.averageTrust, trustLevel: 3),
      TrustDefinition(trustName: S.current.aboveAverageTrust, trustLevel: 4),
      TrustDefinition(trustName: S.current.superTrusted, trustLevel: 5),
    ];
    listSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
    checkAvailableBioMetrics();
  }

  getTrustDetails({bool showLoader = false}) {
    processData<GetTrustData>(_userRepository.getTrustList(),
        showLoading: showLoader, onSuccess: (data) {
      pref.userData = pref.userData?.copyWith(trustDetails: data.trustDetails);
      userData = pref.userData;
      currentServerDate =
          (data.currentDate ?? "").toDateTime() ?? DateTime.now();
      notifyListeners();
    });
  }

  void onPressed() async {
    var getOtpReq = GetOtpReq(
      username: {
        UserNameType.email.index.toString(): pref.userData?.email,
      },
      device: Platform.isAndroid ? 1 : 2,
      reason: ResendOtpType.forForgotPassword.name,
    );
    processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
      var mobileData = MobileData(
          email: pref.userData?.email,
          loginOrSignUp: LoginSignUpVerify.email,
          userComeFrom: UserComeFrom.signup,
          isMobile: false);
      Navigator.of(context)
          .pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
    });
  }

  void openIdVerification() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context)
          .pushNamed(
              pref.isBusinessSelect
                  ? BusinessIdVerification.routeName
                  : RegistrationIdVerificationView.routeName,
              arguments: pref.businessData)
          .then((value) {
        //Log.debug("GetData");
        userData = pref.userData;
        notifyListeners();
      });
    }
  }

  getVerificationIcon({required int status}) {
    switch (status) {
      case 0:

        ///Pending
        return AppImages.unverify;
      case 1:

        ///Pending
        return AppImages.unverify;
      case 2:

        ///Rejected
        return AppImages.rejected;
      case 3:

        ///Verify
        return AppImages.verify;
    }
  }

  void openSelfieVerification() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (isBiometricsAvailable) {
        manageSelfieVerification();
      } else {
        showBioMetricsNotFound();
      }
    }
  }

  void openHomeAddress() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      processData<dynamic>(_userRepository.getTempAddress(), showLoading: true,
          onSuccess: (data) {
        if (data != null) {
          pref.userData = pref.userData?.copyWith(
              tempAddress:
                  DocumentAddress.fromJson(data['temporaryAddress'] ?? {}),
              address: DocumentAddress.fromJson(data['homeAddress'] ?? {}));
          Navigator.of(context)
              .pushNamed(HomeAddressView.routeName)
              .then((value) {
            //getUserProfile();
          });
          notifyListeners();
        }
      });
    }
  }

  void openReference() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context)
          .pushNamed(
              pref.isBusinessSelect
                  ? BusinessReferencesView.routeName
                  : CreateReferenceView.routeName,
              arguments: pref.businessData)
          .then((value) {
        getUserProfile(showLoading: true);
      });
    }
  }

  getUserProfile({bool showLoading = false}) {
    processData<UserData>(
      _authRepository.getUserProfile(),
      showLoading: showLoading,
      onSuccess: (data) {
        pref.userData = data;
        userData = data;
        notifyListeners();
      },
      // showErrorMsg: true,
      // onFailure: (exception) {

      //   // if (exception is UnauthorizedException) {
      //     Navigator.of(context).pushReplacementNamed(LoginView.routeName);
      //   // }
      //   notifyListeners();
      // }
    );
  }

  String getTrustLevel() {
    switch (pref.userData?.trust) {
      case 1:
        return S.of(context).notVerified;
      case 2:
        return S.of(context).almostTrust;
      case 3:
        return S.of(context).averageTrust;
      case 4:
        return S.of(context).aboveAverageTrust;
      case 5:
        return S.of(context).superTrusted;
      default:
        return S.of(context).notTrusted;
    }
  }

  _onBusEvent(BusEvent<dynamic> event) {
    switch (event.tag) {
      case AppConstants.trustSettingChange:
        getUserProfile();
        break;
    }
  }

  final LocalAuthentication auth = LocalAuthentication();

  Future<void> checkAvailableBioMetrics() async {
    debugPrint("000000000000000--------------------------->>>>>>>>");
    final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
    isBiometricsAvailable =
        canAuthenticateWithBiometrics || await auth.isDeviceSupported();
    // isBiometricsAvailable = await LocalAuthentication.isDeviceSupported;
    debugPrint("CheckDeviceSupportBioMetrics: $isBiometricsAvailable");
    notifyListeners();

    // final List<BiometricsType> availableBiometrics =
    //     await LocalAuthentication.listAvailableBiometric;
    // //Log.debug("CheckAvailableMetrics: ${availableBiometrics.length}");
    // availableBiometrics.forEach((e) {
    //Log.debug("CheckAvailableMetrics: ${e}");
    // });
  }

  Future<void> verifyBioMetrics() async {
    try {
      // final AuthenticationStatus didAuthenticate = await authenticate(
      //   localizedReason: 'please authenticate to update your trust level',
      //   authStrings: const AuthStrings(
      //     signInTitle: 'oops! biometric authentication required!',
      //     cancelButton: 'no thanks',
      //   ),
      //   useErrorDialogs: true,
      //   isConfirmationRequired: false,
      // );
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'please authenticate to update your trust level',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      //Log.debug("GetAuthVerified: ${didAuthenticate.name}");
      checkBioAuthStatus(didAuthenticate);
      //sendSelfieVerificationStatus(status: didAuthenticate ? 3 : 2);
    } on PlatformException catch (e) {
      //Log.debug("auth_error.notEnrolled: ${e.message}");
    }
  }

  sendSelfieVerificationStatus({required int status}) {
    // 2 : Reject, 3: Success
    if (status == 2) {
      callBioMetricsAPI(status: status);
    } else {
      Navigator.of(context)
          .pushNamed(SelfieVerificationView.routeName)
          .then((value) {
        //Log.debug("CallBioMetricsAPI: $value");
        if (value == 1) {
          getTrustDetails();
          getUserProfile(showLoading: true);
          //callBioMetricsAPI(status: status);
        }
      });
    }
  }

  callBioMetricsAPI({required int status}) {
    processData<dynamic>(
        // _userRepository.sendSelfieVerificationStatus(status: status),
        _authRepository.uploadSelfieV2(status: status, imagePath: ""),
        showLoading: true, onSuccess: (data) {
      if (status == 2) {
        showSelfieVerificationRejectDialog();
      }
      getTrustDetails();
      getUserProfile(showLoading: true);
    });
  }

  void showBioMetricsNotFound() {
    showDialog(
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
                    S.of(context).bioMetricsNotAvailable,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).descNotAvailableBio,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(22),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 36),
                      decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).btnOkay,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: context.textTheme.displayMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }

  manageSelfieVerification() {
    if ((pref.userData?.selfieUpdateAt ?? "").isEmpty) {
      verifyBioMetrics();
    } else {
      var lastLocalTime = (pref.userData?.selfieUpdateAt ?? "").toDateTime();
      final difference =
          (currentServerDate).difference(lastLocalTime ?? DateTime.now());
      //Log.debug(
      //  "GetTimeDifferenceForCompleteProfileDialog: ${difference.inDays}");
      if (difference.inDays >= 30) {
        verifyBioMetrics();
      } else {
        var remainTime = getRemainDays(difference);
        showUpdateDialog(remainDays: remainTime);
      }
    }
    // }
  }

  void showUpdateDialog({required String remainDays}) {
    showDialog(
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
                    S.of(context).titleSelfieVerification,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    "${S.of(context).descSelfieVerification}. your next verification will be in $remainDays",
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(22),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 36),
                      decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).btnOkay,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: context.textTheme.displayMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }

  void showSelfieVerificationRejectDialog() {
    showDialog(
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
                    S.of(context).selfieVerificationRejected,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).descSelfieReject,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(22),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 36),
                      decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).btnOkay,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: context.textTheme.displayMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }

  // void checkBioAuthStatus(AuthenticationStatus didAuthenticate) {
  //   //Log.debug(
  //   //  "CheckIsSuccessOrNot: ${AuthenticationStatus.Success.name == didAuthenticate.name}");
  //   if (didAuthenticate == AuthenticationStatus.Success) {
  //     sendSelfieVerificationStatus(status: 3);
  //   } else if (didAuthenticate == AuthenticationStatus.Failed) {
  //     sendSelfieVerificationStatus(status: 2);
  //   }
  // }

  void checkBioAuthStatus(bool didAuthenticate) {
    if (didAuthenticate == true) {
      sendSelfieVerificationStatus(status: 3);
    } else if (didAuthenticate == false) {
      sendSelfieVerificationStatus(status: 2);
    }
  }

  void notificationRead() {
    processData<dynamic>(
        _userRepository.readAllNotificationByType(
            NotificationType.TRUST_LEVEL_UPDATE.value),
        showLoading: false, onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(
          data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == NotificationType.TRUST_LEVEL_UPDATE.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }
}

class TrustDefinition {
  final String trustName;
  final int trustLevel;

  const TrustDefinition({
    required this.trustName,
    required this.trustLevel,
  });
}
