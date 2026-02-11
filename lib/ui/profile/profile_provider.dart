import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/business_employee_availability/business_employee_availability_view.dart';
import 'package:beemz/ui/business_signup/business_ads/business_ads_view.dart';
import 'package:beemz/ui/business_signup/business_permission/business_permission_view.dart';
import 'package:beemz/ui/business_signup/business_referennce/business_references_view.dart';
import 'package:beemz/ui/business_signup/id_verification/business_id_verification_view.dart';
import 'package:beemz/ui/business_signup/profile/business_profile_view.dart';
import 'package:beemz/ui/chat/inbox_list_view.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/contact_us_view.dart';
import 'package:beemz/ui/employee_availability/assign_business_employee_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/employee_suggestions/employee_suggestions_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_history_view.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/home/trackTraceModel.dart';
import 'package:beemz/ui/individual_signup/home_address/home_address_view.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/individual_signup/register_step_three_view.dart';
import 'package:beemz/ui/individual_signup/selfie_verification/selfie_verification_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/multiple_business_address/multiple_business_address.dart';
import 'package:beemz/ui/my_activity/my_activity_view.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/accounts/accounts_view.dart';
import 'package:beemz/ui/profile/app_setting/app_settings_view.dart';
import 'package:beemz/ui/profile/business_contact/business_contact_view.dart';
import 'package:beemz/ui/profile/perosnal_request/personal_request_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/ui/profile/track_trace/track_trace_view.dart';
import 'package:beemz/ui/profile/trust_setting/trust_setting_view.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/ui/user/user_view.dart';
import 'package:beemz/ui/version/version_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:resources/resources.dart';

class ProfileProvider extends BaseProvider {
  String? profileImage = "";
  String? profileName = "";
  String? profileAddress = "";
  String? profileStatus = "";
  TextEditingController reasonController = TextEditingController();
  int chatUnreadCount = 0;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();

  List<BusinessListModel> listBusinesses = [];
  List<ProfileViewData> profileViewDataList = [];
  List<InboxDetails> chatList = [];
  GlobalKey<FormState> formKey = GlobalKey();

  int requestCount = 0;
  int trustSettingCount = 0;
  int myContactCount = 0;
  int trackAndTraceCount = 0;
  int notificationCount = 0;

  Dio dio = Dio();
  NearBySearch? nearBySearch;

  UserData? userData;
  BusinessData? businessData;

  String selectedProfileId = '0';
  DateTime? selectedDate;
  String inActiveDate = "";
  final List<StreamSubscription> listStreamSubscription = [];

  List<CountObject> notificationCountListdata = [];

  ProfileProvider(super.context);

  @override
  void onCreate() {
    super.onCreate();

    if (pref.isBusinessSelect) {
      getBusinessProfile(
          isBusinessProfileSelect: true,
          businessId: pref.userData?.businessId,
          showLoading: false);
    }

    // pref.menuNotificationCount = '[]';
    commonNotificationHandle();
    unReadNotificationCount();
    updateView();
    selectedDate = DateTime.now();
    listStreamSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
    setProfileViewData();
    unReadChatCount();
    getInboxDetails();
    notifyListeners();
  }

  void showUpdateDialog({required String reason}) {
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
                    S.of(context).rejectReason,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    reason,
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

  void unReadChatCount() async {
    database.unReadCount(pref.userData?.id ?? "").listen((event) {
      chatUnreadCount = event;
      //  Log.success("chatUnreadCount :::::$chatUnreadCount");
      //notifyListeners();
    });
  }

  Future<void> _onBusEvent(BusEvent event) async {
    // Log.success("_onBusEvent Profile :${event.tag}");

    switch (event.tag) {
      case AppConstants.businessCreatedId:
        //Log.debug("GetBusinessCreateId: ${event.data}");
        setCreateBusinessData(event.data);
        break;
      case AppConstants.businessVerifyOrChange:
        //Log.debug("businessVerifyOrChange: ${event.data}");
        setBusinessData(businessId: pref.businessData?.id ?? "");
        break;
      case AppConstants.updateMyBusinessProfile:
        //Log.debug("updateMyBusinessProfile: ${event.data}");
        //Log.debug("BusinessId: $event.data");
        setBusinessData(businessId: event.data.toString());
        getBusinessProfile(isBusinessProfileSelect: true, showLoading: false);
        break;
      case "notificationCountUpdating":
        unReadNotificationCount();
        break;
    }
  }

  void changeProfile() {
    getAllBusiness();
  }

  void getAllBusiness() {
    //Log.debug("BusinessListLength: ${pref.businessListData?.businessListModel.length}");
    listBusinesses.clear();
    listBusinesses.addAll(pref.businessListData?.businessListModel ?? []);
    notifyListeners();
    showCompleteProfileDialog();
  }

  void callProfileAPI({bool isBusinessProfileSelect = false}) {
    if (selectedProfileId != "0") {
      getBusinessProfile(isBusinessProfileSelect: isBusinessProfileSelect);
    } else {
      getUserProfile();
    }
  }

  getBusinessProfile(
      {bool isBusinessProfileSelect = false,
      bool showLoading = true,
      String? businessId}) {
      processData<BusinessData>(
          _authRepository.getBusinessProfile(
              id: businessId ?? selectedProfileId.toString()),
          showLoading: showLoading, onSuccess: (data) {
        print("data isActive == ${data.isApprove}");
        print("data docsUploadStatus == ${data.docsUploadStatus}");
        if (data.isApprove == 1 && data.docsUploadStatus == 1) {
          pref.isBusinessVerify = true;
        } else {
          pref.isBusinessVerify = false;
        }

        if (data.docsUploadStatus == 0) {
          pref.isBusinessDocumentVerify = true;
        } else {
          pref.isBusinessDocumentVerify = false;
        }

      if (data.isDeleted == 0) {
        pref.businessData = data;
        selectedProfileId = isBusinessProfileSelect ? selectedProfileId : "0";
        //Log.debug("selectedProfileId: $selectedProfileId");
        pref.isBusinessSelect = isBusinessProfileSelect;
        businessData = data;
        profileImage = data.image;
        profileName = data.name;
        profileAddress = data.address?.physicalAddress;
        profileStatus = data.businessStatus;
        setBusinessData(businessId: (pref.businessData?.id ?? ""));
      } else {
        selectedProfileId = "0";
        pref.isBusinessSelect = false;
        showDialog(
          context: context,
          builder: (ctx) => RequestDialog(
            title: "business account deletion",
            desc:
                "your business account delete request is in review. if you wish to cancel the delete request send us a mail by selecting request",
            id: pref.businessData?.id ?? "",
          ),
        );
      }
      notifyListeners();
    });
  }

  getUserProfile() {
    processData<UserData>(
      _authRepository.getUserProfile(),
      onSuccess: (data) {
        pref.userData = data;
        pref.isBusinessSelect = false;
        userData = data;
        profileImage = pref.userData?.profilePic;
        profileName = pref.userData?.fullName ?? "";
        profileStatus = pref.userData?.userStatus ?? "";
        profileAddress = pref.userData?.address?.physicalAddress ?? "";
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

  showCompleteProfileDialog() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: ListView.separated(
                itemCount: listBusinesses.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      selectedProfileId = listBusinesses[index].id;
                      callProfileAPI(isBusinessProfileSelect: index > 0);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColor.lightGrey,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppImage.network(
                              Singletons.I.environment.config.imageUrl +
                                  listBusinesses[index].image,
                              width: 36,
                              height: 36,
                              radius: 8,
                              fit: BoxFit.cover,
                              placeHolder: AppImages.placeholderSquare,
                            ),
                            const Gap(10),
                            Flexible(
                              child: Text(
                                listBusinesses[index].name,
                                style: context.textTheme.headlineLarge
                                    ?.copyWith(fontSize: 14),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(20),
              ),
            ),
          );
        });
  }

  void openProfile({bool isProfileChange = false}) {
    //Log.debug("SelectedProfileIdFromPersonal: $selectedProfileId");
    if (isProfileChange) {
      setPersonalData();
    } else {
      // Navigator.of(context).pushNamed(PersonalProfileComplete.routeName).then((value) {
      Navigator.of(context)
          .pushNamed(OtherProfileViewStep2.routeName,
              arguments: OtherDataArguments(
                userId: pref.userData?.id ?? "",
                isBusiness: false,
              ))
          .then((value) {
        // Navigator.of(context).pushNamed(RegisterStepTwoView.routeName).then((value) {
        if (value == true) {
          // setPersonalData();
        }
        updateView();
      });
    }
    notifyListeners();
  }

  void setPersonalData() {
    selectedProfileId = "0";
    pref.isBusinessSelect = false;
    //Log.debug("SelectPersonalProfile: $selectedProfileId");
  }

  void openBusinessProfile({bool isProfileChange = false}) {
    if (isProfileChange) {
      // setBusinessData(businessId: (pref.businessListData?.businessListModel[1].id ?? ""));
      if (pref.businessData == null || pref.businessData?.isDeleted == 1) {
        // getBusinessProfile(isBusinessProfileSelect: true, businessId: pref.businessListData?.businessListModel[1].id);
        getBusinessProfile(
            isBusinessProfileSelect: true,
            businessId: pref.userData?.businessId);
      } else {
        // setBusinessData(businessId: (pref.businessListData?.businessListModel[1].id ?? ""));
        setBusinessData(businessId: (pref.userData?.businessId ?? ""));
      }
      // getBusinessProfile(isBusinessProfileSelect: true,businessId: pref.businessListData?.businessListModel[1].id);
    } else {
      //Log.debug("CreateBusinessProfile");
      //Navigator.of(context).pushNamed(BusinessProfile.routeName, arguments: pref.businessData)
      Navigator.of(context)
          .pushNamed(OtherProfileViewStep2.routeName,
              arguments: OtherDataArguments(
                userId: pref.businessData?.id ?? "",
                isBusiness: true,
              ))
          .then((value) {
        if (value != null && value is String) {
          //Log.debug("BusinessId: $value");
          setBusinessData(businessId: value.toString());
          getBusinessProfile(isBusinessProfileSelect: true);
        }
        updateView();
      });
    }

    notifyListeners();
  }

  void setBusinessData({required String businessId}) {
    selectedProfileId = businessId;
    pref.isBusinessSelect = true;
    businessData = pref.businessData;
    pref.userData = pref.userData?.copyWith(businessId: businessId);
    //Log.debug("selectedProfileId: $selectedProfileId");
    notifyListeners();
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

  void openCreateBusiness() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context).pushNamed(BusinessProfile.routeName).then((value) {
        if (value != null && value is String) {
          setCreateBusinessData(value.toString());
        }
        updateView();
      });
      notifyListeners();
    }
  }

  void setCreateBusinessData(String id) {
    //Log.debug("BusinessId: $id");
    setBusinessData(businessId: id);
    getBusinessProfile(isBusinessProfileSelect: true);
  }

  void openPermission() {
    Navigator.of(context)
        .pushNamed(
            selectedProfileId != "0"
                ? BusinessPermissionView.routeName
                : RegisterStepThreeView.routeName,
            arguments: businessData)
        .then((value) => {
              if (value != null && value is BusinessData) {businessData = value}
            });
  }

  void openReference() {
    // Navigator.of(context).pushNamed(selectedProfileId != "0" ? BusinessReferencesView.routeName : RegistrationReferencesView.routeName, arguments: businessData)
    Navigator.of(context)
        .pushNamed(
            selectedProfileId != "0"
                ? BusinessReferencesView.routeName
                : CreateReferenceView.routeName,
            arguments: businessData)
        .then((value) => {
              if (value != null && value is BusinessData) {businessData = value}
            });
  }

  void openIdVerification() {
    Navigator.of(context)
        .pushNamed(
            selectedProfileId != "0"
                ? BusinessIdVerification.routeName
                : RegistrationIdVerificationView.routeName,
            arguments: businessData)
        .then((value) => {
              if (value != null && value is BusinessData) {businessData = value}
            });
  }

  void openHomeAddress() {
    Navigator.of(context)
        .pushNamed(HomeAddressView.routeName)
        .then((value) => updateView());
  }

  void openRequests() async {
    updateView();
    var result = await Navigator.of(context)
        .pushNamed(PersonalRequestView.routeName) as bool?;

    // Log.success("openRequests :$result");
    // if (result != null) {
    //   unReadNotificationCount();
    //   /*commonNotificationHandle();*/
    // }
  }

  void openSelfieVerification() {
    Navigator.of(context)
        .pushNamed(SelfieVerificationView.routeName)
        .then((value) => updateView());
  }

  void openAds() {
    Navigator.of(context)
        .pushNamed(BusinessAdsView.routeName, arguments: businessData)
        .then((value) => {
              if (value != null && value is BusinessData) {businessData = value}
            });
  }

  void openBusinessAddresses() {
    Navigator.of(context)
        .pushNamed(MultipleBusinessAddress.routeName, arguments: businessData)
        .then((value) => {
              if (value != null && value is BusinessData) {businessData = value}
            });
  }

  void openUser() async {
    var result =
        await Navigator.of(context).pushNamed(UserView.routeName) as bool?;
    if (result != null) {
      /*commonNotificationHandle();*/
      // unReadNotificationCount();
    }
  }

  void onTapEmployees() {
    Navigator.of(context).pushNamed(EmployeeSuggestionsView.routeName,
        arguments: pref.businessData);
  }

  void onTapEmployeesAvailability() {
    Navigator.of(context).pushNamed(AssignBusinessEmployeeView.routeName);
  }

  void openLogin() {
    //Navigator.of(context).pushReplacementNamed(LoginView.routeName);
  }

  void onTapBusinessEmployeesAvailability() {
    Navigator.of(context).pushNamed(BusinessEmployeeAvailabilityView.routeName);
  }

  Future<void> onTapCall() async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: userData?.mobile,
    );
    await launchUrl(launchUri.toString());
  }

  Future<void> onTapLogOut() async {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).btnLogout,
        subTitle: S.of(context).areYouSureYouWantToLogout,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).btnLogout,
            onPressed: () {
              callLogoutAPI();
            }),
      ),
    );
  }

  void updateView() {
    if (pref.isBusinessSelect) {
      //  print(pref.businessData?.toJson());
      businessData = pref.businessData;
      selectedProfileId = pref.businessData?.id ?? "";
      profileImage = pref.businessData?.image;
      profileName = pref.businessData?.name ?? "";
      profileStatus = pref.businessData?.businessStatus ?? "";
      profileAddress = pref.businessData?.address?.physicalAddress ?? "";
    } else {
      profileImage = pref.userData?.profilePic;
      profileName = pref.userData?.fullName ?? "";
      profileStatus = pref.userData?.userStatus ?? "";
      profileAddress = pref.userData?.address?.physicalAddress ?? "";
    }
    notifyListeners();
  }

  void onTapActivity() {
    Navigator.of(context).pushNamed(MyActivityView.routeName,
        arguments:
            TrackTrace(type: "Profile", userImage: pref.userData?.profilePic));
  }

  void onContactUs() {
    Navigator.of(context).pushNamed(ContactUsView.routeName);
  }

  void onTapNotification() async {
    var result = await Navigator.of(context)
            .pushNamed(NotificationView.routeName, arguments: notificationCount)
        as String?;
    commonNotificationHandle();
    //Log.debug("result onTapNotification outer:$result");
    if (result!.contains("other")) {
      //Log.debug("result onTapNotification :$result");
      notificationCount = 0;
      var count = result.replaceAll("other", "");
      notificationCount = count.toInt();
      notifyListeners();
    } else if (result.contains("all")) {
      notificationCount = 0;
      notifyListeners();
    }
  }

  Future<void> onTapEmail() async {
    String? encodeQueryParameters(Map<String, String> params) {
      return params.entries
          .map((MapEntry<String, String> e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&');
    }

    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: userData?.email,
      query: encodeQueryParameters(<String, String>{
        'subject': 'Beemz Support Here.',
      }),
    );
    await launchUrl(launchUri.toString());
  }

  void trackRequest() {
    Navigator.of(context).pushNamed(TraceRequestView.routeName,
        arguments: TrackArgument(type: 'track-request'));
  }

  void trackEnable() {
    Navigator.of(context).pushNamed(TrackHistoryView.routeName,
        arguments: TrackArgument(type: 'track-history'));
  }

  void deleteAccount({String? inActiveDate}) {
    var inActiveRequest = InactiveRequest(
        status: pref.userData?.status == 0 ? 1 : 0, endDate: inActiveDate);
    processData(
      _authRepository.inactiveAccount(inActiveRequest),
      onSuccess: (data) {
        pref.userData =
            pref.userData?.copyWith(status: pref.userData?.status == 0 ? 1 : 0);
        inActiveDate = "";
        notifyListeners();
      },
    );
  }

  void openDatePicker() async {
    var pickedDate = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendar,
      context: context,
      initialDate: selectedDate!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
      firstDate: DateTime.now(),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      inActiveDate = formattedDate;
      selectedDate = pickedDate;
      notifyListeners();
    }
  }

  void setProfileViewData() {
    profileViewDataList = [
      ProfileViewData(
          title: "title",
          image: "image",
          backgroundColor: AppColor.border,
          onTap: () {}),
    ];
  }

  void openBusinessLinkList() {
    Navigator.of(context).pushNamed(LinkedContactView.routeName,
        arguments: LinkData(userId: pref.businessData?.id ?? "", type: 2));
  }

  void openBeemzContact() {
    Navigator.of(context)
        .pushNamed(EmployeeContactView.routeName, arguments: pref.businessData);
  }

  void openEvents() {
    Navigator.of(context)
        .pushNamed(EventHistoryView.routeName, arguments: true);

    /*ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
    );*/
  }

  void openSocials() {
    Navigator.of(context).pushNamed(FeedView.routeName, arguments: true);

    /*ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
  );*/
  }

  void openFastMarketing() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
    );
  }

  void openRepostAnIssue() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context).pushNamed(ReportIssueView.routeName,
          arguments:
              ReportTypeArgsModel(reportToTypeId: ReportToType.common.index));
    }
  }

  void checkAppUpdates() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    launchUrl(
        "https://play.google.com/store/apps/details?id=${packageInfo.packageName}&hl=en-GB");
  }

  void checkVersion() {
    Navigator.of(context).pushNamed(VersionView.routeName);
  }

  void openInboxChat() {
    Navigator.of(context).pushNamed(InboxListView.routeName, arguments: true);
  }

  void openBusinessRequestList() {
    Navigator.of(context).pushNamed(RequestView.routeName);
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

  void openTrustSetting() {
    Navigator.of(context).pushNamed(TrustSettingView.routeName).then((value) {
      if (pref.isBusinessSelect) {
        getBusinessProfile(isBusinessProfileSelect: true, showLoading: false);
      }
    });
  }

  void trackTraceView() async {
    var result = await Navigator.of(context).pushNamed(TrackTraceView.routeName)
        as String?;

    //Log.debug("result :$result");

    if (!result.isNullOrEmpty) {
      /*commonNotificationHandle();*/
      // unReadNotificationCount();
    }
  }

  void openAppSettings() {
    Navigator.of(context).pushNamed(AppSettingsView.routeName);
  }

  void openBusinessContacts() {
    Navigator.of(context).pushNamed(BusinessContactView.routeName);
  }

  void chatBackUp({
    required void Function(bool isSuccess) onSuccess,
  }) async {
    if (chatList.isNotEmpty) {
      final dbFolder = await database.chatBackUp();

      File source1 = File('$dbFolder/app_database.sqlite');

      if (await source1.absolute.exists()) {
        String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";

        File fileNew = File(filePath);
        if (await fileNew.absolute.exists()) {
          //Log.debug("CallFromAlreadyExists");
          await fileNew.absolute.delete(recursive: true);
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
          onSuccess(true);
          /*Uint8List bytes = await source1.readAsBytes();
        await fileNew.writeAsBytes(bytes);*/
        } else {
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
          onSuccess(true);
        }
        /*ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
              S.current.chatBackupSuccessfully,
              textAlign: TextAlign.center,
            )),
      );*/
      } else {
        /*ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.current.somethingWentWrong)),
      );*/
      }
    } else {
      onSuccess(true);
    }
  }

  // void chatBackUpRestore() async {
  //   bool dbFolder = await database.checkRestoreBackUp(pref.userData?.id ?? "");

  //   if (dbFolder) {
  //     String databasesPath = await database.chatBackUp();
  //     var dbPath = "$databasesPath/backup/beemz_${pref.userData?.id}.sqlite";
  //     if (dbPath.isNotEmpty && await File(dbPath).exists()) {
  //       File source = File("$databasesPath/app_database.sqlite");
  //       Uint8List bytes = await File(dbPath).readAsBytes();
  //       await source.writeAsBytes(bytes);
  //     }
  //   } else {
  //    // Log.error("Not Exit");
  //   }
  // }

  commonNotificationHandle() {
    requestCount = 0;
    trustSettingCount = 0;
    myContactCount = 0;
    trackAndTraceCount = 0;

    List<dynamic> countDataList = jsonDecode(pref.menuNotificationCount);
    notificationCountListdata = List<CountObject>.from(
        countDataList.map((data) => CountObject.fromJson(data)));

    //Log.debug(" pref.menuNotificationCount commonNotificationHandle:${jsonEncode(notificationCountListdata)}");

    for (var element in notificationCountListdata) {
      if (element.type == NotificationType.TRACE_USER_REQUEST.value ||
          element.type == NotificationType.TRACE_USER_REQUEST_APPROVE.value) {
        trackAndTraceCount += element.count;
      } else if (element.type == NotificationType.TRUST_LEVEL_UPDATE.value) {
        trustSettingCount = element.count;
      } else if (element.type == NotificationType.SINGLE_REQUEST.value) {
        myContactCount = element.count;
      } else if (element.type == NotificationType.REFERENCE_REQUEST.value ||
          element.type == NotificationType.EMPLOYEE_REQUEST.value ||
          element.type == NotificationType.PARENT_VERIFICATION_REQUEST.value ||
          element.type ==
              NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
        requestCount += element.count;

        //Log.debug("GetRequestCount: $requestCount");
      }
    }
    pref.menuNotificationCount = jsonEncode(notificationCountListdata);
    notifyListeners();
  }

  unReadNotificationCount() {
    Map<String, dynamic> map = {};
    map['isRead'] = false;
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      var unReadCount = getUnReadNotificationCount(notificationList: response);
      //Log.debug("GetUnreadCount: $unReadCount");
      // notificationCount = unReadCount;
      notificationCount = response.count ?? 0;

      List<CountObject> notificationCountList = [];
      response.notificationData?.forEach((element) {
        var count = CountObject(type: element.chatData?.type ?? '', count: 1);

        if (notificationCountList.isNullOrEmpty) {
          notificationCountList.add(count);
        } else {
          CountObject? newObject;

          for (var element in notificationCountList) {
            if (element.type == count.type) {
              newObject = element;
              break;
            }
          }
          if (newObject != null) {
            notificationCountList
                .firstWhere((element) => element.type == newObject?.type)
                .count++;
          } else {
            notificationCountList.add(count);
          }
        }
      });

      pref.menuNotificationCount = jsonEncode(notificationCountList);

      notificationCountListdata = notificationCountList;
      //Log.debug("unReadNotificationCount type count :${jsonDecode(pref.menuNotificationCount)}");

      commonNotificationHandle();
    }, showLoading: false);
  }

  void onTapSendRequest() async {
    if (formKey.currentState!.validate()) {
      if (selectedProfileId == "0") {
        context.hideKeyboard();
        await processData<dynamic>(
            _authRepository.sendDeleteRequest(
              deleteAccountRequest: DeleteAccountRequest(
                  reason: reasonController.text.trim(), status: 0),
            ), onSuccess: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("${data['messgae']}")),
          );
          callLogoutAPI();
        });
      } else {
        context.hideKeyboard();
        await processData<dynamic>(
            _authRepository.sendDeleteRequest(
              deleteAccountRequest: DeleteAccountRequest(
                  reason: reasonController.text.trim(),
                  status: 1,
                  businessId: pref.businessData?.id ?? ""),
            ), onSuccess: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("${data['messgae']}")),
          );
          Navigator.of(context).pop();
          pref.businessData = pref.businessData?.copyWith(isDeleted: 1);
          openProfile(isProfileChange: true);
        });
      }
    }
  }

  Future<bool> onBack() async {
    eventBus.fire("notificationCountUpdating");
    Navigator.pop(context, notificationCount);
    return true;
  }

  void openPolicy() {}

  void openTerms() {}

  void callLogoutAPI() {
    processData(_authRepository.userLogOut(), onSuccess: (response) {
      handleLoader(true);
      chatBackUp(onSuccess: (isSuccess) async {
        handleLoader(false);
        var countryCode = pref.myCountryCode;
        Singletons.I.pref.clear();
        Singletons.I.pref.isFirstTime = false;
        pref.myCountryCode = countryCode;
        Singletons.I.database.clearAllTables();
        Singletons.I.socket.disconnect();
        /* handleLoader(true);
        await FirebaseMessaging.instance.unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAll);
        await FirebaseMessaging.instance.unsubscribeFromTopic(AppConstants.topicSubscribeBeemzIos);
        await FirebaseMessaging.instance.unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAndroid);
        handleLoader(false);*/
        Navigator.of(context)
            .pushNamedAndRemoveUntil(LoginView.routeName, (route) => false);
      });
    });
  }

  void unSubscribeTopic() {
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAll);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzIos);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAndroid);
  }

  Future<void> getInboxDetails() async {
    List<InboxDetails> list =
        await Singletons.I.database.getInboxDetails(pref.userData!.id!);
    List<InboxDetails> listBusiness =
        await Singletons.I.database.getBusinessInboxDetails(pref.userData!.id!);
    List<InboxDetails> listGroups =
        await Singletons.I.database.getGroupInboxDetails(pref.userData!.id!);

    // Log.success("chatList DATA ::: ${jsonEncode(list)}");
    // Log.success("listBusiness DATA ::: ${jsonEncode(listBusiness)}");
    // Log.success("listGroups DATA ::: ${jsonEncode(listGroups)}");

    chatList = List.from(list)
      ..addAll(listBusiness)
      ..addAll(listGroups);
    notifyListeners();
  }

  void accountView() {
    Navigator.of(context).pushNamed(AccountView.routeName).then((value) {
      if (pref.businessData?.isDeleted == 1) {
        selectedProfileId = "0";
        pref.isBusinessSelect = false;
        notifyListeners();
      }
    });
  }
}
