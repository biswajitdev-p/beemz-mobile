import 'dart:developer';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/widgets/marquee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart' as format;
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class HomePageCard extends StatefulWidget {
  final Place eventDetail;
  final bool isFromMap;

  const HomePageCard({
    Key? key,
    required this.eventDetail,
    required this.isFromMap,
  }) : super(key: key);

  @override
  State<HomePageCard> createState() => _HomePageCardState();
}

class _HomePageCardState extends State<HomePageCard> {
  late Place eventDetail;
  bool isFromMap = true;
  String dayName = "";
  String date = "";
  String time = "";

  @override
  void initState() {
    eventDetail = widget.eventDetail;
    isFromMap = widget.isFromMap;
  
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   //inspect(eventDetail);
  print("eventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetaileventDetail");

    if (eventDetail.isEvent) {
      /*dayName = format.DateFormat('EEEE').format(format.DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
      date = format.DateFormat('dd MMM yyyy').format(format.DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));*/
      dayName = format.DateFormat('EEEE').format(
          format.DateFormat(context.read<HomePageProvider>().eventDateFormat)
              .parse(eventDetail.startDateTime));
      date = format.DateFormat('dd MMM yyyy').format(
          format.DateFormat(context.read<HomePageProvider>().eventDateFormat)
              .parse(eventDetail.startDateTime));

      if ((eventDetail.eventDates.first.startUtc ?? "").isNotEmpty) {
        time = getEventLocalTime(
            eventUtcTime: (eventDetail.eventDates.first.startUtc ?? ""));
      } else {
        time = format.DateFormat('h:mm a').format(
            format.DateFormat("yyyy-MM-dd HH:mm:ss")
                .parse(eventDetail.startDateTime));
      }
    }
    return GestureDetector(
      onTap: () {

        if (!eventDetail.isGoogle &&
            !eventDetail.isGroup &&
            !eventDetail.isEvent) {
          context.read<HomePageProvider>().openUserBusinessView(
                isBusiness: eventDetail.isBusiness,
                isGoogle: eventDetail.isGoogle,
                isEmployee: eventDetail.isEmployee,
                userId: eventDetail.userId,
                name: eventDetail.userName,
                businessAddressId: eventDetail.businessAddressId ?? "",
                isValidTime: isValidTimeRange(
                      eventDetail.employees?.workHour?.startTime ?? "",
                      eventDetail.employees?.workHour?.endTime ?? "",
                    ) &&
                    isTodayAvailable(eventDetail.employees?.workDays ??
                        []) /*&&
                    calculateDistance(
                          context.read<HomePageProvider>().appOpenLatitude,
                          context.read<HomePageProvider>().appOpenLongitude,
                          eventDetail.location.latitude,
                          eventDetail.location.longitude,
                        ) <=
                        1*/
                ,
              );

        } else if (eventDetail.isGoogle ) {
          context.read<HomePageProvider>().openGoogleMapApp(
                placeId: eventDetail.userId,
                name: eventDetail.name,
                latLng: LatLng(
                  eventDetail.location.latitude,
                  eventDetail.location.longitude,
                ),
              );
        } else if (eventDetail.isGroup) {
          context.read<HomePageProvider>().openGroupInfo(
                groupId: eventDetail.userId,
              );
        } else if (eventDetail.isEvent) {
          Navigator.of(context).pushNamed(EventDetailView.routeName,
              arguments: EventArgument(id: eventDetail.eventId ?? ""));
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            // crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Profile Image
          //   if(eventDetail.isEvent || eventDetail.isEmployee || eventDetail.isGoogle  || eventDetail.isBusiness && eventDetail.businessIsApprove != null && eventDetail.businessIsApprove == 1)...[
             
              if ((eventDetail.isEvent)) ...[
                SizedBox(
                  height: 120,
                  width: 120,
                  child: (eventDetail.eventVideo != null)
                      ? Stack(
                          fit: StackFit.loose,
                          alignment: Alignment.center,
                          children: [
                            AppImage.network(
                              Singletons.I.environment.config.videoThumbNail +
                                  (eventDetail.eventVideo!.thumbnail),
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
                      : (eventDetail.eventImage ?? "").isNotEmpty
                          ? AppImage.network(
                              Singletons.I.environment.config.imageVideo +
                                  (eventDetail.eventImage ?? ""),
                              radius: 8,
                              fit: BoxFit.cover,
                              placeHolder: AppImages.eventPlaceholder,
                            )
                          : const AppImage.asset(
                              AppImages.eventPlaceholder,
                              fit: BoxFit.cover,
                              radius: 8,
                            ),

                  /*(eventDetail.eventImage ?? "").isNotEmpty
                      ? AppImage.network(
                          Singletons.I.environment.config.imageVideo + (eventDetail.eventImage ?? ""),
                          radius: 8,
                          fit: BoxFit.cover,
                          placeHolder: AppImages.eventPlaceholder,
                        )
                      : (eventDetail.eventVideo != null)
                          ? Stack(
                              fit: StackFit.loose,
                              alignment: Alignment.center,
                              children: [
                                AppImage.network(
                                  Singletons.I.environment.config.videoThumbNail + (eventDetail.eventVideo!.thumbnail),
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
              ] else if (eventDetail.isGoogle) ...[
                AppImage.network(
                  (eventDetail.image ?? ""),
                  height: 120,
                  width: 120,
                  fit: BoxFit.cover,
                  radius: 8,
                  placeHolder: AppImages.businessPlaceholder,
                )
              ] else ...[
                AppImage.network(
                  (eventDetail.visibility.picture)
                      ? Singletons.I.environment.config.imageUrl +
                          (eventDetail.image ?? "")
                      : "",
                  height: 120,
                  width: 120,
                  fit: BoxFit.cover,
                  radius: 8,
                  placeHolder: eventDetail.isBusiness
                      ? AppImages.businessPlaceholder
                      : AppImages.userProfilePlaceHolder,
                )
              ],
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// Event name, created date and time and event description
                    if (eventDetail.isEvent) ...[
                      Row(
                        children: [
                          if (eventDetail.isEvent) ...[
                            AppImage.asset(
                              eventDetail.eventVisibility == 0
                                  ? AppImages.iconEarth
                                  : AppImages.iconLock,
                              color: context.colorScheme.tertiary,
                              height: 12,
                              width: 12,
                            ),
                            const Gap(4),
                          ],
                          Expanded(
                            child: Text(
                              eventDetail.eventName.toString(),
                              maxLines: 1,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ),
                          if (eventDetail.userId ==
                              Singletons.I.pref.userData?.id) ...[
                            const Gap(4),
                            InkWell(
                              onTap: () {
                                context
                                    .read<HomePageProvider>()
                                    .getEventDetails(eventDetail.eventId ?? "");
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
                        // "$date at ${format.DateFormat('h:mm a').format(format.DateFormat("HH:mm:ss").parse(eventDetail.eventTime ?? "")).toString()}",
                        // "$date at ${format.DateFormat('h:mm a').format(format.DateFormat(context.read<HomePageProvider>().eventDateFormat).parse(eventDetail.startDateTime ?? "")).toString()}",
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
                        eventDetail.eventDescription.toString(),
                        maxLines: 1,
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontSize: 12, overflow: TextOverflow.ellipsis),
                      ),
                    ],

                    /// Name of group, event, user and business
                    if (!eventDetail.isEvent) ...[
                      const Gap(5),
                      Row(
                        children: [
                          if (eventDetail.isGroup) ...[
                            AppImage.asset(
                              eventDetail.private
                                  ? AppImages.iconLock
                                  : AppImages.iconEarth,
                              color: context.colorScheme.tertiary,
                              height: 12,
                              width: 12,
                            ),
                            const Gap(4),
                          ],
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  eventDetail.name,
                                  maxLines: 1,
                                  style:
                                      context.textTheme.headlineLarge?.copyWith(
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if ((eventDetail.businessIsApprove != null) &&
                                    eventDetail.isBusiness && eventDetail.businessIsApprove == 1) ...[
                                  const Gap(8),
                                  AppImage.asset(
                                    AppImages.verify,
                                    height: 18,
                                    width: 18,
                                    color: eventDetail.businessIsApprove == 1
                                        ? Colors.blue
                                        : Colors.orange,
                                  ),
                                ]
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],

                    /// Trust Level
                    if (!eventDetail.isGroup &&
                        !eventDetail.isEvent &&
                        !eventDetail.isBusiness &&
                        !eventDetail.isEmployee) ...[
                      const Gap(5),
                      Row(
                        children: [
                          Text(
                            eventDetail.isGoogle
                                ? "rating"
                                : S.of(context).dynamicTrustLevel,
                            style: context.textTheme.bodyMedium
                                ?.copyWith(fontSize: 12),
                          ),
                          const Gap(4),
                          RatingBarIndicator(
                            itemBuilder: (context, index) =>
                                const AppImage.asset(
                              AppImages.fullRating,
                              height: 15,
                              width: 15,
                            ),
                            itemCount: 5,
                            rating: eventDetail.trustLevel.toDouble(),
                            itemSize: 15,
                            itemPadding:
                                const EdgeInsets.symmetric(horizontal: 2),
                            unratedColor: AppColor.grey,
                          )
                        ],
                      ),
                    ],

                    /// Business Bio
                    /*if ((eventDetail.businessBio ?? "").isNotEmpty) ...[
                      const Gap(6),
                      Text(
                        "bio : ${eventDetail.businessBio ?? ""}",
                        maxLines: 1,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],*/

                    /// Group creator name
                    if (eventDetail.isGroup) ...[
                      /*const Gap(5),
                      Text(
                        "by ${eventDetail.createdBy?.name}",
                        style: context.textTheme.labelLarge?.copyWith(
                          fontSize: 12,
                        ),
                      ),*/
                      const Gap(5),
                      Text(
                        eventDetail.description ?? "",
                        style: context.textTheme.displayMedium?.copyWith(
                            overflow: TextOverflow.ellipsis,
                            color: AppColor.textPrimaryLight,
                            fontSize: 12),
                      ),
                    ],

                    /// Business/Google email or mobile
                    if ((eventDetail.isGoogle || eventDetail.isBusiness) &&
                        (eventDetail.mobile ?? "").isNotEmpty && eventDetail.businessIsApprove != null && eventDetail.businessIsApprove == 1) ...[
                      const Gap(5),
                      Row(
                        children: [
                          Text(
                            "mo :",
                            maxLines: 1,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                              fontSize: 12,
                              overflow: TextOverflow.ellipsis,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Gap(4),
                          InkWell(
                            onTap: () {
                              callOnNumber(eventDetail.mobile ?? "");
                            },
                            child: Text(
                              eventDetail.mobile ?? "",
                              maxLines: 1,
                              style: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                                fontSize: 12,
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if ((eventDetail.isBusiness) &&
                        (eventDetail.email ?? "").isNotEmpty && eventDetail.businessIsApprove != null && eventDetail.businessIsApprove == 1) ...[
                      const Gap(5),
                      InkWell(
                        onTap: () {
                          sendBusinessEmail(
                              eventDetail.email ?? "",
                              Singletons.I.pref.userData?.fullName ??
                                  Singletons.I.pref.userData?.userName ??
                                  "");
                        },
                        child: Text(
                          "email :${eventDetail.email}",
                          maxLines: 1,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontSize: 12,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],

                    /// Employee Designation
                    // if (eventDetail
                    //         .isEmployee /*&&
                    //     eventDetail.visibility.designation &&
                    //     isValidTimeRange(eventDetail.employees?.workHour?.startTime ?? "", eventDetail.employees?.workHour?.endTime ?? "") &&
                    //     isTodayAvailable(eventDetail.employees?.workDays ?? []) */
                    //     ) ...[
                    if (eventDetail.designation != null &&
                        eventDetail.visibility.designation) ...[
                      const Gap(4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppImage.asset(
                            AppImages.bagIcon,
                            height: 16,
                            width: 16,
                            fit: BoxFit.cover,
                            color: context.colorScheme.primary,
                          ),
                          const Gap(4),
                          Expanded(
                            child: isFromMap
                                ? SizedBox(
                                    height: 12,
                                    child: Marquee(
                                      text:
                                          "${eventDetail.businessName} ${eventDetail.visibility.designation ? "(${eventDetail.designation})" : ""}",
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(
                                        color: context.colorScheme.primary,
                                        fontSize: 12,
                                        overflow: TextOverflow.ellipsis,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      fadingEdgeEndFraction: 1,
                                      blankSpace: 12,
                                    ),
                                  )
                                : Text(
                                    "${eventDetail.businessName} ${eventDetail.visibility.designation ? "(${eventDetail.designation})" : ""}",
                                    style:
                                        context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.primary,
                                      fontSize: 12,
                                      overflow: TextOverflow.ellipsis,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.start,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                          )
                        ],
                      ),
                    ],

                    /// User/Business status
                    if ((eventDetail.userStatus ?? "").isNotEmpty &&
                        (eventDetail.visibility.status)) ...[
                      const Gap(6),
                      Text(
                        eventDetail.userStatus ?? "",
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],

                    /// User or business address
                    if (/*!eventDetail.isGroup &&*/ !eventDetail.isEvent &&
                        (eventDetail.address ?? "").isNotEmpty) ...[
                      if (!(Singletons.I.pref.userData?.permissions?.location
                                  .notShared ??
                              false)
                          //     &&
                          // context
                          //     .read<HomePageProvider>()
                          //     .locationPermission
                          ) ...[
                        const Gap(5),
                        Text(
                          eventDetail.address ?? "",
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelMedium?.copyWith(
                            letterSpacing: 0,
                            color: AppColor.primaryDark,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                        ),
                      ],
                    ],

                    /// Event Locations
                    if (eventDetail.isEvent) ...[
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
                              eventDetail.address ?? "",
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelMedium?.copyWith(
                                letterSpacing: 0,
                                color: AppColor.primaryDark,
                                fontSize: 12,
                              ),
                              maxLines: 1,
                            ),
                          ),
                          /*if (eventDetail.eventIsCancel == 1) ...[
                            if (eventDetail.userId == (Singletons.I.pref.userData?.id ?? "")) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  color: (eventDetail.colorCode ?? "").isNotEmpty
                                      ? fromHex(eventDetail.colorCode ?? "").withOpacity(0.5)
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
                            ]
                          ],*/
                        ],
                      ),
                    ],

                    /// Location Distance
                    //if (eventDetail.isEvent) ...[
                    const Gap(5),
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
                                      false)
                                  //     &&
                                  // context
                                  //     .read<HomePageProvider>()
                                  //     .locationPermission
                                  ) ...[
                                Expanded(
                                  child: Text(
                                    // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                    context
                                        .read<HomePageProvider>()
                                        .getKmAwayOnMap(eventDetail),
                                    textAlign: TextAlign.start,
                                    maxLines: 1,
                                    style: context.textTheme.displaySmall
                                        ?.copyWith(
                                            color: AppColor.black,
                                            overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                              ] else ...[
                                Text(
                                  S.of(context).noLocationAvailable,
                                  textAlign: TextAlign.start,
                                  style: context.textTheme.displaySmall
                                      ?.copyWith(color: AppColor.black),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                    //],

                    /// Event Cancel Label
                    if (eventDetail.eventIsCancel == 1) ...[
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

                    /// Chat, navigate and ride icon
                    if (!eventDetail.isEvent) ...[
                      const Gap(4),
                      Row(
                        mainAxisAlignment: /*eventDetail.isGroup ? MainAxisAlignment.end :*/
                            MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          /// Chat Icon
                          if (((eventDetail.isLinked ||
                                  eventDetail.chatPermission.public) &&
                              eventDetail.businessUserId !=
                                  Singletons.I.pref.userData?.id)) ...[
                            context.read<HomePageProvider>().getChatButton(
                                eventDetail,
                                isFromJoinGroup: eventDetail.isGroup,
                                isFromMap: isFromMap),
                          ],
                          if (!eventDetail.isGroup) ...[
                            /// Navigation Icon
                            if ((eventDetail.isLinked ||
                                eventDetail.locationPermission.withPublic)) ...[
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<HomePageProvider>()
                                      .openNavigateRoute(
                                        source: LatLng(
                                            context
                                                .read<HomePageProvider>()
                                                .appOpenLatitude,
                                            context
                                                .read<HomePageProvider>()
                                                .appOpenLongitude),
                                        destination: LatLng(
                                            eventDetail.location.latitude,
                                            eventDetail.location.longitude),
                                      );
                                },
                                child: getNavigateButtonForList(
                                  isBeemzOnly: eventDetail
                                      .locationPermission.whileUsingApp,
                                  isNotSharing:
                                      eventDetail.locationPermission.notShared,
                                  isPublic:
                                      eventDetail.locationPermission.withPublic,
                                  isLinkedContact: eventDetail
                                      .locationPermission.withLinkedContact,
                                  isNavigation:
                                      eventDetail.visibility.navigationLocation,
                                  contact: eventDetail.selfAsContact ? 1 : 0,
                                  friendStatus: eventDetail.friendStatus,
                                  height: 26,
                                  width: 26,
                                  iconHeight: 16,
                                  fit: BoxFit.cover,
                                  color: isFromMap
                                      ? AppColor.lightCard
                                      : context
                                              .read<HomePageProvider>()
                                              .getIconBGColor(eventDetail) ??
                                          AppColor.lightCard,
                                  iconColor: isFromMap
                                      ? AppColor.textPrimaryDark
                                      : context
                                              .read<HomePageProvider>()
                                              .getIconColor(eventDetail) ??
                                          AppColor.textPrimaryDark,
                                  // iconColor: AppColor.colorDarkGreen.withOpacity(0.7),
                                  margin:
                                      const EdgeInsets.only(top: 4, right: 8),
                                ),
                              ),
                            ],
                            GestureDetector(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(S
                                          .of(context)
                                          .thisFeaturesIsNotAvailable)),
                                );
                              },
                              child: getRideButtonForList(
                                buildContext: context,
                                isBeemzOnly: eventDetail
                                    .locationPermission.whileUsingApp,
                                isNotSharing:
                                    eventDetail.locationPermission.notShared,
                                isPublic:
                                    eventDetail.locationPermission.withPublic,
                                isLinkedContact: eventDetail
                                    .locationPermission.withLinkedContact,
                                contact: eventDetail.selfAsContact ? 1 : 0,
                                friendStatus: eventDetail.friendStatus,
                                height: 26,
                                width: 26,
                                iconHeight: 16,
                                fit: BoxFit.cover,
                                bgColor: isFromMap
                                    ? AppColor.lightCard
                                    : context
                                            .read<HomePageProvider>()
                                            .getIconBGColor(eventDetail) ??
                                        AppColor.lightCard,
                                color: isFromMap
                                    ? AppColor.textPrimaryDark
                                    : context
                                            .read<HomePageProvider>()
                                            .getIconColor(eventDetail) ??
                                        AppColor.textPrimaryDark,
                                margin: const EdgeInsets.only(top: 4),
                              ),
                            ),
                          ],
                        ],
                      )
                    ] else if (!isEventExpire(eventDetail.endDateTime,
                            endUtcDateTime:
                                eventDetail.eventDates.last.endUtc ?? "") &&
                        eventDetail.isEvent &&
                 
                        eventDetail.eventIsCancel == 0) ...[
                      /// Rsvp and interested Icon for event
                      const Gap(8),
                      Row(
                        children: [
                          if (eventDetail.userId ==
                                  Singletons.I.pref.userData?.id ||
                              eventDetail.invitedStatus ==
                                  EventActionStatus
                                      .youInterestedForEvent.value ||
                              eventDetail.invitedStatus ==
                                  EventActionStatus
                                      .youRsvpMemberForEvent.value ||
                              eventDetail.invitedStatus ==
                                  EventActionStatus.eventRejected.value ||
                              eventDetail.invitedStatus ==
                                  EventActionStatus.eventAccepted.value) ...[
                            getInterestedView(eventDetail),
                            if (eventDetail.eventVisibility == 0) ...[
                              getRsvpView(eventDetail),
                            ],
                          ] else if (eventDetail.invitedStatus ==
                              EventActionStatus
                                  .acceptOrRejectRequest.value) ...[
                            getAcceptButton(eventDetail),
                            const Gap(6),
                            getRejectButton(eventDetail),
                          ] else if (eventDetail.invitedStatus == -1) ...[
                            getInterestedView(eventDetail),
                            if (eventDetail.eventVisibility == 0) ...[
                              getRsvpView(eventDetail),
                            ],
                          ],
                        ],
                      ),
                    ],
                 
                  ],
                ),
              ),
            ],
          // ]
          ),
       
        ],
      ),
    );
  }

  Widget getInterestedView(Place data) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            onButtonClick(eventDetail,
                from: EventActionStatus.youInterestedForEvent.value);
          },
          child: commonEventButton(context,
              colorCode: eventDetail.colorCode ?? "",
              icon: AppImages.interested,
              isFromMap: isFromMap),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration: BoxDecoration(
              color: isFromMap ? AppColor.lightCard : fromHex(eventDetail.colorCode ?? ""),
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: Center(
              child: AppImage.asset(
                AppImages.interested,
                fit: BoxFit.cover,
                height: 16,
                color: isFromMap ? context.colorScheme.primary : AppColor.lightCard,
              ),
            ),
          ),*/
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

  Widget getRsvpView(Place data) {
    return Row(
      children: [
        const Gap(6),
        InkWell(
          onTap: () {
            onButtonClick(eventDetail,
                from: EventActionStatus.youRsvpMemberForEvent.value);
          },
          child: commonEventButton(context,
              colorCode: eventDetail.colorCode ?? "",
              icon: AppImages.rsvp,
              isFromMap: isFromMap),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration: BoxDecoration(
              color: isFromMap ? AppColor.lightCard : fromHex(eventDetail.colorCode ?? ""),
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: Center(
              child: AppImage.asset(
                AppImages.rsvp,
                fit: BoxFit.cover,
                height: 16,
                color: isFromMap ? context.colorScheme.primary : AppColor.lightCard,
              ),
            ),
          ),*/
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

  /*Widget getAcceptButton(Place eventDetail) {
    return Expanded(
      child: InkWell(
        onTap: () {
          onButtonClick(eventDetail, from: EventActionStatus.eventAccepted.value);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            // color: context.colorScheme.primary,
            color: isFromMap ? AppColor.lightCard : fromHex(eventDetail.colorCode ?? ""),
            borderRadius: BorderRadius.circular(4),
            // border: Border.all(color: context.colorScheme.primary),
          ),
          child: Text(
            "accept",
            textAlign: TextAlign.center,
            style: context.textTheme.displayMedium?.copyWith(color: AppColor.lightCard, fontSize: 12),
          ),
        ),
      ),
    );
  }

  getRejectButton(Place eventDetail) {
    return Expanded(
      child: InkWell(
        onTap: () {
          onButtonClick(eventDetail, from: EventActionStatus.eventRejected.value);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            color: isFromMap ? AppColor.lightCard : fromHex(eventDetail.colorCode ?? ""),
            borderRadius: BorderRadius.circular(4),
            // border: Border.all(color: context.colorScheme.primary),
          ),
          child: Text(
            "reject",
            textAlign: TextAlign.center,
            style: context.textTheme.displayMedium?.copyWith(color: AppColor.lightCard, fontSize: 12),
          ),
        ),
      ),
    );
  }*/

  Widget getAcceptButton(Place eventDetail) {
    return InkWell(
      onTap: () {
        onButtonClick(eventDetail, from: EventActionStatus.eventAccepted.value);
      },
      child: commonEventButton(context,
          colorCode: eventDetail.colorCode ?? "",
          icon: AppImages.rsvp,
          isFromMap: isFromMap),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: const BoxDecoration(
            color: AppColor.lightCard,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Center(
            child: AppImage.asset(
              AppImages.rsvp,
              fit: BoxFit.cover,
              height: 16,
              color: context.colorScheme.primary,
            ),
          ),
        ),*/
    );
    /*Expanded(
      child: InkWell(
        onTap: () {
          onButtonClick(context, eventDetail, from: EventActionStatus.eventAccepted.value);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            // color: context.colorScheme.primary,
            color: AppColor.lightCard,
            borderRadius: BorderRadius.circular(4),
            // border: Border.all(color: context.colorScheme.primary),
          ),
          child: Text(
            "accept",
            textAlign: TextAlign.center,
            style: context.textTheme.displayMedium?.copyWith(color: AppColor.lightCard, fontSize: 12),
          ),
        ),
      ),
    )*/
    ;
  }

  getRejectButton(Place eventDetail) {
    return InkWell(
      onTap: () {
        onButtonClick(eventDetail, from: EventActionStatus.eventRejected.value);
      },
      child: commonEventButton(context,
          colorCode: eventDetail.colorCode ?? "",
          icon: AppImages.btnCloseRed,
          isFromMap: isFromMap),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: const BoxDecoration(
            color: AppColor.lightCard,
            borderRadius:  BorderRadius.all(Radius.circular(8)),
          ),
          child: Center(
            child: AppImage.asset(
              AppImages.delete,
              fit: BoxFit.cover,
              height: 16,
              color: context.colorScheme.primary,
            ),
          ),
        ),*/
    );
    /*Expanded(
      child: InkWell(
        onTap: () {
          onButtonClick(context, eventDetail, from: EventActionStatus.eventRejected.value);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            color: AppColor.lightCard,
            borderRadius: BorderRadius.circular(4),
            // border: Border.all(color: context.colorScheme.primary),
          ),
          child: Text(
            "reject",
            textAlign: TextAlign.center,
            style: context.textTheme.displayMedium?.copyWith(color: AppColor.lightCard, fontSize: 12),
          ),
        ),
      ),
    );*/
  }

  void onButtonClick(Place eventDetail, {required int from}) {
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
        context.read<HomePageProvider>().interestedToRsvp(eventDetail,
            status: EventActionStatus.youRsvpMemberForEvent.value);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("you are interested in this event")),
        );
      }
    } else {
      if (from == EventActionStatus.youInterestedForEvent.value) {
        context.read<HomePageProvider>().interestedOrRsvpEvent(eventDetail,
            status: EventActionStatus.youInterestedForEvent.value);
      } else if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<HomePageProvider>().interestedOrRsvpEvent(eventDetail,
            status: EventActionStatus.youRsvpMemberForEvent.value);
      } else if (from == EventActionStatus.eventAccepted.value) {
        // context.read<HomePageProvider>().interestedOrRsvpEvent(eventDetail, status: EventActionStatus.youInterestedForEvent.value);
        context.read<HomePageProvider>().acceptEventRequest(eventDetail,
            status: EventActionStatus.youRsvpMemberForEvent.value);
      } else if (from == EventActionStatus.eventRejected.value) {
        context.read<HomePageProvider>().rejectDialog(eventDetail,
            status: EventActionStatus.eventRejected.value);
      }
    }
  }
}
