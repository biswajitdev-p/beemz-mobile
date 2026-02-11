import 'package:beemz/app/app.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/profile/profile_provider.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  static const String routeName = "/profile";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileProvider(context),
      child: const ProfileView(),
    );
  }

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<ProfileProvider>().onBack,
      child: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
            color: context.colorScheme.background,
            image: const DecorationImage(
                image: AssetImage(
                  AppImages.bottomBg,
                ),
                alignment: Alignment.bottomRight)),
        child: Scaffold(
          appBar: CommonAppBar(
            title: Text(
                context.watch<ProfileProvider>().selectedProfileId == "0"
                    ? S.of(context).titlePersonalMenu
                    : S.of(context).titleBusinessMenu),
            actions: [
              IconButton(
                onPressed: () {
                  context.read<ProfileProvider>().onTapLogOut();
                },
                splashRadius: 24,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: AppImage.asset(
                  AppImages.logout,
                  color: context.colorScheme.background,
                  fit: BoxFit.cover,
                ),
              )
            ],
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: context.bottomPadding + 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*headerView(),
                const Gap(14),*/
                profileInformationView(),
                if (context.read<ProfileProvider>().selectedProfileId !=
                    "0") ...[
                  ///Business Locations
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).decBusinessAddress,
                    image: AppImage.asset(
                      AppImages.locationIconLarge,
                      color: context.colorScheme.surface,
                    ),
                    backgroundColor: const Color(0xFF404EFF),
                    onTap: () {
                      context.read<ProfileProvider>().openBusinessAddresses();
                    },
                  )
                ],
                // trustSettingView(),
                const Gap(14),
                CommonProfileTile(
                  title: Singletons.I.pref.isBusinessSelect
                      ? S.of(context).titleBusinessDocument
                      : S.of(context).titleTrustSettings,
                  image: AppImage.asset(
                    AppImages.idVerification,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().openTrustSetting();
                  },
                  backgroundColor: const Color(0xFFF152FF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).btnPermissions,
                  image: AppImage.asset(
                    AppImages.permission,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().openPermission();
                  },
                  backgroundColor: const Color(0xFFFF5E4B),
                ),

                ///Personal User View
                if (context.read<ProfileProvider>().selectedProfileId ==
                    "0") ...[
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleRequests,
                    image: AppImage.asset(
                      AppImages.personalRequest,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().openRequests();
                    },
                    backgroundColor: const Color(0xFF404EFF),
                    isNotificationCountShow: true,
                    notificationCount:
                        context.watch<ProfileProvider>().requestCount,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleMyContacts,
                    image: AppImage.asset(
                      AppImages.myContacts,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().openUser();
                    },
                    backgroundColor: const Color(0xFFFF7302),
                    isNotificationCountShow: true,
                    notificationCount:
                        context.watch<ProfileProvider>().myContactCount,
                  ),
                  const Gap(14),
                  chatView(),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleLocationLog,
                    image: AppImage.asset(
                      AppImages.map,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().onTapActivity();
                    },
                    backgroundColor: const Color(0xFFFF5E4B),
                  ),
                  //trackTraceView(),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleTrackTrace,
                    image: AppImage.asset(
                      AppImages.trackRequest,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().trackTraceView();
                    },
                    backgroundColor: const Color(0xFFF152FF),
                    isNotificationCountShow: true,
                    notificationCount:
                        context.watch<ProfileProvider>().trackAndTraceCount,
                  ),
                  socialEventView(),
                  /*const Gap(14),
                  rideView(),*/
                ],
                if (context.read<ProfileProvider>().selectedProfileId !=
                    "0") ...[
                  // contactsView(),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleBusinessContacts,
                    image: AppImage.asset(
                      AppImages.businessLinkList,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().openBusinessContacts();
                    },
                    backgroundColor: const Color(0xFFF152FF),
                  ),
                ],

                ///Employee View
                if (context.read<ProfileProvider>().selectedProfileId !=
                    "0") ...[
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleEmployees,
                    image: AppImage.asset(
                      AppImages.employee,
                      color: context.colorScheme.surface,
                    ),
                    // onTap: context.read<ProfileProvider>().onTapEmployees,
                    onTap: context
                        .read<ProfileProvider>()
                        .onTapEmployeesAvailability,
                    backgroundColor: const Color(0xFFFF70AD),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    // title: S.of(context).employeeAvailability,
                    title: S.of(context).employeeLeaveRequests,
                    image: AppImage.asset(
                      AppImages.employeeAvailability,
                      color: context.colorScheme.background,
                    ),
                    onTap: context
                        .read<ProfileProvider>()
                        .onTapBusinessEmployeesAvailability,
                    backgroundColor: AppColor.green,
                  ),

                  /*const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).employeeAvailability,
                    image: AppImage.asset(
                      AppImages.employeeAvailability,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<ProfileProvider>().onTapEmployeesAvailability,
                    backgroundColor: const Color(0xFF9852FF),
                  )*/
                ],
                if (context.read<ProfileProvider>().selectedProfileId !=
                    "0") ...[
                  const Gap(14),
                  chatView(),
                  socialEventView(),
                ],
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).titleFastMarketing,
                  image: AppImage.asset(
                    AppImages.fastMarketing,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().openFastMarketing();
                  },
                  backgroundColor: const Color(0xFFF152FF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).titleReportAnIssue,
                  image: AppImage.asset(
                    AppImages.repostIssue,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().openRepostAnIssue();
                  },
                  backgroundColor: const Color(0xFF00CF73),
                ),
                const Gap(14),

                CommonProfileTile(
                  title: S.of(context).notifications,
                  image: AppImage.asset(
                    AppImages.notifications,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().onTapNotification();
                  },
                  backgroundColor: const Color(0xFFFF70AD),
                  isNotificationCountShow: true,
                  notificationCount:
                      context.watch<ProfileProvider>().notificationCount,
                ),
                if (context.read<ProfileProvider>().selectedProfileId ==
                    "0") ...[
                  //personalUserSettingView(),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleAppSettings,
                    image: AppImage.asset(
                      AppImages.updates,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<ProfileProvider>().openAppSettings();
                    },
                    backgroundColor: const Color(0xFFF152FF),
                  ),
                  /*const Gap(14),
                  CommonProfileTile(
                    title: Singletons.I.pref.userData?.status == 0 ? S.of(context).titleActiveAccount : S.of(context).titleInactiveAccount,
                    image: AppImage.asset(
                      AppImages.createBusiness,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      if (Singletons.I.pref.userData?.status == 0) {
                        context.read<ProfileProvider>().deleteAccount();
                      } else {
                        showDialog(
                            context: context,
                            builder: (_) {
                              return ChangeNotifierProvider<ProfileProvider>.value(
                                value: context.read<ProfileProvider>(),
                                child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: InActiveDialog()),
                              );
                            });
                      }
                    },
                    backgroundColor: const Color(0xFF404EFF),
                  ),*/
                ],
                const Gap(14),
                CommonProfileTile(
                  title: "account",
                  image: AppImage.asset(
                    AppImages.createBusiness,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().accountView();
                  },
                  backgroundColor: const Color(0xFF404EFF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).titleContactUs,
                  image: AppImage.asset(
                    AppImages.contactUs,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<ProfileProvider>().onContactUs();
                  },
                  backgroundColor: const Color(0xFFFF7302),
                ),
                /*const Gap(14),
                context.read<ProfileProvider>().selectedProfileId == "0"
                    ? CommonProfileTile(
                        title: S.of(context).deleteYourAccount,
                        image: AppImage.asset(
                          AppImages.deleteIcon,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (_) {
                                return ChangeNotifierProvider<ProfileProvider>.value(
                                  value: context.read<ProfileProvider>(),
                                  child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: DeleteAccount()),
                                );
                              });
                        },
                        backgroundColor: const Color(0xFFF152FF),
                      )
                    : CommonProfileTile(
                        title: S.of(context).deleteYourBusiness,
                        image: AppImage.asset(
                          AppImages.deleteIcon,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (_) {
                                return ChangeNotifierProvider<ProfileProvider>.value(
                                  value: context.read<ProfileProvider>(),
                                  child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: DeleteAccount()),
                                );
                              });
                        },
                        backgroundColor: const Color(0xFFF152FF),
                      ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }

  rideView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).titleRideShare,
          style: context.textTheme.headlineLarge
              ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
        ),
        const Gap(8),
        CommonProfileTile(
          title: S.of(context).titleLookingForARide,
          image: AppImage.asset(
            AppImages.lookingForRides,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleOfferingARide,
          image: AppImage.asset(
            AppImages.offeringRide,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFFF5E4B),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleSavedTrips,
          image: AppImage.asset(
            AppImages.savedTrips,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFF404EFF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleSavedRides,
          image: AppImage.asset(
            AppImages.savedRides,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFFF70AD),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleMatchedRidesRequests,
          image: AppImage.asset(
            AppImages.matchRideRequest,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFF9852FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titlePostedTrips,
          image: AppImage.asset(
            AppImages.postedTrips,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleRideHistory,
          image: AppImage.asset(
            AppImages.rideHistory,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFFF5E4B),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleValidateAsADriver,
          image: AppImage.asset(
            AppImages.validateAsDriver,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFF404EFF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleNotifications,
          image: AppImage.asset(
            AppImages.notifications,
            color: context.colorScheme.surface,
          ),
          onTap: () {},
          backgroundColor: const Color(0xFFFF70AD),
        ),
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
      ],
    );
  }

  /*trustSettingView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(14),
        Text(
          S.of(context).titleTrustSettings,
          style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
        ),
        const Gap(8),
        CommonProfileTile(
          title: S.of(context).titleIdVerification,
          image: AppImage.asset(
            AppImages.idVerification,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openIdVerification();
          },
          backgroundColor: const Color(0xFFF152FF),
          isSuffix: !Singletons.I.pref.isBusinessSelect,
          suffixIcon: context.read<ProfileProvider>().getVerificationIcon(status: Singletons.I.pref.userData?.trustDetails?.id ?? 0),
        ),
        if (context.read<ProfileProvider>().selectedProfileId == "0") ...[
          const Gap(14),
          CommonProfileTile(
            title: S.of(context).titleSelfieVerification,
            image: AppImage.asset(
              AppImages.selfieVerification,
              color: context.colorScheme.surface,
            ),
            onTap: () {
              context.read<ProfileProvider>().openSelfieVerification();
            },
            backgroundColor: const Color(0xFFFF5E4B),
            isSuffix: true,
            suffixIcon: context.read<ProfileProvider>().getVerificationIcon(status: Singletons.I.pref.userData?.trustDetails?.image ?? 0),
          ),
          const Gap(14),
          CommonProfileTile(
            title: S.of(context).decHomeAddress,
            image: AppImage.asset(
              AppImages.map,
              color: context.colorScheme.surface,
            ),
            onTap: () {
              context.read<ProfileProvider>().openHomeAddress();
            },
            backgroundColor: const Color(0xFF404EFF),
            isSuffix: true,
            suffixIcon: context.read<ProfileProvider>().getVerificationIcon(status: Singletons.I.pref.userData?.trustDetails?.address ?? 0),
          ),
          const Gap(14),
          CommonProfileTile(
            title: S.of(context).titleReferenceStatus,
            image: AppImage.asset(
              AppImages.reference,
              color: context.colorScheme.surface,
            ),
            onTap: () {
              context.read<ProfileProvider>().openReference();
            },
            backgroundColor: const Color(0xFFFF70AD),
            isSuffix: true,
            suffixIcon: context.read<ProfileProvider>().getVerificationIcon(status: Singletons.I.pref.userData?.trustDetails?.reference ?? 0),
          ),
        ],
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
      ],
    );
  }*/

  profileInformationView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonProfileTile(
          title: S.of(context).titlePersonalProfile,
          image: AppImage.asset(
            AppImages.profile,
            color: context.colorScheme.surface,
          ),
          backgroundColor: const Color(0xFFF152FF),
          onTap: () {
            context.read<ProfileProvider>().openProfile(
                  isProfileChange:
                      context.read<ProfileProvider>().selectedProfileId != "0",
                );
          },
          isSelect: context.watch<ProfileProvider>().selectedProfileId == "0",
          isSuffix: true,
        ),
        const Gap(14),
        CommonProfileTile(
          // title: (Singletons.I.pref.businessListData?.businessListModel.length ?? 0) > 1
          title: ((Singletons.I.pref.userData?.businessId ?? "").isNotEmpty)
              ? S.of(context).titleBusinessProfile
              : S.of(context).titleCreateBusiness,
          image: AppImage.asset(
            AppImages.businessProfile,
            color: context.colorScheme.surface,
          ),
          backgroundColor: const Color(0xFFFF5E4B),
          onTap: () {
            print("${Singletons.I.pref.businessData?.docsUploadStatus},docsUploadStatus===========================");
            // if ((Singletons.I.pref.businessListData?.businessListModel.length ?? 0) > 1) {
            if ((Singletons.I.pref.userData?.businessId ?? "").isNotEmpty) {
              
              context.read<ProfileProvider>().openBusinessProfile(
                    isProfileChange:
                        context.read<ProfileProvider>().selectedProfileId ==
                            "0",
                  );
            } else {
              context.read<ProfileProvider>().openCreateBusiness();
            }
          },
          isSelect: context.watch<ProfileProvider>().selectedProfileId != "0",
          // isSuffix: (Singletons.I.pref.businessListData?.businessListModel.length ?? 0) > 1,
          isSuffix: (Singletons.I.pref.userData?.businessId ?? "").isNotEmpty,
          // isUnverify: (Singletons.I.pref.businessListData?.businessListModel.length ?? 0) > 1
          isUnverify: (Singletons.I.pref.userData?.businessId ?? "").isNotEmpty
              ? (Singletons.I.pref.businessData?.isMobileVerified == 0 ||
                  Singletons.I.pref.businessData?.isEmailVerified == 0)
              : false,
          showRejectReason: () => context
              .read<ProfileProvider>()
              .showUpdateDialog(
                  reason: Singletons.I.pref.businessData?.rejectReason ?? ""),
          isApprove: Singletons.I.pref.businessData?.docsUploadStatus,
          // isApprove: (Singletons.I.pref.businessData?.docsUploadStatus ?? -1) == BusinessDocsUploadStatus.accept.value,
        ),
        const Gap(14),
        Divider(color: AppColor.grey.shade200),
      ],
    );
  }

  /*trackTraceView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(14),
        Text(
          S.of(context).titleTrackTrace,
          style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
        ),
        const Gap(8),
        CommonProfileTile(
          title: S.of(context).titleTrackRequests,
          image: AppImage.asset(
            AppImages.trackRequest,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().trackRequest();
          },
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleTrackingEnabled,
          image: AppImage.asset(
            AppImages.trackingEnable,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().trackEnable();
          },
          backgroundColor: const Color(0xFFFF7302),
        ),
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
      ],
    );
  }*/

  socialEventView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).posts,
          image: AppImage.asset(
            AppImages.socials,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openSocials();
          },
          backgroundColor: const Color(0xFF404EFF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleEvents,
          image: AppImage.asset(
            AppImages.eventsMenu,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openEvents();
          },
          backgroundColor: const Color(0xFFFF70AD),
        ),
      ],
    );
  }

  contactsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
        const Gap(14),
        Text(
          S.of(context).btnContacts,
          style: context.textTheme.headlineLarge
              ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
        ),
        const Gap(8),
        CommonProfileTile(
          title: S.of(context).titleBusinessLinkedList,
          image: AppImage.asset(
            AppImages.businessLinkList,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openBusinessLinkList();
          },
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleBeemzContacts,
          image: AppImage.asset(
            AppImages.beemzContacts,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openBeemzContact();
          },
          backgroundColor: const Color(0xFFFF7302),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleBusinessRequests,
          image: AppImage.asset(
            AppImages.businessRequest,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().openBusinessRequestList();
          },
          backgroundColor: const Color(0xFF404EFF),
        ),
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
      ],
    );
  }

  chatView() {
    return GestureDetector(
      onTap: () => context.read<ProfileProvider>().openInboxChat(),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColor.lightGrey,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                elevation: 5,
                borderOnForeground: false,
                child: Container(
                  height: 36,
                  width: 36,
                  color: const Color(0xFF00CF73),
                  child: AppImage.asset(
                    AppImages.chats,
                    color: context.colorScheme.surface,
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Text(
                  S.of(context).titleChats,
                  style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.onSecondary, fontSize: 14),
                ),
              ),
              // if (context.watch<ProfileProvider>().chatUnreadCount > 0)
              if (context.watch<NotificationCountProvider>().notificationCount >
                  0)
                CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColor.red,
                  child: Text(
                      "${context.watch<NotificationCountProvider>().notificationCount}",
                      style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onPrimary, fontSize: 10)),
                )
            ],
          ),
        ),
      ),
    );
  }

  personalUserSettingView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(14),
        Text(
          S.of(context).titleAppSettings,
          style: context.textTheme.headlineLarge
              ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
        ),
        const Gap(8),
        CommonProfileTile(
          title: S.of(context).titleUpdates,
          image: AppImage.asset(
            AppImages.updates,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().checkAppUpdates();
          },
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
        CommonProfileTile(
          title: S.of(context).titleVersion,
          image: AppImage.asset(
            AppImages.versions,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            context.read<ProfileProvider>().checkVersion();
          },
          backgroundColor: const Color(0xFF404EFF),
        ),
        const Gap(14),
        const Divider(color: AppColor.lightGrey),
        const Gap(14),
        CommonProfileTile(
          title: Singletons.I.pref.userData?.status == 0
              ? S.of(context).titleActiveAccount
              : S.of(context).titleInactiveAccount,
          image: AppImage.asset(
            AppImages.createBusiness,
            color: context.colorScheme.surface,
          ),
          onTap: () {
            if (Singletons.I.pref.userData?.status == 0) {
              context.read<ProfileProvider>().deleteAccount();
            } else {
              showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider<ProfileProvider>.value(
                      value: context.read<ProfileProvider>(),
                      child: const Dialog(
                          insetPadding: EdgeInsets.symmetric(horizontal: 20),
                          child: InActiveDialog()),
                    );
                  });
            }
          },
          backgroundColor: const Color(0xFFF152FF),
        ),
        const Gap(14),
      ],
    );
  }

  headerView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (context.watch<ProfileProvider>().selectedProfileId == "0") ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppImage.circleNetwork(
                Singletons.I.environment.config.imageUrl +
                    context.read<ProfileProvider>().profileImage.toString(),
                size: 80,
                fit: BoxFit.cover,
                placeHolder: AppImages.userProfilePlaceHolder,
              ),
              const Gap(15),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((context.read<ProfileProvider>().profileName ?? "")
                        .isNotEmpty) ...[
                      Text(
                        context.read<ProfileProvider>().profileName ?? "",
                        style: context.textTheme.headlineLarge?.copyWith(
                            color: context.colorScheme.onSecondary,
                            fontSize: 16),
                      ),
                    ],
                    if ((context.read<ProfileProvider>().profileStatus ?? "")
                        .isNotEmpty) ...[
                      const Gap(5),
                      Container(
                        constraints:
                            const BoxConstraints(minWidth: 100, maxWidth: 200),
                        child: Text(
                          context.read<ProfileProvider>().profileStatus ?? "",
                          style: context.textTheme.titleMedium?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                              fontSize: 16,
                              overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                    if ((context.read<ProfileProvider>().profileAddress ?? "")
                        .isNotEmpty) ...[
                      const Gap(5),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: AppImage.asset(AppImages.locationGrey,
                                height: 11, width: 9),
                          ),
                          const Gap(5),
                          Expanded(
                            child: Text(
                              context.read<ProfileProvider>().profileAddress ??
                                  "",
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.titleMedium?.copyWith(
                                color: context.colorScheme.surfaceVariant,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const Gap(14),
                  ],
                ),
              ),
              const Gap(10),
              InkWell(
                  onTap: () {
                    context.read<ProfileProvider>().onTapLogOut();
                  },
                  child: const AppImage.asset(
                    AppImages.logout,
                    color: Color(0xFFFD4A4C),
                    fit: BoxFit.cover,
                  )),
            ],
          ),
          const Gap(14),
          const Divider(color: AppColor.lightGrey),
        ],
      ],
    );
  }
}

class InActiveDialog extends StatefulWidget {
  const InActiveDialog({Key? key}) : super(key: key);

  @override
  State<InActiveDialog> createState() => _InActiveDialogState();
}

class _InActiveDialogState extends State<InActiveDialog> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 31, bottom: 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).titleInactiveAccount,
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge?.copyWith(fontSize: 18),
          ),
          const Gap(14),
          Text(
            S.of(context).descInactiveAccount,
            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
          ),
          const Gap(14),
          OutlinedButton(
            onPressed: () {
              context.read<ProfileProvider>().openDatePicker();
            },
            style: OutlinedButton.styleFrom(
              backgroundColor: context.colorScheme.background,
              foregroundColor: context.colorScheme.surfaceVariant,
              side: BorderSide(
                  color: context.colorScheme.surfaceVariant, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                      context.watch<ProfileProvider>().inActiveDate.isEmpty
                          ? S.of(context).txtSelectDateForInactiveAccount
                          : context.watch<ProfileProvider>().inActiveDate),
                ),
                const Gap(8),
                AppImage.asset(
                  AppImages.calendar,
                  fit: BoxFit.cover,
                  height: 20,
                  width: 20,
                  color: context.colorScheme.surfaceVariant,
                ),
              ],
            ),
          ),
          const Gap(31),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.lightCard, elevation: 0),
                  child: FittedBox(
                    child: Text(
                      S.of(context).cancel,
                      style: context.textTheme.headlineLarge?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(16),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<ProfileProvider>().deleteAccount(
                        inActiveDate:
                            context.read<ProfileProvider>().inActiveDate);
                    Navigator.of(context).pop();
                  },
                  child: FittedBox(
                    fit: BoxFit.fill,
                    child: Text(
                      S.of(context).btnInactive,
                      style: context.textTheme.headlineLarge?.copyWith(
                        color: context.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DeleteAccount extends StatelessWidget {
  const DeleteAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding:
            const EdgeInsets.only(left: 24, right: 24, top: 31, bottom: 26),
        child: Form(
          key: context.read<ProfileProvider>().formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AppImage.asset(
                AppImages.deleteAccount,
                width: 80,
                height: 80,
              ),
              const Gap(20),
              Text(
                S.of(context).confirmation,
                style: context.textTheme.headlineLarge?.copyWith(
                    color: context.colorScheme.primary, fontSize: 20),
              ),
              const Gap(14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  Singletons.I.pref.isBusinessSelect
                      ? "are you sure you want to delete your business account?"
                      : S
                          .of(context)
                          .areYouSureYouWantToDeleteYourAccountMention,
                  style: context.textTheme.labelMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ),
              const Gap(20),
              TextFormField(
                controller: context.read<ProfileProvider>().reasonController,
                maxLines: 5,
                decoration:
                    InputDecoration(hintText: S.of(context).writeYourReason),
                validator: (value) {
                  if (value!.isEmpty) {
                    return S.of(context).pleaseEnterValidReason;
                  }
                  return null;
                },
              ),
              const Gap(30),
              ElevatedButton(
                onPressed: () {
                  context.read<ProfileProvider>().onTapSendRequest();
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

class CommonProfileTile extends StatelessWidget implements PreferredSizeWidget {
  CommonProfileTile(
      {Key? key,
      required this.title,
      required this.image,
      this.onTap,
      this.showRejectReason,
      required this.backgroundColor,
      this.isSelect = false,
      this.isSuffix = false,
      this.isUnverify = false,
      this.isPrefixRequired = true,
      this.suffixIcon,
      this.isApprove,
      this.padding,
      this.notificationCount,
      this.isNotificationCountShow = false})
      : super(key: key);

  final String title;
  final String? suffixIcon;
  final Widget image;
  final VoidCallback? onTap;
  final VoidCallback? showRejectReason;
  final EdgeInsetsGeometry? padding;
  final Color backgroundColor;
  final bool isSelect;
  final bool isSuffix;
  final bool isNotificationCountShow;
  final int? notificationCount;
  final bool isPrefixRequired;
  final bool isUnverify;
  final int? isApprove;

  @override
  Widget build(BuildContext context) {
     print('isApprove status-----------222222222222222222222222222222222--: ${isApprove.toString()}');
     print('isUnverify status-------ffffffffffffffffffffffffffff------: ${isUnverify.toString()}');
    return GestureDetector(
      onTap: () => {onTap!()},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColor.lightGrey,
        ),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(12),
          child: Row(
            children: [
              if (isPrefixRequired) ...[
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  elevation: 5,
                  borderOnForeground: false,
                  child: Container(
                    height: 36,
                    width: 36,
                    color: backgroundColor,
                    child: image,
                  ),
                ),
                const Gap(12),
              ],
              Expanded(
                child: Row(
                  children: [
                    Text(
                      title,
                      style: context.textTheme.headlineLarge?.copyWith(
                          color: context.colorScheme.onSecondary, fontSize: 14),
                    ),
                    const Gap(2),
                    // if (isUnverify ||
                    if (
                        (isUnverify ||
                            isApprove ==
                                BusinessDocsUploadStatus.pending.value)) ...[
                      const AppImage.asset(
                        AppImages.verify,
                        height: 18,
                        width: 18,
                        color: Colors.orange,
                      )
                     
                    ] else if (isApprove != null &&
                        isApprove == BusinessDocsUploadStatus.accept.value  ) ...[
                      const AppImage.asset(
                        AppImages.verify,
                        height: 18,
                        width: 18,
                        color: Colors.blue,
                      ),
                    ] 
                    else if (isApprove != null &&
                        isApprove == BusinessDocsUploadStatus.reject.value) ...[
                      InkWell(
                        onTap: () => showRejectReason!(),
                        child: const AppImage.asset(
                            AppImages.verify,
                        height: 18,
                        width: 18,
                        color: Colors.orange,
                          // AppImages.rejected,
                          // height: 18,
                          // width: 18,
                        ),
                      ),
                    ],
                  
                  ],
                ),
              ),
              if (isSuffix) ...[
                (suffixIcon ?? "").isEmpty
                    ? SvgPicture.asset(
                        (isSelect
                            ? AppImages.selectedProfile
                            : AppImages.unSelectProfile),
                      )
                    : AppImage.asset(
                        suffixIcon ?? AppImages.unverify,
                        height: 18,
                        width: 18,
                      )
              ],
              if (isNotificationCountShow && notificationCount! > 0) ...[
                CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColor.red,
                  child: Text(
                      (notificationCount ?? 0) > 99
                          ? "99+"
                          : "$notificationCount",
                      style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onPrimary,
                          fontSize: (notificationCount ?? 0) > 99 ? 8 : 10)),
                )
              ]
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class ProfileViewData {
  final String title;
  final String image;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const ProfileViewData({
    required this.title,
    required this.image,
    required this.backgroundColor,
    required this.onTap,
  });
}
