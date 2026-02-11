import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_location_map_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_map_argument.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shimmer/shimmer.dart';

part 'other_profile_provider.dart';

class OtherProfileView extends StatefulWidget {
  const OtherProfileView({Key? key}) : super(key: key);

  static const String routeName = "other_profile";

  static Widget builder(BuildContext context) {
    var args = context.args as OtherDataArguments;
    //Log.debug("GetOtherUserArgs: ${args.groupData?.toJson()}");
    return ChangeNotifierProvider(
      create: (context) =>
          OtherProfileProvider(context, otherDataArguments: args),
      child: const OtherProfileView(),
    );
  }

  @override
  State<OtherProfileView> createState() => _TrustLevelCorrectionState();
}

class _TrustLevelCorrectionState extends State<OtherProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
          title: Text(
            context.read<OtherProfileProvider>().otherDataResponse?.name ?? "",
          ),
          actions: [
            if (context
                .watch<OtherProfileProvider>()
                .otherDataArguments
                .isBusiness) ...[
              InkWell(
                onTap: () {
                  context.read<OtherProfileProvider>().onTapMap();
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppImage.asset(
                    AppImages.map,
                    color: context.colorScheme.background,
                    height: 34,
                  ),
                ),
              ),
            ],
            InkWell(
              onTap: () {
                context.read<OtherProfileProvider>().openReportIssue();
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 12, right: 12),
                child: AppImage.asset(
                  AppImages.repostIssue,
                  color: context.colorScheme.surface,
                ),
              ),
            )
          ]),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ///Other Profile view
              if (context.watch<OtherProfileProvider>().otherDataResponse !=
                  null) ...[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  if ((context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.visibility
                                              .picture ??
                                          false) ||
                                      (context
                                              .read<OtherProfileProvider>()
                                              .otherDataArguments
                                              .groupData !=
                                          null)) {
                                    context
                                        .read<OtherProfileProvider>()
                                        .openProfileImage(context
                                            .read<OtherProfileProvider>()
                                            .otherDataResponse!
                                            .profilePic!);
                                  }
                                },
                                child: AppImage.circleNetwork(
                                  (context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.visibility
                                                  .picture ??
                                              false) ||
                                          (context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataArguments
                                                  .groupData !=
                                              null)
                                      ? Singletons
                                              .I.environment.config.imageUrl +
                                          (context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse!
                                                  .profilePic ??
                                              "")
                                      : "",
                                  size: 80,
                                  fit: BoxFit.cover,
                                  placeHolder: AppImages.userProfilePlaceHolder,
                                ),
                              ),
                              const Gap(20),
                              if (context
                                      .read<OtherProfileProvider>()
                                      .otherDataArguments
                                      .groupData ==
                                  null) ...[
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      commonPost(
                                          count: context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse!
                                              .linkedUserCount
                                              .toString(),
                                          title: S.of(context).linked,
                                          onPress: context
                                              .read<OtherProfileProvider>()
                                              .onLinkedOpen),
                                      const Gap(10),
                                      commonPost(
                                        count: /*context.watch<OtherProfileProvider>().otherDataResponse!.postCount
                                  .toString()*/
                                            "0",
                                        title: S.of(context).posts,
                                        onPress: context
                                            .read<OtherProfileProvider>()
                                            .viewPost,
                                      ),
                                      const Gap(10),
                                      commonPost(
                                          count:
                                              "0" /*context.watch<OtherProfileProvider>().otherDataResponse!
                                    .eventsCount.toString()*/
                                          ,
                                          title: S.of(context).events,
                                          onPress: context
                                              .read<OtherProfileProvider>()
                                              .viewEvents),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const Gap(18),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    context
                                        .watch<OtherProfileProvider>()
                                        .otherDataResponse!
                                        .name
                                        .toString(),
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.1,
                                            fontSize: 16),
                                  ),
                                  if (context
                                          .read<OtherProfileProvider>()
                                          .groupData !=
                                      null) ...[
                                    const Gap(5),
                                    Text(
                                      context
                                                  .read<OtherProfileProvider>()
                                                  .groupData!
                                                  .private ==
                                              true
                                          ? "(private)"
                                          : "(public)",
                                      style: context.textTheme.displayMedium
                                          ?.copyWith(
                                              overflow: TextOverflow.ellipsis,
                                              color: AppColor.textPrimaryLight),
                                    ),
                                  ]
                                ],
                              ),
                              if (!(context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.employee
                                              ?.businessId ??
                                          "")
                                      .isNullOrEmpty &&
                                  (isValidTimeRange(
                                      context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.employee
                                              ?.workHour
                                              ?.startTime ??
                                          "",
                                      context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.employee
                                              ?.workHour
                                              ?.endTime ??
                                          "")) &&
                                  isTodayAvailable(context
                                          .watch<OtherProfileProvider>()
                                          .otherDataResponse
                                          ?.employee
                                          ?.workDays ??
                                      []) &&
                                  (context
                                          .watch<OtherProfileProvider>()
                                          .otherDataResponse
                                          ?.permissionData
                                          ?.visibility
                                          .designation ??
                                      true) &&
                                  calculateDistance(
                                        context
                                            .read<OtherProfileProvider>()
                                            .latitude,
                                        context
                                            .read<OtherProfileProvider>()
                                            .longitude,
                                        context
                                            .watch<OtherProfileProvider>()
                                            .otherDataResponse
                                            ?.location
                                            ?.coordinates
                                            .last,
                                        context
                                            .watch<OtherProfileProvider>()
                                            .otherDataResponse
                                            ?.location
                                            ?.coordinates
                                            .first,
                                      ) <=
                                      1) ...[
                                const Gap(8),
                                Row(
                                  children: [
                                    const AppImage.asset(AppImages.bagIcon,
                                        height: 16,
                                        width: 16,
                                        fit: BoxFit.cover),
                                    const Gap(8),
                                    Expanded(
                                      child: Text(
                                        "${context.watch<OtherProfileProvider>().otherDataResponse?.employee?.businessName} (${context.watch<OtherProfileProvider>().otherDataResponse?.employee?.designation})",
                                        // peopleData.employees?.businessName ?? "",
                                        style: context.textTheme.displayMedium
                                            ?.copyWith(
                                                overflow: TextOverflow.ellipsis,
                                                color:
                                                    AppColor.textPrimaryLight),
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                        softWrap: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              if (((context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse!
                                              .userStatus ??
                                          "")
                                      .isNotEmpty) &&
                                  (context
                                          .watch<OtherProfileProvider>()
                                          .otherDataResponse!
                                          .permissionData
                                          ?.visibility
                                          .status ??
                                      true)) ...[
                                const Gap(6),
                                Text(
                                  context
                                      .watch<OtherProfileProvider>()
                                      .otherDataResponse!
                                      .userStatus!,
                                  style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.onSurfaceVariant,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                              /*if (((context.watch<OtherProfileProvider>().otherDataResponse!.permissionData?.location.withPublic ?? true) ||
                                  ((context.watch<OtherProfileProvider>().otherDataResponse!.permissionData?.location.withLinkedContact ?? false) &&
                                      context.watch<OtherProfileProvider>().otherDataResponse!.friendStatus == 3) ||
                                  (context.watch<OtherProfileProvider>().otherDataResponse!.permissionData?.location.whileUsingApp ?? false)) &&
                                  !(context.watch<OtherProfileProvider>().otherDataResponse!.permissionData?.location.notShared ?? false)) ...[],*/

                              if (isValidLocationPermission(
                                isPublic: context
                                        .watch<OtherProfileProvider>()
                                        .otherDataResponse!
                                        .permissionData
                                        ?.location
                                        .withPublic ??
                                    true,
                                friendStatus: context
                                    .watch<OtherProfileProvider>()
                                    .otherDataResponse!
                                    .friendStatus,
                                contact: context
                                    .watch<OtherProfileProvider>()
                                    .otherDataResponse!
                                    .contact,
                                isLinkedContact: context
                                        .watch<OtherProfileProvider>()
                                        .otherDataResponse!
                                        .permissionData
                                        ?.location
                                        .withLinkedContact ??
                                    false,
                                isWhileUsingApp: context
                                        .watch<OtherProfileProvider>()
                                        .otherDataResponse!
                                        .permissionData
                                        ?.location
                                        .whileUsingApp ??
                                    false,
                                isNotShared: context
                                        .watch<OtherProfileProvider>()
                                        .otherDataResponse!
                                        .permissionData
                                        ?.location
                                        .notShared ??
                                    false,
                              )) ...[
                                if (!(Singletons.I.pref.userData?.permissions
                                            ?.location.notShared ??
                                        false) ||
                                    context
                                        .read<OtherProfileProvider>()
                                        .otherDataArguments
                                        .isBusiness) ...[
                                  const Gap(6),
                                  Row(
                                    children: [
                                      const AppImage.asset(AppImages.location2,
                                          width: 9, height: 10.86),
                                      const Gap(4),
                                      Expanded(
                                        child: Text(
                                          context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse!
                                                  .address ??
                                              S.of(context).notProvided,
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: context.colorScheme
                                                      .surfaceVariant,
                                                  letterSpacing: 0.1),
                                        ),
                                      )
                                    ],
                                  ),
                                ] else ...[
                                  const Gap(6),
                                  Row(
                                    children: [
                                      const AppImage.asset(AppImages.location2,
                                          width: 9, height: 10.86),
                                      const Gap(4),
                                      Expanded(
                                        child: Text(
                                          S.of(context).noLocationAvailable,
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: context.colorScheme
                                                      .surfaceVariant,
                                                  letterSpacing: 0.1),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ],
                              const Gap(6),
                              if (context
                                          .read<OtherProfileProvider>()
                                          .groupData ==
                                      null &&
                                  !context
                                      .read<OtherProfileProvider>()
                                      .otherDataArguments
                                      .isBusiness) ...[
                                Row(
                                  children: [
                                    Text(
                                      S.of(context).textTrustLevel,
                                      style: context.textTheme.headlineLarge
                                          ?.copyWith(
                                              color: AppColor.lightblack),
                                    ),
                                    const Gap(4),
                                    RatingBarIndicator(
                                      itemBuilder: (context, index) =>
                                          const AppImage.asset(
                                        AppImages.fullRating,
                                        height: 15,
                                        width: 15,
                                      ),
                                      itemSize: 15,
                                      itemCount: 5,
                                      rating: context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.trust ??
                                          0,
                                      unratedColor: AppColor.grey,
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                          if (context.read<OtherProfileProvider>().groupData ==
                              null) ...[
                            if (context
                                    .read<OtherProfileProvider>()
                                    .otherDataResponse
                                    ?.userId !=
                                Singletons.I.pref.userData?.id) ...[
                              const Gap(18),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: context
                                          .read<OtherProfileProvider>()
                                          .userLink,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 24),
                                        decoration: BoxDecoration(
                                          color: context
                                              .colorScheme.primaryContainer,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(8)),
                                        ),
                                        child: Center(
                                          child: Center(
                                            child: Text(
                                              getStatusName(context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse!
                                                  .friendStatus),
                                              style: context
                                                  .textTheme.displayMedium
                                                  ?.copyWith(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (context
                                          .read<OtherProfileProvider>()
                                          .otherDataResponse
                                          ?.ownerId !=
                                      Singletons.I.pref.userData?.id) ...[
                                    if ((context
                                                    .watch<
                                                        OtherProfileProvider>()
                                                    .otherDataResponse
                                                    ?.friendStatus ==
                                                3 ||
                                            (context
                                                    .read<
                                                        OtherProfileProvider>()
                                                    .otherDataResponse
                                                    ?.permissionData
                                                    ?.acceptMessage
                                                    .public ??
                                                true)) &&
                                        !context
                                            .watch<OtherProfileProvider>()
                                            .otherDataArguments
                                            .isBusiness) ...[
                                      const Gap(8),
                                      InkWell(
                                        onTap: context
                                            .read<OtherProfileProvider>()
                                            .onChatButtonTap,
                                        child: getChatButtonForList(
                                          isContactPermission: context
                                                  .read<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.acceptMessage
                                                  .contact ??
                                              true,
                                          isPublic: context
                                                  .read<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.acceptMessage
                                                  .public ??
                                              true,
                                          contact: context
                                                  .read<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.contact ??
                                              0,
                                          friendStatus: context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.friendStatus ??
                                              0,
                                          height: 48,
                                          width: 48,
                                          margin:
                                              const EdgeInsetsDirectional.all(
                                                  0),
                                        ),
                                      ),
                                    ] else if (context
                                        .watch<OtherProfileProvider>()
                                        .otherDataArguments
                                        .isBusiness) ...[
                                      InkWell(
                                        onTap: context
                                            .read<OtherProfileProvider>()
                                            .onChatButtonTap,
                                        child: getChatButtonForList(
                                          isContactPermission: true,
                                          isPublic: true,
                                          contact: 1,
                                          friendStatus: 3,
                                          height: 48,
                                          width: 48,
                                          margin:
                                              const EdgeInsetsDirectional.only(
                                                  start: 8),
                                        ),
                                      ),
                                    ],
                                  ],
                                  if (!context
                                      .watch<OtherProfileProvider>()
                                      .otherDataArguments
                                      .isBusiness) ...[
                                    const Gap(8),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<OtherProfileProvider>()
                                            .openNavigateRoute();
                                      },
                                      child: getNavigateButtonForList(
                                        contact: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.contact ??
                                            0,
                                        friendStatus: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.friendStatus ??
                                            0,
                                        isBeemzOnly: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .whileUsingApp ??
                                            false,
                                        isPublic: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .withPublic ??
                                            true,
                                        isNotSharing: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .notShared ??
                                            false,
                                        isNavigation: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.visibility
                                                .navigationLocation ??
                                            true,
                                        isLinkedContact: context
                                                .read<OtherProfileProvider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .withLinkedContact ??
                                            false,
                                        fit: BoxFit.cover,
                                        height: 48,
                                        width: 48,
                                        margin:
                                            const EdgeInsetsDirectional.all(0),
                                      ),
                                    ),
                                  ] else if (context
                                      .watch<OtherProfileProvider>()
                                      .otherDataArguments
                                      .isBusiness) ...[
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<OtherProfileProvider>()
                                            .openNavigateRoute();
                                      },
                                      child: getNavigateButtonForList(
                                        contact: 1,
                                        friendStatus: 3,
                                        isBeemzOnly: false,
                                        isPublic: true,
                                        isNotSharing: false,
                                        isLinkedContact: false,
                                        isNavigation: true,
                                        fit: BoxFit.cover,
                                        height: 48,
                                        width: 48,
                                        margin:
                                            const EdgeInsetsDirectional.only(
                                                start: 8),
                                      ),
                                    ),
                                  ],
                                  const Gap(8),
                                  InkWell(
                                    onTap: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(S
                                              .of(context)
                                              .thisFeaturesIsNotAvailable),
                                        ),
                                      );
                                    },
                                    child: getRideButtonForList(
                                      buildContext: context,
                                      contact: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.contact ??
                                          0,
                                      friendStatus: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.friendStatus ??
                                          0,
                                      isBeemzOnly: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.location
                                              .whileUsingApp ??
                                          false,
                                      isPublic: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.location
                                              .withPublic ??
                                          true,
                                      isNotSharing: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.location
                                              .notShared ??
                                          false,
                                      isLinkedContact: context
                                              .read<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.location
                                              .withLinkedContact ??
                                          false,
                                      fit: BoxFit.cover,
                                      height: 48,
                                      width: 48,
                                      margin:
                                          const EdgeInsetsDirectional.all(0),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ] else ...[
                            const Gap(18),
                            (context
                                    .read<OtherProfileProvider>()
                                    .membersList
                                    .isEmpty)
                                ? Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 24),
                                      decoration: BoxDecoration(
                                        color: context
                                            .colorScheme.primaryContainer,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: const Text(''),
                                    ),
                                  )
                                : InkWell(
                                    onTap: context
                                        .read<OtherProfileProvider>()
                                        .joinGroup,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 24),
                                      decoration: BoxDecoration(
                                        color: context
                                            .colorScheme.primaryContainer,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: Center(
                                        child: Center(
                                          child: Text(
                                            // context.watch<OtherProfileProvider>().isMyGroup ? S.of(context).openChat :  context.watch<OtherProfileProvider>().isMyGroup == -1? S.of(context).joinGroup:"",
                                            context
                                                    .watch<
                                                        OtherProfileProvider>()
                                                    .isMyGroup
                                                ? S.of(context).openChat
                                                : S.of(context).joinGroup,
                                            // context.read<OtherProfileProvider>().getButtonName(),
                                            style: context
                                                .textTheme.displayMedium
                                                ?.copyWith(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          ],
                        ],
                      ),
                      const Gap(24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (context.read<OtherProfileProvider>().groupData ==
                              null) ...[
                            Text(
                              S.of(context).bio,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            ),
                          ] else ...[
                            Text(
                              S.of(context).groupDescription,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            ),
                          ],
                          const Gap(10),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  ((context
                                                  .watch<OtherProfileProvider>()
                                                  .otherDataResponse
                                                  ?.bio ??
                                              "")
                                          .isNotEmpty)
                                      ? (context
                                              .watch<OtherProfileProvider>()
                                              .otherDataResponse
                                              ?.bio ??
                                          "")
                                      : S.of(context).noInformationAvailable,
                                  textAlign: TextAlign.start,
                                  style: context.textTheme.labelMedium
                                      ?.copyWith(
                                          color: context
                                              .colorScheme.onSurfaceVariant,
                                          letterSpacing: 0.5,
                                          height: 1.75),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],

              if (context.read<OtherProfileProvider>().groupData == null) ...[
                ///Business Employees
                if (context
                    .watch<OtherProfileProvider>()
                    .otherDataArguments
                    .isBusiness) ...[
                  if (context
                      .watch<OtherProfileProvider>()
                      .assignEmployee
                      .isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).titleEmployees,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  color: AppColor.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            ),
                          ),
                          const Gap(4),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 95,
                      child: ListView.separated(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            var businessUser = context
                                .read<OtherProfileProvider>()
                                .assignEmployee[index];
                            //Log.debug("UserID: ${Singletons.I.pref.userData?.id}, Business UserID: ${businessUser.id}");
                            return Row(
                              children: [
                                if (index == 0) ...[const Gap(16)],
                                SizedBox(
                                  height: 90,
                                  width: 75,
                                  child: InkWell(
                                    onTap: () => context
                                        .read<OtherProfileProvider>()
                                        .openOtherUserProfile(
                                            businessUser.userId!),
                                    child: Column(
                                      children: [
                                        AppImage.circleNetwork(
                                          businessUser.permissions?.visibility
                                                      .picture ??
                                                  true
                                              ? "${Singletons.I.environment.config.imageUrl}${businessUser.image ?? ""}"
                                              : "",
                                          size: 44,
                                          fit: BoxFit.cover,
                                          placeHolder:
                                              AppImages.userProfilePlaceHolder,
                                        ),
                                        const Gap(4),
                                        Text(
                                          businessUser.fullName ??
                                              businessUser.userName ??
                                              "",
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          style: context.textTheme.titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 10,
                                          ),
                                        ),
                                        if (businessUser.creator == 1) ...[
                                          Text(
                                            businessUser.designation ?? "",
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 10,
                                                    color: context
                                                        .colorScheme.primary),
                                          ),
                                          const Gap(2),
                                          Text(
                                            "(primary)",
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 10,
                                                    color: context
                                                        .colorScheme.primary),
                                          ),
                                        ] else ...[
                                          Text(
                                            businessUser.designation ?? "",
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 10,
                                                    color: context
                                                        .colorScheme.primary),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                                if (index ==
                                    context
                                            .read<OtherProfileProvider>()
                                            .assignEmployee
                                            .length -
                                        1) ...[const Gap(16)],
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => const Gap(4),
                          itemCount: context
                              .read<OtherProfileProvider>()
                              .assignEmployee
                              .length),
                    )
                  ],
                ] else ...[
                  ///Nearest People
                  if (!(Singletons
                          .I.pref.userData?.permissions?.location.notShared ??
                      false)) ...[
                    if (context
                        .watch<OtherProfileProvider>()
                        .nearestPeopleList
                        .isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                S.of(context).nearbypeoples,
                                style: context.textTheme.headlineLarge
                                    ?.copyWith(
                                        color: AppColor.textPrimary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                              ),
                            ),
                            const Gap(4),
                            /*Text(
                                S.of(context).seeAll,
                                style: context.textTheme.headlineLarge?.copyWith(
                                    color: context.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 14),
                              ),*/
                          ],
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 65,
                        child: ListView.separated(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              var nearestData = context
                                  .read<OtherProfileProvider>()
                                  .nearestPeopleList[index];
                              return InkWell(
                                onTap: () => context
                                    .read<OtherProfileProvider>()
                                    .openOtherUserProfile(nearestData.userId),
                                child: Row(
                                  children: [
                                    if (index == 0) ...[const Gap(16)],
                                    SizedBox(
                                      height: 65,
                                      width: 75,
                                      child: Column(
                                        children: [
                                          AppImage.circleNetwork(
                                            (nearestData.visibility?.picture ??
                                                    false)
                                                ? "${Singletons.I.environment.config.imageUrl}${nearestData.profilePic ?? ""}"
                                                : "",
                                            size: 44,
                                            fit: BoxFit.cover,
                                            placeHolder: AppImages
                                                .userProfilePlaceHolder,
                                          ),
                                          const Gap(4),
                                          Text(
                                            nearestData.fullName ??
                                                nearestData.name ??
                                                "",
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            style: context.textTheme.titleLarge
                                                ?.copyWith(
                                              color: AppColor.lightblack,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (index ==
                                        context
                                                .read<OtherProfileProvider>()
                                                .nearestPeopleList
                                                .length -
                                            1) ...[const Gap(16)],
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => const Gap(4),
                            itemCount: context
                                .read<OtherProfileProvider>()
                                .nearestPeopleList
                                .length),
                      )
                    ],
                  ],
                ],
              ] else ...[
                ///Group Members List
                if (context
                    .watch<OtherProfileProvider>()
                    .membersList
                    .isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            S.of(context).groupMembers,
                            style: context.textTheme.headlineLarge?.copyWith(
                                color: AppColor.textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                          ),
                        ),
                        const Gap(4),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 100,
                    child: ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          var groupMembers = context
                              .read<OtherProfileProvider>()
                              .membersList[index];
                          return InkWell(
                            onTap: () {
                              context
                                  .read<OtherProfileProvider>()
                                  .openOtherUserProfile(
                                      groupMembers.userId ?? "");
                            },
                            child: Row(
                              children: [
                                if (index == 0) ...[const Gap(16)],
                                SizedBox(
                                  height: 95,
                                  width: 75,
                                  child: Column(
                                    children: [
                                      AppImage.circleNetwork(
                                        "${Singletons.I.environment.config.imageUrl}${groupMembers.image ?? ""}",
                                        size: 44,
                                        fit: BoxFit.cover,
                                        placeHolder:
                                            AppImages.userProfilePlaceHolder,
                                      ),
                                      const Gap(4),
                                      Text(
                                        groupMembers.name ?? "",
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        style: context.textTheme.titleLarge
                                            ?.copyWith(
                                          color: AppColor.lightblack,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 10,
                                        ),
                                      ),
                                      if (groupMembers.isAdmin) ...[
                                        Text(
                                          "(admin)",
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          style: context.textTheme.titleLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                  color: context
                                                      .colorScheme.primary),
                                        ),
                                      ],
                                      if (groupMembers.sId ==
                                          Singletons.I.pref.userData?.id) ...[
                                        Text(
                                          "(you)",
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          style: context.textTheme.titleLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                  color: context
                                                      .colorScheme.primary),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (index ==
                                    context
                                            .read<OtherProfileProvider>()
                                            .nearestPeopleList
                                            .length -
                                        1) ...[const Gap(16)],
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(4),
                        itemCount: context
                            .read<OtherProfileProvider>()
                            .membersList
                            .length),
                  )
                ],
              ],

              ///Business Locations
              if (context
                      .watch<OtherProfileProvider>()
                      .otherDataArguments
                      .isBusiness &&
                  context
                      .read<OtherProfileProvider>()
                      .addressList
                      .isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "business locations",
                        style: context.textTheme.headlineLarge?.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      ),
                      const Gap(12),
                      ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          var addressData = context
                              .read<OtherProfileProvider>()
                              .addressList[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: context.colorScheme.surfaceVariant
                                      .withOpacity(0.5),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                            child: ListTile(
                              onTap: () {
                                context
                                    .read<OtherProfileProvider>()
                                    .onTapSelectLocation(index);
                              },
                              horizontalTitleGap: 6,
                              leading: AppImage.circleNetwork(
                                // Singletons.I.environment.config.imageUrl + (addressData.image ?? " "),
                                Singletons.I.environment.config.imageUrl +
                                    (context
                                            .watch<OtherProfileProvider>()
                                            .otherDataResponse!
                                            .profilePic ??
                                        ""),
                                size: 45,
                                fit: BoxFit.cover,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                              title: Text(
                                addressData.businessName ?? "",
                                style: context.textTheme.headlineLarge
                                    ?.copyWith(
                                        color: context
                                            .colorScheme.onSurfaceVariant,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.1,
                                        fontSize: 16),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    addressData.businessLocationName ?? "",
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(letterSpacing: 0.1),
                                  ),
                                  const Gap(4),
                                  Row(
                                    children: [
                                      const AppImage.asset(AppImages.location2,
                                          width: 9, height: 10.86),
                                      const Gap(4),
                                      Expanded(
                                        child: Text(
                                          addressData.physicalAddress ?? "",
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: context.colorScheme
                                                      .surfaceVariant,
                                                  letterSpacing: 0.1),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(12),
                        itemCount: context
                            .read<OtherProfileProvider>()
                            .addressList
                            .length,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  commonImages({required String image, double? height, double? width}) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: context.colorScheme.primary.withOpacity(0.18),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Center(
        child: AppImage.asset(
          image,
          color: context.colorScheme.primary,
        ),
      ),
    );
  }

  commonPost(
      {required String count, required String title, VoidCallback? onPress}) {
    return InkWell(
      onTap: onPress,
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.primary.withOpacity(0.05),
          borderRadius: const BorderRadius.all(Radius.circular(5)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 7, 15, 7),
          child: Column(
            children: [
              Text(
                count,
                style: context.textTheme.headlineLarge?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontSize: 18,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                title,
                style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
