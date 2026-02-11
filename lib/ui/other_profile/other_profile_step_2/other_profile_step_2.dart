import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/photo_grid_view.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/business_signup/profile/business_profile_view.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/feed/other_post/other_post_view.dart';
import 'package:beemz/ui/individual_signup/personal_profile_complete/personal_profile_complete.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_location_map_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_map_argument.dart';
import 'package:beemz/ui/other_profile/my_event/my_event_list_view.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'other_profile_step_2_provider.dart';

class OtherProfileViewStep2 extends StatefulWidget {
  const OtherProfileViewStep2({Key? key}) : super(key: key);

  static const String routeName = "other_profile_step_2";

  static Widget builder(BuildContext context) {
    var args = context.args as OtherDataArguments;
    //Log.debug("GetOtherUserArgs: ${args.groupData?.toJson()}");
    return ChangeNotifierProvider(
      create: (context) =>
          OtherProfileStep2Provider(context, otherDataArguments: args),
      child: const OtherProfileViewStep2(),
    );
  }

  @override
  State<OtherProfileViewStep2> createState() => _OtherProfileViewStep2State();
}

class _OtherProfileViewStep2State extends State<OtherProfileViewStep2> {
  bool _buttonEnabled = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: context.bottomPadding + 16),
        child: Consumer<OtherProfileStep2Provider>(
            builder: (context, value, child) {
          //   value.otherDataResponse == null ? SizedBox(
          //     height: MediaQuery.of(context).size.height * 0.5,
          //       child: const Center(child: CircularProgressIndicator(),)):

          return Column(
            children: [
              Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 180,
                        child: InkWell(
                          onTap: () {
                            inspect(context
                                .read<OtherProfileStep2Provider>()
                                .otherDataResponse);
                            print(
                                "${context.read<OtherProfileStep2Provider>().otherDataResponse},otherDataResponseotherDataResponseotherDataResponseotherDataResponseotherDataResponseotherDataResponse,");
                            /*if ((context.read<OtherProfileStep2Provider>().otherDataResponse?.permissionData?.visibility.picture ?? false) ||
                                (context.read<OtherProfileStep2Provider>().otherDataArguments.groupData != null)) {
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .openProfileImage(context.read<OtherProfileStep2Provider>().otherDataResponse?.bannerImage ?? "");
                            }*/

                            if (isBannerImageShow(
                                  context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.permissionData
                                          ?.bannerImgPermission ??
                                      0,
                                  context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.friendStatus ??
                                      0,
                                  context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataArguments
                                          .isBusiness
                                      ? context
                                              .read<OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.isFollowBusiness ??
                                          0
                                      : context
                                              .read<OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.isFollow ??
                                          0,
                                ) ||
                                context
                                        .read<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.userId ==
                                    Singletons.I.pref.userData?.id) {
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .openProfileImage(context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.bannerImage ??
                                      "");
                            }
                          },
                          child: AppImage.network(
                            isBannerImageShow(
                                      context
                                              .watch<
                                                  OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.permissionData
                                              ?.bannerImgPermission ??
                                          0,
                                      context
                                              .watch<
                                                  OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.friendStatus ??
                                          0,
                                      context
                                              .watch<
                                                  OtherProfileStep2Provider>()
                                              .otherDataArguments
                                              .isBusiness
                                          ? context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.isFollowBusiness ??
                                              0
                                          : context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.isFollow ??
                                              0,
                                    ) ||
                                    context
                                            .read<OtherProfileStep2Provider>()
                                            .otherDataResponse
                                            ?.userId ==
                                        Singletons.I.pref.userData?.id
                                ? (Singletons.I.environment.config.imageUrl +
                                    (context
                                            .watch<OtherProfileStep2Provider>()
                                            .otherDataResponse
                                            ?.bannerImage ??
                                        ""))
                                : "",
                            fit: BoxFit.cover,
                            placeHolder: AppImages.placeholderSquare,
                          ),
                        ),
                      ),
                      const Gap(30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(22),
                            Row(
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      context
                                              .watch<
                                                  OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.name
                                              .toString() ??
                                          "",
                                      style: context.textTheme.headlineLarge
                                          ?.copyWith(
                                              color: context
                                                  .colorScheme.onSurfaceVariant,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: 0.1,
                                              fontSize: 16),
                                    ),

                                    ///my code desgination
                                    // Text(
                                    //   context
                                    //           .watch<
                                    //               OtherProfileStep2Provider>()
                                    //           .otherDataResponse!.designationData?.toString() ?? "",

                                    //   style: context.textTheme.headlineLarge
                                    //       ?.copyWith(
                                    //           color: context
                                    //               .colorScheme.onSurfaceVariant,
                                    //           fontWeight: FontWeight.w600,
                                    //           letterSpacing: 0.1,
                                    //           fontSize: 16),
                                    // ),
                                    if (context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse !=
                                            null &&
                                        !context
                                            .watch<OtherProfileStep2Provider>()
                                            .otherDataResponse!
                                            .businessId
                                            .isNullOrEmpty &&
                                        context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse!
                                                .businessIsApprove !=
                                            null) ...[
                                      const Gap(8),
                                      AppImage.asset(
                                        AppImages.verify,
                                        height: 18,
                                        width: 18,
                                        color: context
                                                        .watch<
                                                            OtherProfileStep2Provider>()
                                                        .otherDataResponse!
                                                        .businessIsApprove ==
                                                    1 &&
                                                context
                                                        .watch<
                                                            OtherProfileStep2Provider>()
                                                        .otherDataResponse!
                                                        .docsUploadStatus ==
                                                    1
                                            ? Colors.blue
                                            : Colors.orange,
                                      ),
                                    ]
                                  ],
                                ),
                                if (context
                                        .read<OtherProfileStep2Provider>()
                                        .groupData !=
                                    null) ...[
                                  const Gap(5),
                                  Text(
                                    context
                                                .read<
                                                    OtherProfileStep2Provider>()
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
                          
                            /*if (!(context.watch<OtherProfileStep2Provider>().otherDataResponse?.employee?.businessId ?? "").isNullOrEmpty &&
                                (isValidTimeRange(context.watch<OtherProfileStep2Provider>().otherDataResponse?.employee?.workHour?.startTime ?? "",
                                    context.watch<OtherProfileStep2Provider>().otherDataResponse?.employee?.workHour?.endTime ?? "")) &&
                                (context.watch<OtherProfileStep2Provider>().otherDataResponse?.permissionData?.visibility.designation ?? true)) ...[
                                  */
                            if (checkIsEmployeeOrNot(
                              employeeData: context
                                  .watch<OtherProfileStep2Provider>()
                                  .otherDataResponse
                                  ?.employee,
                              isDesignationShow: context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataResponse
                                      ?.permissionData
                                      ?.visibility
                                      .designation ??
                                  true,
                              designationShowType: context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataResponse
                                      ?.permissionData
                                      ?.designation
                                      ?.showDesignationOn ??
                                  1,
                              employeeLocation: LatLng(
                                context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.location
                                        ?.coordinates
                                        .last ??
                                    0,
                                context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.location
                                        ?.coordinates
                                        .first ??
                                    0,
                              ),
                            )) ...[
                              const Gap(8),
                              Row(
                                children: [
                                  AppImage.asset(
                                    AppImages.bagIcon,
                                    height: 16,
                                    width: 16,
                                    fit: BoxFit.cover,
                                    color: context.colorScheme.primary,
                                  ),
                                  const Gap(8),
                                  Expanded(
                                    child: Text(
                                      "${context.watch<OtherProfileStep2Provider>().otherDataResponse?.employee?.businessName} (${context.watch<OtherProfileStep2Provider>().otherDataResponse?.employee?.designation})",
                                      // peopleData.employees?.businessName ?? "",
                                      style: context.textTheme.displayMedium
                                          ?.copyWith(
                                        overflow: TextOverflow.ellipsis,
                                        color: context.colorScheme.primary,
                                      ),
                                      textAlign: TextAlign.start,
                                      maxLines: 2,
                                      softWrap: true,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (((context
                                            .watch<OtherProfileStep2Provider>()
                                            .otherDataResponse
                                            ?.userStatus ??
                                        "")
                                    .isNotEmpty) &&
                                (context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataResponse!
                                        .permissionData
                                        ?.visibility
                                        .status ??
                                    true) &&
                                !context
                                    .read<OtherProfileStep2Provider>()
                                    .otherDataArguments
                                    .isBusiness) ...[
                              const Gap(6),
                              Text(
                                context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.userStatus ??
                                    "",
                                style: context.textTheme.labelLarge?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                            if (context
                                        .read<OtherProfileStep2Provider>()
                                        .businessWorkingHours !=
                                    null &&
                                context
                                    .read<OtherProfileStep2Provider>()
                                    .otherDataArguments
                                    .isBusiness) ...[
                              if (context
                                  .watch<OtherProfileStep2Provider>()
                                  .getWorkingStatus(context
                                      .read<OtherProfileStep2Provider>()
                                      .businessWorkingHours!)
                                  .isNotEmpty) ...[
                                const Gap(6),
                                Text(
                                  context
                                      .watch<OtherProfileStep2Provider>()
                                      .getWorkingStatus(context
                                          .read<OtherProfileStep2Provider>()
                                          .businessWorkingHours!),
                                  style:
                                      context.textTheme.displayMedium?.copyWith(
                                    color: context.colorScheme.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ],

                            /*/// Temp Closed
                            if ((context.watch<OtherProfileStep2Provider>().otherDataResponse?.isTempClose == 1)) ...[
                              const Gap(6),
                              Text(
                                "temporary closed",
                                style: context.textTheme.displayMedium?.copyWith(
                                  color: context.colorScheme.surfaceVariant,
                                  fontSize: 12,
                                ),
                              ),
                            ]
                            /// Working hours not empty
                            else if (context.read<OtherProfileStep2Provider>().otherDataArguments.isBusiness &&
                                (context.read<OtherProfileStep2Provider>().otherDataResponse?.workingBusinessDays ?? []).isNotEmpty &&
                                context.read<OtherProfileStep2Provider>().businessWorkingHours != null) ...[
                              const Gap(6),
                              /// Open for today or closed
                              if ((context.watch<OtherProfileStep2Provider>().businessWorkingHours?.openTime ?? "").isNotEmpty) ...[
                                Text(
                                  isValidTimeRange(context.read<OtherProfileStep2Provider>().businessWorkingHours?.openUtcTime ?? "",
                                              context.read<OtherProfileStep2Provider>().businessWorkingHours?.closeUtcTime ?? "") &&
                                          context.read<OtherProfileStep2Provider>().businessWorkingHours?.isOpenDay == 1
                                      ? "open - closes ${getConvertTime(context.read<OtherProfileStep2Provider>().businessWorkingHours?.closeUtcTime ?? "", format: "hh:mm a").toLowerCase()}"
                                      : context.watch<OtherProfileStep2Provider>().closedTime,
                                  style: context.textTheme.displayMedium?.copyWith(
                                    color: isValidTimeRange(context.read<OtherProfileStep2Provider>().businessWorkingHours?.openUtcTime ?? "",
                                            context.read<OtherProfileStep2Provider>().businessWorkingHours?.closeUtcTime ?? "") &&
                                        context.read<OtherProfileStep2Provider>().businessWorkingHours?.isOpenDay == 1
                                        ? AppColor.green
                                        : AppColor.error,
                                    fontSize: 12,
                                  ),
                                ),
                              ]
                              /// AlwaysOpen
                              else if (context.watch<OtherProfileStep2Provider>().businessWorkingHours?.isAlwaysOpen == 1) ...[
                                Text(
                                  "open 24 hours",
                                  style: context.textTheme.displayMedium?.copyWith(
                                    color: AppColor.green,
                                    fontSize: 12,
                                  ),
                                ),
                              ]
                              /// Closed
                              else if (context.watch<OtherProfileStep2Provider>().businessWorkingHours?.isAlwaysOpen == 0) ...[
                                Text(
                                  "closed",
                                  style: context.textTheme.displayMedium?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ],*/
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        /*if (((context.watch<OtherProfileStep2Provider>().otherDataResponse!.permissionData?.location.withPublic ?? true) ||
                                          ((context.watch<OtherProfileStep2Provider>().otherDataResponse!.permissionData?.location.withLinkedContact ?? false) &&
                                              context.watch<OtherProfileStep2Provider>().otherDataResponse!.friendStatus == 3) ||
                                          (context.watch<OtherProfileStep2Provider>().otherDataResponse!.permissionData?.location.whileUsingApp ?? false)) &&
                                          !(context.watch<OtherProfileStep2Provider>().otherDataResponse!.permissionData?.location.notShared ?? false)) ...[],*/

                                        if (isValidLocationPermission(
                                          isPublic: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .withPublic ??
                                              true,
                                          friendStatus: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.friendStatus ??
                                              0,
                                          contact: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.contact ??
                                              0,
                                          isLinkedContact: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .withLinkedContact ??
                                              false,
                                          isWhileUsingApp: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .whileUsingApp ??
                                              false,
                                          isNotShared: context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .notShared ??
                                              false,
                                        )) ...[
                                          if (!(Singletons
                                                      .I
                                                      .pref
                                                      .userData
                                                      ?.permissions
                                                      ?.location
                                                      .notShared ??
                                                  false) ||
                                              context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataArguments
                                                  .isBusiness) ...[
                                            const Gap(6),
                                            Row(
                                              children: [
                                                const AppImage.asset(
                                                    AppImages.location2,
                                                    width: 9,
                                                    height: 10.86),
                                                const Gap(4),
                                                Expanded(
                                                  child: Text(
                                                    context
                                                            .watch<
                                                                OtherProfileStep2Provider>()
                                                            .otherDataResponse
                                                            ?.address ??
                                                        S
                                                            .of(context)
                                                            .notProvided,
                                                    style: context
                                                        .textTheme.labelMedium
                                                        ?.copyWith(
                                                            color: context
                                                                .colorScheme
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
                                                const AppImage.asset(
                                                    AppImages.location2,
                                                    width: 9,
                                                    height: 10.86),
                                                const Gap(4),
                                                Expanded(
                                                  child: Text(
                                                    S
                                                        .of(context)
                                                        .noLocationAvailable,
                                                    style: context
                                                        .textTheme.labelMedium
                                                        ?.copyWith(
                                                            color: context
                                                                .colorScheme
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
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .groupData ==
                                                null &&
                                            !context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataArguments
                                                .isBusiness) ...[
                                          Row(
                                            children: [
                                              Text(
                                                S.of(context).textTrustLevel,
                                                style: context
                                                    .textTheme.headlineLarge
                                                    ?.copyWith(
                                                        color: AppColor
                                                            .lightblack),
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
                                                        .watch<
                                                            OtherProfileStep2Provider>()
                                                        .otherDataResponse
                                                        ?.trust ??
                                                    0,
                                                unratedColor: AppColor.grey,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ]),
                                ),
                                if (context
                                        .read<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.userId !=
                                    Singletons.I.pref.userData?.id) ...[
                                  Row(children: [
                                    if (context
                                            .read<OtherProfileStep2Provider>()
                                            .otherDataResponse
                                            ?.ownerId !=
                                        Singletons.I.pref.userData?.id) ...[
                                      if ((context
                                                      .watch<
                                                          OtherProfileStep2Provider>()
                                                      .otherDataResponse
                                                      ?.friendStatus ==
                                                  3 ||
                                              (context
                                                      .read<
                                                          OtherProfileStep2Provider>()
                                                      .otherDataResponse
                                                      ?.permissionData
                                                      ?.acceptMessage
                                                      .public ??
                                                  true)) &&
                                          !context
                                              .watch<
                                                  OtherProfileStep2Provider>()
                                              .otherDataArguments
                                              .isBusiness) ...[
                                        const Gap(8),
                                        InkWell(
                                          onTap: context
                                              .read<OtherProfileStep2Provider>()
                                              .onChatButtonTap,
                                          child: getChatButtonForList(
                                            isContactPermission: context
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.permissionData
                                                    ?.acceptMessage
                                                    .contact ??
                                                true,
                                            isPublic: context
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.permissionData
                                                    ?.acceptMessage
                                                    .public ??
                                                true,
                                            contact: context
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.contact ??
                                                0,
                                            friendStatus: context
                                                    .watch<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.friendStatus ??
                                                0,
                                            height: 40,
                                            width: 40,
                                            margin:
                                                const EdgeInsetsDirectional.all(
                                                    0),
                                          ),
                                        ),
                                      ] else if (context
                                          .watch<OtherProfileStep2Provider>()
                                          .otherDataArguments
                                          .isBusiness) ...[
                                        InkWell(
                                          onTap: context
                                              .read<OtherProfileStep2Provider>()
                                              .onChatButtonTap,
                                          child: getChatButtonForList(
                                            isContactPermission: true,
                                            isPublic: true,
                                            contact: 1,
                                            friendStatus: 3,
                                            height: 40,
                                            width: 40,
                                            margin: const EdgeInsetsDirectional
                                                .only(start: 8),
                                          ),
                                        ),
                                      ],
                                    ],
                                    if (!context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataArguments
                                        .isBusiness) ...[
                                      const Gap(8),
                                      InkWell(
                                        onTap: () {
                                          context
                                              .read<OtherProfileStep2Provider>()
                                              .openNavigateRoute();
                                        },
                                        child: getNavigateButtonForList(
                                          contact: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.contact ??
                                              0,
                                          friendStatus: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.friendStatus ??
                                              0,
                                          isBeemzOnly: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .whileUsingApp ??
                                              false,
                                          isPublic: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .withPublic ??
                                              true,
                                          isNotSharing: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .notShared ??
                                              false,
                                          isNavigation: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.visibility
                                                  .navigationLocation ??
                                              false,
                                          isLinkedContact: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.location
                                                  .withLinkedContact ??
                                              false,
                                          fit: BoxFit.cover,
                                          height: 40,
                                          width: 40,
                                          margin:
                                              const EdgeInsetsDirectional.all(
                                                  0),
                                        ),
                                      ),
                                    ] else if (context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataArguments
                                        .isBusiness) ...[
                                      InkWell(
                                        onTap: () {
                                          context
                                              .read<OtherProfileStep2Provider>()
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
                                          height: 40,
                                          width: 40,
                                          margin:
                                              const EdgeInsetsDirectional.only(
                                                  start: 8),
                                        ),
                                      ),
                                    ],
                                    const Gap(8),
                                    InkWell(
                                      onTap: () {
                                        commonSnackBar(S
                                            .of(context)
                                            .thisFeaturesIsNotAvailable);
                                      },
                                      child: getRideButtonForList(
                                        buildContext: context,
                                        contact: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.contact ??
                                            0,
                                        friendStatus: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.friendStatus ??
                                            0,
                                        isBeemzOnly: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .whileUsingApp ??
                                            false,
                                        isPublic: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .withPublic ??
                                            true,
                                        isNotSharing: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .notShared ??
                                            false,
                                        isLinkedContact: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.permissionData
                                                ?.location
                                                .withLinkedContact ??
                                            false,
                                        fit: BoxFit.cover,
                                        height: 40,
                                        width: 40,
                                        margin:
                                            const EdgeInsetsDirectional.all(0),
                                      ),
                                    ),
                                  ]),
                                ],
                              ],
                            ),
                            const Gap(18),
                            if (context
                                    .watch<OtherProfileStep2Provider>()
                                    .groupData ==
                                null) ...[
                              if (context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataArguments
                                      .userId !=
                                  Singletons.I.pref.userData?.id) ...[
                                if (context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataArguments
                                        .isBusiness &&
                                    context
                                            .watch<OtherProfileStep2Provider>()
                                            .otherDataResponse
                                            ?.ownerId ==
                                        Singletons.I.pref.userData?.id) ...[
                                  InkWell(
                                    onTap: context
                                        .read<OtherProfileStep2Provider>()
                                        .openBusinessProfileView,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 24),
                                      decoration: BoxDecoration(
                                        color: context.colorScheme.onSurface
                                            .withOpacity(0.1),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: Center(
                                        child: Center(
                                          child: Text(
                                            "edit business profile",
                                            style: context
                                                .textTheme.displayMedium
                                                ?.copyWith(
                                                    color: context
                                                        .colorScheme.primary
                                                        .withOpacity(0.8),
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      if (!context
                                          .watch<OtherProfileStep2Provider>()
                                          .otherDataArguments
                                          .isBusiness) ...[
                                        Expanded(
                                          child: InkWell(
                                            onTap: context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .userLink,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 12,
                                                      horizontal: 24),
                                              decoration: BoxDecoration(
                                                color: context
                                                            .watch<
                                                                OtherProfileStep2Provider>()
                                                            .otherDataResponse
                                                            ?.friendStatus ==
                                                        3
                                                    ? context
                                                        .colorScheme.secondary
                                                    : context
                                                        .colorScheme.onSurface,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(8)),
                                              ),
                                              child: Center(
                                                child: Center(
                                                  child: Text(
                                                    getStatusName(context
                                                            .watch<
                                                                OtherProfileStep2Provider>()
                                                            .otherDataResponse
                                                            ?.friendStatus ??
                                                        0),
                                                    style: context
                                                        .textTheme.displayMedium
                                                        ?.copyWith(
                                                            color: context
                                                                        .watch<
                                                                            OtherProfileStep2Provider>()
                                                                        .otherDataResponse
                                                                        ?.friendStatus ==
                                                                    3
                                                                ? context
                                                                    .colorScheme
                                                                    .primary
                                                                : Colors.white,
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Gap(16),
                                      ],
                                      value.otherDataResponse == null
                                          ? const SizedBox()
                                          : Expanded(
                                              child: InkWell(
                                                onTap: () {
                                                  print(
                                                      "i am in the follwoeing buton-----------------------------------------");
                                                  if (!_buttonEnabled) {
                                                    setState(() {
                                                      _buttonEnabled = true;
                                                    });
                                                    context
                                                        .read<
                                                            OtherProfileStep2Provider>()
                                                        .followUnfollow();
                                                    Future.delayed(
                                                        const Duration(
                                                            milliseconds: 3000),
                                                        () {
                                                      setState(() {
                                                        _buttonEnabled = false;
                                                      });
                                                    });
                                                  }
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 12,
                                                      horizontal: 24),
                                                  decoration: BoxDecoration(
                                                    color: value
                                                                    .otherDataResponse!
                                                                    .isFollowBusinesss
                                                                    .length ==
                                                                1 ||
                                                            value.otherDataResponse
                                                                    ?.isFollow ==
                                                                1
                                                        ? context.colorScheme
                                                            .onSurface
                                                            .withOpacity(0.1)
                                                        : context.colorScheme
                                                            .primaryContainer,
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(8)),
                                                  ),
                                                  child: Center(
                                                    child: Center(
                                                      child: Text(
                                                        getStatusForName(value
                                                                .otherDataArguments
                                                                .isBusiness
                                                            ? (value
                                                                        .otherDataResponse!
                                                                        .isFollowBusinesss
                                                                        .length ==
                                                                    1
                                                                ? 1
                                                                : 0)
                                                            : (value.otherDataResponse
                                                                    ?.isFollow ??
                                                                0)),
                                                        style: context.textTheme
                                                            .displayMedium
                                                            ?.copyWith(
                                                                color: value.otherDataResponse!.isFollowBusinesss.length ==
                                                                            1 ||
                                                                        value.otherDataResponse
                                                                                ?.isFollow ==
                                                                            1
                                                                    ? context
                                                                        .colorScheme
                                                                        .primary
                                                                        .withOpacity(
                                                                            0.8)
                                                                    : Colors
                                                                        .white,
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                    ],
                                  ),
                                ],
                              ] else ...[
                                InkWell(
                                  onTap: context
                                      .read<OtherProfileStep2Provider>()
                                      .openProfileView,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 24),
                                    decoration: BoxDecoration(
                                      color: context.colorScheme.onSurface
                                          .withOpacity(0.1),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(8)),
                                    ),
                                    child: Center(
                                      child: Center(
                                        child: Text(
                                          "edit profile",
                                          style: context.textTheme.displayMedium
                                              ?.copyWith(
                                                  color: context
                                                      .colorScheme.primary
                                                      .withOpacity(0.8),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              const Gap(8),
                            ] else ...[
                              InkWell(
                                onTap: context
                                    .read<OtherProfileStep2Provider>()
                                    .joinGroup,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 24),
                                  decoration: BoxDecoration(
                                    color: context.colorScheme.primaryContainer,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(8)),
                                  ),
                                  child: Center(
                                    child: Center(
                                      child: Text(
                                        context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .isMyGroup
                                            ? S.of(context).openChat
                                            : S.of(context).joinGroup,
                                        // context.read<OtherProfileStep2Provider>().getButtonName(),9
                                        style: context.textTheme.displayMedium
                                            ?.copyWith(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    
                      Column(
                        children: [
                          ///Post Photos
                          if (!(context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataResponse
                                      ?.photos ??
                                  [])
                              .isNullOrEmpty) ...[
                            const Gap(8),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    S.of(context).photos,
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                  ),
                                  //if ((context.watch<OtherProfileStep2Provider>().otherDataResponse?.photos.length ?? 0) > 1) ...[
                                  InkWell(
                                    onTap: () {
                                      context
                                          .read<OtherProfileStep2Provider>()
                                          .viewPhotos();
                                    },
                                    child: Text(
                                      S.of(context).seeAll,
                                      style: context.textTheme.headlineLarge
                                          ?.copyWith(
                                              color:
                                                  context.colorScheme.onSurface,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  //],
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: commonPhotosVideoView(
                                  context: context,
                                  photosVideosList: context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.photos ??
                                      []),
                            ),
                            /*Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1,
                                ),
                                itemCount: context.watch<OtherProfileStep2Provider>().otherDataResponse?.photos.length,
                                padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                                itemBuilder: (context, index) {
                                  var data = context.watch<OtherProfileStep2Provider>().otherDataResponse?.photos[index];
                                  return GestureDetector(
                                    onTap: () {
                                      if ((context.read<OtherProfileStep2Provider>().otherDataResponse?.permissionData?.visibility.picture ?? false) ||
                                          (context.read<OtherProfileStep2Provider>().otherDataArguments.groupData != null)) {
                                        context.read<OtherProfileStep2Provider>().openProfileImage(data?.image ?? "");
                                      }
                                    },
                                    child: Container(
                                      height: 100,
                                      width: 100,
                                      clipBehavior: Clip.hardEdge,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: context.colorScheme.surfaceVariant),
                                      ),
                                      child: AppImage.network(
                                        Singletons.I.environment.config.imageUrl + (data?.image ?? ""),
                                        fit: BoxFit.cover,
                                        radius: 10,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),*/
                          ],
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (context
                                        .read<OtherProfileStep2Provider>()
                                        .groupData ==
                                    null) ...[
                                  Text(
                                    S.of(context).bio,
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                  ),
                                ] else ...[
                                  Text(
                                    S.of(context).groupDescription,
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                  ),
                                ],
                                Row(
                                  children: [
                                    /*Expanded(
                                      child: Text(
                                        ((context.watch<OtherProfileStep2Provider>().otherDataResponse?.bio ?? "").isNotEmpty)
                                            ? (context.watch<OtherProfileStep2Provider>().otherDataResponse?.bio ?? "")
                                            : S.of(context).noInformationAvailable,
                                        textAlign: TextAlign.start,
                                        style: context.textTheme.labelMedium
                                            ?.copyWith(color: context.colorScheme.onSurfaceVariant, letterSpacing: 0.5, height: 1.75),
                                      ),
                                    ),*/
                                    Expanded(
                                      child: Linkify(
                                        onOpen: openLink,
                                        text: ((context
                                                        .watch<
                                                            OtherProfileStep2Provider>()
                                                        .otherDataResponse
                                                        ?.bio ??
                                                    "")
                                                .isNotEmpty)
                                            ? (context
                                                    .watch<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.bio ??
                                                "")
                                            : S
                                                .of(context)
                                                .noInformationAvailable,
                                        style: context.textTheme.labelMedium
                                            ?.copyWith(
                                                color: context.colorScheme
                                                    .onSurfaceVariant,
                                                letterSpacing: 0.5,
                                                height: 1.75),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          Column(children: [
                            // if (!(context.watch<OtherProfileStep2Provider>().socialsFeedBackDataList).isNullOrEmpty) ...[
                            if (!(context
                                    .watch<OtherProfileStep2Provider>()
                                    .allFeedList)
                                .isNullOrEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 4, bottom: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Text(
                                            S.of(context).posts,
                                            style: context
                                                .textTheme.headlineLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onSurfaceVariant,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                          Text(
                                            // " (${context.watch<OtherProfileStep2Provider>().socialsFeedBackDataList.length})",
                                            " (${context.watch<OtherProfileStep2Provider>().allFeedList.length})",
                                            style: context
                                                .textTheme.headlineLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onSurfaceVariant,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // if ((context.watch<OtherProfileStep2Provider>().socialsFeedBackDataList.length) > 6) ...[
                                    InkWell(
                                      onTap: () {
                                        // context.read<OtherProfileStep2Provider>().viewPost(context.read<OtherProfileStep2Provider>().socialsFeedBackDataList);
                                        context
                                            .read<OtherProfileStep2Provider>()
                                            .viewPost(context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .allFeedList);
                                      },
                                      child: Text(
                                        S.of(context).seeAll,
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(
                                                color: context
                                                    .colorScheme.onSurface,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    // ]
                                  ],
                                ),
                              ),
                              if (context
                                  .watch<OtherProfileStep2Provider>()
                                  .socialsFeedBackDataList
                                  .isNotEmpty) ...[
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: GridView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                      childAspectRatio: 1,
                                    ),
                                    shrinkWrap: true,
                                    /*itemCount: context.watch<OtherProfileStep2Provider>().getOnlyImageVideoPostList().length > 6
                                      ? 6
                                      : context.watch<OtherProfileStep2Provider>().getOnlyImageVideoPostList().length,*/
                                    itemCount: context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .socialsFeedBackDataList
                                                .length >
                                            6
                                        ? 6
                                        : context
                                            .watch<OtherProfileStep2Provider>()
                                            .socialsFeedBackDataList
                                            .length,
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 4, 0, 8),
                                    itemBuilder: (context, index) {
                                      var data = context
                                          .watch<OtherProfileStep2Provider>()
                                          .socialsFeedBackDataList[index];
                                      return GestureDetector(
                                        onTap: () {
                                          context
                                              .read<OtherProfileStep2Provider>()
                                              .viewPost([data]);
                                        },
                                        child: Container(
                                          height: 100,
                                          width: 100,
                                          clipBehavior: Clip.hardEdge,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: context.colorScheme
                                                    .surfaceVariant),
                                          ),
                                          child: Builder(
                                            builder: (context) {
                                              if (context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .getImageVideo(data)
                                                  .isNotEmpty) {
                                                if (context
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .isVideo(data)) {
                                                  return Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      AppImage.network(
                                                        context
                                                            .read<
                                                                OtherProfileStep2Provider>()
                                                            .getImageVideo(
                                                                data),
                                                        fit: BoxFit.cover,
                                                        radius: 8,
                                                        placeHolder: AppImages
                                                            .galleryPlaceholder,
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height: 30,
                                                          width: 30,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            color: context
                                                                .colorScheme
                                                                .primary,
                                                          ),
                                                          child: const AppImage
                                                              .asset(
                                                            AppImages.playIcon,
                                                            height: 15,
                                                            width: 15,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                } else {
                                                  return AppImage.network(
                                                    context
                                                        .read<
                                                            OtherProfileStep2Provider>()
                                                        .getImageVideo(data),
                                                    // Singletons.I.environment.config.postImageVideo + data.image!.first,
                                                    fit: BoxFit.cover,
                                                    radius: 8,
                                                    placeHolder: AppImages
                                                        .galleryPlaceholder,
                                                  );
                                                }
                                              } else {
                                                return const SizedBox.shrink();
                                              }
                                              /*if (data.image.isNullOrNotEmpty && !(data.image?.first ?? "").isNullOrEmpty) {
                                              return AppImage.network(
                                                context.read<OtherProfileStep2Provider>().getImageVideo(data),
                                                // Singletons.I.environment.config.postImageVideo + data.image!.first,
                                                fit: BoxFit.cover,
                                                radius: 8,
                                                placeHolder: AppImages.galleryPlaceholder,
                                              );
                                            } else if (data.video.isNullOrNotEmpty && !(data.video?.first.thumbnail ?? "").isNullOrEmpty) {
                                              return Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  AppImage.network(
                                                    Singletons.I.environment.config.postVideoThumbnail + data.video!.first.thumbnail,
                                                    fit: BoxFit.cover,
                                                    radius: 8,
                                                    placeHolder: AppImages.galleryPlaceholder,
                                                  ),
                                                  Center(
                                                    child: Container(
                                                      height: 30,
                                                      width: 30,
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: context.colorScheme.primary,
                                                      ),
                                                      child: const AppImage.asset(
                                                        AppImages.playIcon,
                                                        height: 15,
                                                        width: 15,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            } else {
                                              return const AppImage.asset(
                                                AppImages.galleryPlaceholder,
                                                fit: BoxFit.cover,
                                                radius: 8,
                                              );
                                            }*/
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ]),
                          Column(children: [
                            if (context
                                        .watch<OtherProfileStep2Provider>()
                                        .eventList ==
                                    [] ||
                                (context
                                        .watch<OtherProfileStep2Provider>()
                                        .eventList)
                                    .isNullOrEmpty)
                              ...[]
                            else ...[
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 4, bottom: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Text(
                                            S.of(context).events,
                                            style: context
                                                .textTheme.headlineLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onSurfaceVariant,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                          Text(
                                            " (${context.watch<OtherProfileStep2Provider>().eventList.length})",
                                            style: context
                                                .textTheme.headlineLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onSurfaceVariant,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //if ((context.watch<OtherProfileStep2Provider>().eventList.length ?? 0) > 2) ...[
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<OtherProfileStep2Provider>()
                                            .openAllEvent();
                                      },
                                      child: Text(
                                        S.of(context).seeAll,
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(
                                                color: context
                                                    .colorScheme.onSurface,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    //]
                                  ],
                                ),
                              ),
                              ListView.separated(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 4),
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var data = context
                                        .read<OtherProfileStep2Provider>()
                                        .eventList[index];
                                    return InkWell(
                                      onTap: () {
                                        Navigator.of(context).pushNamed(
                                            EventDetailView.routeName,
                                            arguments: EventArgument(
                                                id: data.eId ?? ""));
                                      },
                                      child: EventDetailOtherProfileData(
                                        eventDetail: data,
                                        type: EventType.profile.index,
                                        onCancel: () {
                                          // context.read<OtherProfileStep2Provider>().onCancel(context.read<OtherProfileStep2Provider>().eventUpcomingList[index], index);
                                        },
                                        isForm: "",
                                      ),
                                    );
                                    /*Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColor.lightGray,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        color: context.colorScheme.onPrimary,
                                        boxShadow: [
                                          BoxShadow(
                                            color: context.colorScheme.surfaceVariant.withOpacity(0.2),
                                            blurRadius: 5,
                                          )
                                        ],
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          data.image.isNullOrNotEmpty
                                              ? AppImage.network(
                                                  Singletons.I.environment.config.postImageVideo + (data.image!.first),
                                                  height: 100,
                                                  width: 100,
                                                  fit: BoxFit.fill,
                                                  radius: 8,
                                                )
                                              : data.video.isNullOrNotEmpty
                                                  ? AppImage.network(
                                                      Singletons.I.environment.config.postImageVideo + (data.video!.first.thumbnail),
                                                      height: 100,
                                                      width: 100,
                                                      fit: BoxFit.fill,
                                                      radius: 8,
                                                    )
                                                  : const SizedBox.shrink(),
                                          const Gap(12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                const Gap(5),
                                                Text(
                                                  "${DateFormat('EEE').format(DateFormat("dd MMM yyyy").parse(context.read<OtherProfileStep2Provider>().date[index]))} ,${context.read<OtherProfileStep2Provider>().date[index]} at ${data.time}",
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    color: context.colorScheme.onSurface,
                                                    letterSpacing: 0,
                                                  ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                  data.title.toString(),
                                                  style: context.textTheme.headlineLarge?.copyWith(
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                  data.userName.toString(),
                                                  style: context.textTheme.labelLarge?.copyWith(fontSize: 14, color: context.colorScheme.surfaceVariant),
                                                ),
                                                const Gap(5),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const AppImage.squareAsset(
                                                      size: 12,
                                                      AppImages.location2,
                                                      color: AppColor.primaryDark,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    const Gap(10),
                                                    Flexible(
                                                      child: Text(
                                                        data.addresses.first.physicalAddress ?? "",
                                                        overflow: TextOverflow.ellipsis,
                                                        style: context.textTheme.labelMedium?.copyWith(
                                                          letterSpacing: 0,
                                                          color: AppColor.primaryDark,
                                                        ),
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )*/
                                    ;
                                  },
                                  separatorBuilder: (context, index) =>
                                      const Gap(12),
                                  itemCount: context
                                              .read<OtherProfileStep2Provider>()
                                              .eventList
                                              .length >
                                          2
                                      ? 2
                                      : context
                                          .read<OtherProfileStep2Provider>()
                                          .eventList
                                          .length),
                            ],
                          ]),
                          if (context
                                  .read<OtherProfileStep2Provider>()
                                  .groupData ==
                              null) ...[
                            ///Business Employees
                            if (context
                                .watch<OtherProfileStep2Provider>()
                                .otherDataArguments
                                .isBusiness) ...[
                              if (context
                                  .watch<OtherProfileStep2Provider>()
                                  .assignEmployee
                                  .isNotEmpty) ...[
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          S.of(context).titleEmployees,
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(
                                                  color: AppColor.textPrimary,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16),
                                        ),
                                      ),
                                      const Gap(4),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 95,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 0, vertical: 4),
                                  child: ListView.separated(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        var businessUser = context
                                            .read<OtherProfileStep2Provider>()
                                            .assignEmployee[index];
                                        //Log.debug(
                                        //  "UserID: ${Singletons.I.pref.userData?.id}, Business UserID: ${businessUser.id}");
                                        return Row(
                                          children: [
                                            if (index == 0) ...[const Gap(16)],
                                            SizedBox(
                                              height: 90,
                                              width: 75,
                                              child: InkWell(
                                                onTap: () => context
                                                    .read<
                                                        OtherProfileStep2Provider>()
                                                    .openOtherUserProfile(
                                                        businessUser.userId!),
                                                child: Column(
                                                  children: [
                                                    AppImage.circleNetwork(
                                                      businessUser
                                                                  .permissions
                                                                  ?.visibility
                                                                  .picture ??
                                                              true
                                                          ? "${Singletons.I.environment.config.imageUrl}${businessUser.image ?? ""}"
                                                          : "",
                                                      size: 44,
                                                      fit: BoxFit.cover,
                                                      placeHolder: AppImages
                                                          .userProfilePlaceHolder,
                                                    ),
                                                    const Gap(4),
                                                    Text(
                                                      businessUser.fullName ??
                                                          businessUser
                                                              .userName ??
                                                          "",
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign:
                                                          TextAlign.center,
                                                      maxLines: 1,
                                                      style: context
                                                          .textTheme.titleLarge
                                                          ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                    if (businessUser.creator ==
                                                        1) ...[
                                                      Text(
                                                        businessUser
                                                                .designation ??
                                                            "",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.center,
                                                        maxLines: 1,
                                                        style: context.textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 10,
                                                                color: context
                                                                    .colorScheme
                                                                    .primary),
                                                      ),
                                                      const Gap(2),
                                                      Text(
                                                        "(primary)",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.center,
                                                        maxLines: 1,
                                                        style: context.textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 10,
                                                                color: context
                                                                    .colorScheme
                                                                    .primary),
                                                      ),
                                                    ] else ...[
                                                      Text(
                                                        businessUser
                                                                .designation ??
                                                            "",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.center,
                                                        maxLines: 1,
                                                        style: context.textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 10,
                                                                color: context
                                                                    .colorScheme
                                                                    .primary),
                                                      ),
                                                    ],
                                                  ],
                                                ),
                                              ),
                                            ),
                                            if (index ==
                                                context
                                                        .read<
                                                            OtherProfileStep2Provider>()
                                                        .assignEmployee
                                                        .length -
                                                    1) ...[const Gap(16)],
                                          ],
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          const Gap(4),
                                      itemCount: context
                                          .read<OtherProfileStep2Provider>()
                                          .assignEmployee
                                          .length),
                                )
                              ],
                            ] else ...[
                              ///Nearest People
                              if (!(Singletons.I.pref.userData?.permissions
                                      ?.location.notShared ??
                                  false)) ...[
                                if (context
                                    .watch<OtherProfileStep2Provider>()
                                    .nearestPeopleList
                                    .isNotEmpty) ...[
                                  // const Gap(16),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          S.of(context).nearbypeoples,
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(
                                                  color: AppColor.textPrimary,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16),
                                        ),
                                        /*Text(
                                          S.of(context).seeAll,
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 14),
                                        ),*/
                                      ],
                                    ),
                                  ),
                                  // const Gap(16),
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 85,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 4),
                                    child: ListView.separated(
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          var nearestData = context
                                              .read<OtherProfileStep2Provider>()
                                              .nearestPeopleList[index];
                                          return InkWell(
                                            onTap: () => context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .openOtherUserProfile(
                                                    nearestData.userId),
                                            child: Row(
                                              children: [
                                                // if (index == 0) ...[const Gap(16)],
                                                SizedBox(
                                                  height: 75,
                                                  width: 55,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      AppImage.circleNetwork(
                                                        "${Singletons.I.environment.config.imageUrl}${nearestData.profilePic ?? ""}",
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
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.center,
                                                        maxLines: 2,
                                                        style: context.textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                          color: AppColor
                                                              .lightblack,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 10,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // if (index == context.read<OtherProfileStep2Provider>().nearestPeopleList.length - 1) ...[const Gap(16)],
                                              ],
                                            ),
                                          );
                                        },
                                        separatorBuilder: (context, index) =>
                                            const Gap(16),
                                        itemCount: context
                                            .read<OtherProfileStep2Provider>()
                                            .nearestPeopleList
                                            .length),
                                  )
                                ],
                              ],
                            ],
                          ] else ...[
                            ///Group Members List
                            if (context
                                .watch<OtherProfileStep2Provider>()
                                .membersList
                                .isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        S.of(context).groupMembers,
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(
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
                                          .read<OtherProfileStep2Provider>()
                                          .membersList[index];
                                      return InkWell(
                                        onTap: () {
                                          context
                                              .read<OtherProfileStep2Provider>()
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
                                                    placeHolder: AppImages
                                                        .userProfilePlaceHolder,
                                                  ),
                                                  const Gap(4),
                                                  Text(
                                                    groupMembers.name ?? "",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.center,
                                                    maxLines: 1,
                                                    style: context
                                                        .textTheme.titleLarge
                                                        ?.copyWith(
                                                      color:
                                                          AppColor.lightblack,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 10,
                                                    ),
                                                  ),
                                                  if (groupMembers.isAdmin) ...[
                                                    Text(
                                                      "(admin)",
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign:
                                                          TextAlign.center,
                                                      maxLines: 1,
                                                      style: context
                                                          .textTheme.titleLarge
                                                          ?.copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize: 10,
                                                              color: context
                                                                  .colorScheme
                                                                  .primary),
                                                    ),
                                                  ],
                                                  if (groupMembers.sId ==
                                                      Singletons.I.pref.userData
                                                          ?.id) ...[
                                                    Text(
                                                      "(you)",
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign:
                                                          TextAlign.center,
                                                      maxLines: 1,
                                                      style: context
                                                          .textTheme.titleLarge
                                                          ?.copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize: 10,
                                                              color: context
                                                                  .colorScheme
                                                                  .primary),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                            if (index ==
                                                context
                                                        .read<
                                                            OtherProfileStep2Provider>()
                                                        .nearestPeopleList
                                                        .length -
                                                    1) ...[const Gap(16)],
                                          ],
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        const Gap(4),
                                    itemCount: context
                                        .read<OtherProfileStep2Provider>()
                                        .membersList
                                        .length),
                              )
                            ],
                          ],

                          ///Business Locations
                          if (context
                                  .watch<OtherProfileStep2Provider>()
                                  .otherDataArguments
                                  .isBusiness &&
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .addressList
                                  .isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "business locations",
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(
                                                  color: AppColor.textPrimary,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16),
                                        ),
                                      ),
                                      if (context
                                          .watch<OtherProfileStep2Provider>()
                                          .otherDataArguments
                                          .isBusiness) ...[
                                        InkWell(
                                          onTap: () {
                                            context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .onTapMap();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.all(0),
                                            child: AppImage.asset(
                                              AppImages.map,
                                              color: context
                                                  .colorScheme.onBackground,
                                              height: 34,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const Gap(12),
                                  ListView.separated(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      var addressData = context
                                          .read<OtherProfileStep2Provider>()
                                          .addressList[index];
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 0),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: context
                                                  .colorScheme.surfaceVariant
                                                  .withOpacity(0.5),
                                              blurRadius: 3,
                                            ),
                                          ],
                                        ),
                                        child: ListTile(
                                          onTap: () {
                                            context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .onTapSelectLocation(index);
                                          },
                                          horizontalTitleGap: 8,
                                          leading: AppImage.circleNetwork(
                                            Singletons.I.environment.config
                                                    .imageUrl +
                                                (addressData.image ?? " "),
                                            size: 45,
                                            fit: BoxFit.cover,
                                            placeHolder: AppImages
                                                .userProfilePlaceHolder,
                                          ),
                                          title: Text(
                                            addressData.businessName ?? "",
                                            style: context
                                                .textTheme.headlineLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onSurfaceVariant,
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: 0.1,
                                                    fontSize: 16),
                                          ),
                                          subtitle: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                addressData
                                                        .businessLocationName ??
                                                    "",
                                                style: context
                                                    .textTheme.labelMedium
                                                    ?.copyWith(
                                                        letterSpacing: 0.1),
                                              ),
                                              /*if((addressData.workingBusinessDays).isNotEmpty)...[
                                                if (context
                                                    .watch<OtherProfileStep2Provider>()
                                                    .getWorkingStatus(getBusinessWorkingStatus(addressData.workingBusinessDays)!)
                                                    .isNotEmpty) ...[
                                                  const Gap(4),
                                                  Text(
                                                    context.watch<OtherProfileStep2Provider>().getWorkingStatus(getBusinessWorkingStatus(addressData.workingBusinessDays)!),
                                                    style: context.textTheme.displayMedium?.copyWith(
                                                      color: context.colorScheme.primary,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ],*/
                                              const Gap(4),
                                              Row(
                                                children: [
                                                  const AppImage.asset(
                                                      AppImages.location2,
                                                      width: 9,
                                                      height: 10.86),
                                                  const Gap(4),
                                                  Expanded(
                                                    child: Text(
                                                      addressData
                                                              .physicalAddress ??
                                                          "",
                                                      style: context
                                                          .textTheme.labelMedium
                                                          ?.copyWith(
                                                              color: context
                                                                  .colorScheme
                                                                  .surfaceVariant,
                                                              letterSpacing:
                                                                  0.1),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        const Gap(12),
                                    itemCount: context
                                        .read<OtherProfileStep2Provider>()
                                        .addressList
                                        .length,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                  const Positioned(left: 10, top: 5, child: BackIcon()),
                  Positioned(
                    right: 10,
                    top: 5,
                    child: Row(
                      children: [
                        if (context
                            .watch<OtherProfileStep2Provider>()
                            .otherDataArguments
                            .isBusiness) ...[
                          InkWell(
                            onTap: () {
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .onTapMap();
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
                            context
                                .read<OtherProfileStep2Provider>()
                                .openReportIssue();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 12, bottom: 12, right: 12),
                            child: AppImage.asset(
                              AppImages.repostIssue,
                              color: context.colorScheme.surface,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Positioned(
                    right: 6,
                    left: 6,
                    top: 135,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            if (isProfileImageShow(
                                  profileImgPermission: context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.permissionData
                                          ?.profilePicturePermission ??
                                      0,
                                  friendStatus: context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataResponse
                                          ?.friendStatus ??
                                      0,
                                  followStatus: context
                                          .read<OtherProfileStep2Provider>()
                                          .otherDataArguments
                                          .isBusiness
                                      ? context
                                              .read<OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.isFollowBusiness ??
                                          0
                                      : context
                                              .read<OtherProfileStep2Provider>()
                                              .otherDataResponse
                                              ?.isFollow ??
                                          0,
                                ) ||
                                context
                                        .read<OtherProfileStep2Provider>()
                                        .otherDataResponse
                                        ?.userId ==
                                    Singletons.I.pref.userData?.id) {
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .openProfileImage(context
                                      .read<OtherProfileStep2Provider>()
                                      .otherDataResponse!
                                      .profilePic!);
                            }
                            /*if ((context.read<OtherProfileStep2Provider>().otherDataResponse?.permissionData?.visibility.picture ?? false) ||
                                (context.read<OtherProfileStep2Provider>().otherDataArguments.groupData != null)) {
                              context
                                  .read<OtherProfileStep2Provider>()
                                  .openProfileImage(context.read<OtherProfileStep2Provider>().otherDataResponse!.profilePic!);
                            }*/
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.colorScheme.background,
                                width: 6,
                              ),
                            ),
                            child: CircleAvatar(
                              backgroundColor: AppColor.white,
                              radius: 40,
                              child: AppImage.circleNetwork(
                                isProfileImageShow(
                                          profileImgPermission: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.permissionData
                                                  ?.profilePicturePermission ??
                                              0,
                                          friendStatus: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.friendStatus ??
                                              0,
                                          followStatus: context
                                                  .read<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataArguments
                                                  .isBusiness
                                              ? context
                                                      .read<
                                                          OtherProfileStep2Provider>()
                                                      .otherDataResponse
                                                      ?.isFollowBusiness ??
                                                  0
                                              : context
                                                      .read<
                                                          OtherProfileStep2Provider>()
                                                      .otherDataResponse
                                                      ?.isFollow ??
                                                  0,
                                        ) ||
                                        context
                                                .read<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.userId ==
                                            Singletons.I.pref.userData?.id
                                    ? Singletons.I.environment.config.imageUrl +
                                        (context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .otherDataResponse
                                                ?.profilePic ??
                                            "")
                                    : "",
                                size: 80,
                                fit: BoxFit.cover,
                                placeHolder: context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataArguments
                                        .isBusiness
                                    ? AppImages.businessPlaceholder
                                    : AppImages.userProfilePlaceHolder,
                              ),
                              /*AppImage.circleNetwork(
                                (context.watch<OtherProfileStep2Provider>().otherDataResponse?.permissionData?.visibility.picture ?? false) ||
                                        (context.watch<OtherProfileStep2Provider>().otherDataArguments.groupData != null)
                                    ? Singletons.I.environment.config.imageUrl +
                                        (context.watch<OtherProfileStep2Provider>().otherDataResponse!.profilePic ?? "")
                                    : "",
                                size: 80,
                                fit: BoxFit.cover,
                                placeHolder: context.watch<OtherProfileStep2Provider>().otherDataArguments.isBusiness
                                    ? AppImages.businessPlaceholder
                                    : AppImages.userProfilePlaceHolder,
                              ),*/
                            ),
                          ),
                        ),
                        const Gap(10),
                        if (context
                                .read<OtherProfileStep2Provider>()
                                .otherDataArguments
                                .groupData ==
                            null) ...[
                          Expanded(
                            child: Container(
                              margin: context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataArguments
                                      .isBusiness
                                  ? const EdgeInsets.symmetric(horizontal: 42)
                                  : EdgeInsets.zero,
                              child: Row(
                                mainAxisAlignment: context
                                        .watch<OtherProfileStep2Provider>()
                                        .otherDataArguments
                                        .isBusiness
                                    ? MainAxisAlignment.start
                                    : MainAxisAlignment.spaceAround,
                                children: [
                                  commonPost(
                                    count: (context
                                                .watch<
                                                    OtherProfileStep2Provider>()
                                                .otherDataArguments
                                                .isBusiness
                                            ? (context
                                                    .watch<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.followerBusinessCount ??
                                                0)
                                            : context
                                                    .watch<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.followers ??
                                                0)
                                        .toString(),
                                    title: S.of(context).followers,
                                    onPress: context
                                        .read<OtherProfileStep2Provider>()
                                        .onFollowers,
                                  ),
                                  if (!context
                                      .watch<OtherProfileStep2Provider>()
                                      .otherDataArguments
                                      .isBusiness) ...[
                                    const Gap(8),
                                    commonPost(
                                      count: (context
                                                  .watch<
                                                      OtherProfileStep2Provider>()
                                                  .otherDataResponse
                                                  ?.following ??
                                              0)
                                          .toString(),
                                      title: S.of(context).following,
                                      onPress: context
                                          .read<OtherProfileStep2Provider>()
                                          .onFollowing,
                                    ),
                                    const Gap(8),
                                    commonPost(
                                        count: (context
                                                    .watch<
                                                        OtherProfileStep2Provider>()
                                                    .otherDataResponse
                                                    ?.linkedUserCount ??
                                                0)
                                            .toString(),
                                        title: S.of(context).linked,
                                        onPress: context
                                            .read<OtherProfileStep2Provider>()
                                            .onLinkedOpen),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  )
                ],
              ),
            ],
          );
        }),
      ),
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

  Widget commonPost(
      {required String count, required String title, VoidCallback? onPress}) {
    return Expanded(
      child: InkWell(
        onTap: onPress,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            boxShadow: [
              BoxShadow(
                color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                blurRadius: 3,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: Column(
              children: [
                Text(
                  count,
                  style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EventDetailOtherProfileData extends StatelessWidget {
  final EventModel eventDetail;
  final int type;
  final VoidCallback? onCancel;
  final String isForm;

  const EventDetailOtherProfileData(
      {Key? key,
      required this.eventDetail,
      required this.type,
      this.onCancel,
      required this.isForm})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    String eventDateFormat = "yyyy-MM-dd HH:mm:ss";
    // String dayName = DateFormat('EEEE').format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    String date = DateFormat('dd MMM yyyy').format(
        DateFormat(eventDateFormat).parse(eventDetail.startDateTime ?? ""));
    String time = "";
    if ((eventDetail.eventDates.first.startUtc ?? "").isNotEmpty) {
      time = getEventLocalTime(
          eventUtcTime: (eventDetail.eventDates.first.startUtc ?? ""));
    } else {
      time = DateFormat('h:mm a').format(
          DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.lightGray,
        ),
        borderRadius: BorderRadius.circular(10),
        color: (eventDetail.colorCode ?? "").isNotEmpty
            ? fromHex(eventDetail.colorCode ?? "").withOpacity(0.5)
            : context.colorScheme.primary.withOpacity(0.5),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.surfaceVariant.withOpacity(0.2),
            blurRadius: 5,
          )
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 120,
              width: 120,
              child: (eventDetail.video ?? []).isNotEmpty
                  ? Stack(
                      fit: StackFit.loose,
                      alignment: Alignment.center,
                      children: [
                        AppImage.network(
                          Singletons.I.environment.config.videoThumbNail +
                              ((eventDetail.video ?? []).first.thumbnail),
                          radius: 8,
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                          placeHolder: AppImages.eventPlaceholder,
                        ),
                        const CircleAvatar(
                          child: AppImage.asset(AppImages.playIcon),
                        ),
                      ],
                    )
                  : (eventDetail.image ?? []).isNotEmpty
                      ? AppImage.network(
                          Singletons.I.environment.config.imageVideo +
                              (eventDetail.image!.first),
                          radius: 8,
                          fit: BoxFit.cover,
                          placeHolder: AppImages.eventPlaceholder,
                        )
                      : const AppImage.asset(
                          AppImages.eventPlaceholder,
                          fit: BoxFit.cover,
                          radius: 8,
                        ),

              /*(eventDetail.image ?? []).isNotEmpty
                  ? AppImage.network(
                      Singletons.I.environment.config.imageVideo + (eventDetail.image!.first),
                      radius: 8,
                      fit: BoxFit.cover,
                      placeHolder: AppImages.eventPlaceholder,
                    )
                  : (eventDetail.video ?? []).isNotEmpty
                      ? Stack(
                          fit: StackFit.loose,
                          alignment: Alignment.center,
                          children: [
                            AppImage.network(
                              Singletons.I.environment.config.videoThumbNail + ((eventDetail.video ?? []).first.thumbnail),
                              radius: 8,
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                              placeHolder: AppImages.eventPlaceholder,
                            ),
                            const CircleAvatar(
                              child: AppImage.asset(AppImages.playIcon),
                            ),
                          ],
                        )
                      : const AppImage.asset(
                          AppImages.eventPlaceholder,
                          fit: BoxFit.cover,
                          radius: 8,
                        ),*/
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      AppImage.asset(
                        eventDetail.visibility == 0
                            ? AppImages.iconEarth
                            : AppImages.iconLock,
                        color: context.colorScheme.tertiary,
                        height: 12,
                        width: 12,
                      ),
                      const Gap(4),
                      Expanded(
                        child: Text(
                          eventDetail.title.toString(),
                          maxLines: 1,
                          style: context.textTheme.headlineLarge?.copyWith(
                              fontSize: 12, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      if (eventDetail.userId ==
                          Singletons.I.pref.userData?.id) ...[
                        const Gap(4),
                        InkWell(
                          onTap: () {
                            context
                                .read<OtherProfileStep2Provider>()
                                .onEdit(eventDetail);
                          },
                          child: Container(
                            height: 18,
                            width: 18,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                color: context.colorScheme.onPrimary,
                                borderRadius: BorderRadius.circular(100)),
                            child: AppImage.asset(
                              AppImages.statusIcon,
                              color: context.colorScheme.onBackground,
                              height: 8,
                              width: 8,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const Gap(5),
                  Text(
                    // "$date at ${DateFormat('h:mm a').format(DateFormat("HH:mm:ss").parse(eventDetail.time ?? "")).toString()}",
                    // "$date at ${DateFormat('h:mm a').format(DateFormat(eventDateFormat).parse(eventDetail.startDateTime)).toString()}",
                    "$date at $time",
                    maxLines: 1,
                    style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.onSurface,
                      letterSpacing: 0,
                      overflow: TextOverflow.ellipsis,
                      fontSize: 12,
                    ),
                  ),
                  const Gap(5),
                  Text(
                    eventDetail.description.toString(),
                    maxLines: 1,
                    style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 12, overflow: TextOverflow.ellipsis),
                  ),
                  const Gap(5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      /*const AppImage.squareAsset(
                        size: 12,
                        AppImages.location2,
                        color: AppColor.primaryDark,
                        fit: BoxFit.scaleDown,
                      ),
                      const Gap(5),*/
                      Expanded(
                        child: Text(
                          eventDetail.addresses.first.physicalAddress ?? "",
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelMedium?.copyWith(
                            letterSpacing: 0,
                            color: AppColor.primaryDark,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      /*if (eventDetail.isCancle == 1) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: ((eventDetail.colorCode ?? "").isNotEmpty)
                                ? fromHex(eventDetail.colorCode ?? "")
                                : context.colorScheme.primary.withOpacity(0.5),
                          ),
                          child: Text(
                            S.of(context).cancelled,
                            textAlign: TextAlign.right,
                            style: context.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontStyle: FontStyle.italic,
                                // color: context.colorScheme.error,
                                color: AppColor.lightCard,
                                fontSize: 12),
                          ),
                        )
                      ],*/
                    ],
                  ),
                  const Gap(8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const AppImage.squareAsset(
                        size: 12,
                        AppImages.location2,
                        color: AppColor.primaryDark,
                        fit: BoxFit.scaleDown,
                      ),
                      const Gap(5),
                      Expanded(
                        child: Row(
                          children: [
                            if (!(Singletons.I.pref.userData?.permissions
                                    ?.location.notShared ??
                                false)) ...[
                              Text(
                                // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                getKmAwayOnMap(
                                  context,
                                  latitude: (eventDetail.addresses.first
                                          .location?.coordinates.last ??
                                      0),
                                  longitude: (eventDetail.addresses.first
                                          .location?.coordinates.first ??
                                      0),
                                ),
                                textAlign: TextAlign.start,
                                style: context.textTheme.labelMedium?.copyWith(
                                    color: AppColor.primaryDark, fontSize: 12),
                              ),
                            ] else ...[
                              Text(
                                S.of(context).noLocationAvailable,
                                textAlign: TextAlign.start,
                                style: context.textTheme.labelMedium
                                    ?.copyWith(color: AppColor.primaryDark),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (eventDetail.isCancle == 1) ...[
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        color: ((eventDetail.colorCode ?? "").isNotEmpty)
                            ? fromHex(eventDetail.colorCode ?? "")
                            : context.colorScheme.primary.withOpacity(0.5),
                      ),
                      child: Text(
                        S.of(context).cancelled,
                        textAlign: TextAlign.right,
                        style: context.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                            // color: context.colorScheme.error,
                            color: AppColor.lightCard,
                            fontSize: 12),
                      ),
                    )
                  ],
                  if (!isEventExpire(eventDetail.endDateTime,
                          endUtcDateTime:
                              (eventDetail.eventDates.last.endUtc ?? "")) &&
                      (eventDetail.isCancle) == 0) ...[
                    const Gap(8),
                    Row(
                      children: [
                        if (eventDetail.userId ==
                                Singletons.I.pref.userData?.id ||
                            eventDetail.invitedStatus ==
                                EventActionStatus.youInterestedForEvent.value ||
                            eventDetail.invitedStatus ==
                                EventActionStatus.youRsvpMemberForEvent.value ||
                            eventDetail.invitedStatus ==
                                EventActionStatus.eventRejected.value ||
                            eventDetail.invitedStatus ==
                                EventActionStatus.eventAccepted.value) ...[
                          getInterestedView(context, eventDetail),
                          if (eventDetail.visibility == 0) ...[
                            getRsvpView(context, eventDetail),
                          ],
                        ] else if (eventDetail.invitedStatus ==
                            EventActionStatus.acceptOrRejectRequest.value) ...[
                          getAcceptButton(context, eventDetail),
                          const Gap(6),
                          getRejectButton(context, eventDetail),
                        ] else if (eventDetail.invitedStatus == -1) ...[
                          getInterestedView(context, eventDetail),
                          if (eventDetail.visibility == 0) ...[
                            getRsvpView(context, eventDetail),
                          ],
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getInterestedView(BuildContext context, EventModel data) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            onButtonClick(context, data,
                from: EventActionStatus.youInterestedForEvent.value);
          },
          child: commonEventButton(context,
              colorCode: eventDetail.colorCode ?? "",
              icon: AppImages.interested),
        ),
        Text(
          "${eventDetail.interestedUserCount}",
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelMedium?.copyWith(
            letterSpacing: 0,
            color: AppColor.primaryDark,
            fontSize: 12,
          ),
          maxLines: 1,
        ),
      ],
    );
  }

  Widget getRsvpView(BuildContext context, EventModel data) {
    return Row(
      children: [
        const Gap(6),
        InkWell(
          onTap: () {
            onButtonClick(context, data,
                from: EventActionStatus.youRsvpMemberForEvent.value);
          },
          child: commonEventButton(context,
              colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
        ),
        Text(
          "${eventDetail.rsvpUserCount}",
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelMedium?.copyWith(
            letterSpacing: 0,
            color: AppColor.primaryDark,
            fontSize: 12,
          ),
          maxLines: 1,
        ),
      ],
    );
  }

  Widget getAcceptButton(BuildContext context, EventModel data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, eventDetail,
            from: EventActionStatus.eventAccepted.value);
      },
      child: commonEventButton(context,
          colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
    );
  }

  getRejectButton(BuildContext context, EventModel data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, data,
            from: EventActionStatus.eventRejected.value);
      },
      child: commonEventButton(context,
          colorCode: eventDetail.colorCode ?? "", icon: AppImages.btnCloseRed),
    );
  }

  void onButtonClick(BuildContext context, EventModel eventDetail,
      {required int from}) {
    if (eventDetail.userId == Singletons.I.pref.userData?.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("this is your event")),
      );
    } else if (eventDetail.invitedStatus ==
        EventActionStatus.eventRejected.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                "you already declined this event \nfor more details click on event")),
      );
    } else if (eventDetail.invitedStatus ==
        EventActionStatus.eventAccepted.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you already accepted event invitation")),
      );
    } else if (eventDetail.invitedStatus ==
        EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you have already rsvp’d for this event")),
      );
    } else if (eventDetail.invitedStatus ==
        EventActionStatus.youInterestedForEvent.value) {
      if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<OtherProfileStep2Provider>().interestedToRsvp(
              eventDetail.eId ?? "",
              status: EventActionStatus.youRsvpMemberForEvent.value,
              isFrom: isForm,
              rsvpDate: eventDetail.rsvpDate ?? "",
            );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("you are interested in this event")),
        );
      }
    } else {
      if (from == EventActionStatus.youInterestedForEvent.value) {
        context.read<OtherProfileStep2Provider>().interestedOrRsvpEvent(
            eventDetail.eId ?? "",
            status: EventActionStatus.youInterestedForEvent.value,
            isFrom: isForm);
      } else if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<OtherProfileStep2Provider>().interestedOrRsvpEvent(
            eventDetail.eId ?? "",
            status: EventActionStatus.youRsvpMemberForEvent.value,
            isFrom: isForm);
      } else if (from == EventActionStatus.eventAccepted.value) {
        context.read<OtherProfileStep2Provider>().acceptEventRequest(
            eventDetail.invitedUserId,
            eventId: eventDetail.eId ?? "",
            status: EventActionStatus.youRsvpMemberForEvent.value,
            isFrom: isForm,
            rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventRejected.value) {
        context.read<OtherProfileStep2Provider>().rejectDialog(
            eventDetail.invitedUserId,
            status: EventActionStatus.eventRejected.value,
            isFrom: isForm);
      }
    }
  }
}
