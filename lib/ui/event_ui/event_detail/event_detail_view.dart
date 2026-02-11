import 'dart:async';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/event_create_cancel_view.dart';
import 'package:beemz/ui/event_ui/guest_list/guest_list_view.dart';
import 'package:beemz/ui/event_ui/invite_people/invite_people_view.dart';
import 'package:beemz/ui/event_ui/show_cancel_dialog.dart';
import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/feed/common_view/video_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_location_map_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_map_argument.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/dots_indicator.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'event_detail_provider.dart';

class EventDetailView extends StatefulWidget {
  const EventDetailView({
    Key? key,
  }) : super(key: key);
  static const String routeName = "event_detail_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as EventArgument;
    return ChangeNotifierProvider(
      create: (context) =>
          EventDetailProvider(context, eventArgument: argument),
      child: const EventDetailView(),
    );
  }

  @override
  State<EventDetailView> createState() => _EventDetailViewState();
}

class _EventDetailViewState extends State<EventDetailView> {
  List<PopupMenu> userPopupMenu = [
    PopupMenu(
      id: 1,
      name: S.current.labelReport,
    ),
    /*PopupMenu(
      id: 2,
      name: S.current.edit,
    ),*/
    /*PopupMenu(
      id: 3,
      name: S.current.delete,
    ),*/
  ];

  List<PopupMenu> popupMenu = [
    PopupMenu(
      id: 1,
      name: S.current.labelReport,
    ),
  ];

  late ExpandableController expandableController;
  bool isExpand = false;

  void onShowMore() {
    setState(() {
      isExpand = !isExpand;

      // expandableController.expanded=isExpand;
    });
  }

  @override
  void initState() {
    expandableController = ExpandableController(initialExpanded: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).eventDetail),
        actions: [
          if (context.watch<EventDetailProvider>().event.eId != null) ...[
            if ((context.read<EventDetailProvider>().eventArgument.type !=
                            EventType.posted &&
                        context.read<EventDetailProvider>().event.isCancle !=
                            1) &&
                    (context
                                .read<EventDetailProvider>()
                                .eventInviteDetail
                                ?.status ==
                            EventActionStatus.eventAccepted.value ||
                        context
                                .read<EventDetailProvider>()
                                .eventInviteDetail
                                ?.status ==
                            EventActionStatus.youRsvpMemberForEvent.value ||
                        context
                                .read<EventDetailProvider>()
                                .eventInviteDetail
                                ?.status ==
                            EventActionStatus.youInterestedForEvent.value) ||
                (context.read<EventDetailProvider>().event.userId ==
                        Singletons.I.pref.userData?.id &&
                    context.watch<EventDetailProvider>().event.isCancle ==
                        0)) ...[
              /*InkWell(
                onTap: context.read<EventDetailProvider>().onChat,
                child: AppImage.asset(
                  AppImages.chat,
                  color: context.colorScheme.background,
                ),
              ),*/
            ],
            if (context.read<EventDetailProvider>().event.isGuestShow == 1 ||
                context.read<EventDetailProvider>().event.userId ==
                    Singletons.I.pref.userData?.id) ...[
              const Gap(10),
              InkWell(
                onTap: context.read<EventDetailProvider>().onGuestList,
                child: AppImage.asset(
                  AppImages.list,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
            /*if (context.read<EventDetailProvider>().event.userId == Singletons.I.pref.userData?.id) ...[
              const Gap(10),
              InkWell(
                onTap: context.read<EventDetailProvider>().inviteMore,
                child: AppImage.asset(
                  AppImages.rsvp,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],*/
            if (context.read<EventDetailProvider>().eventArgument.type !=
                EventType.posted) ...[
              if (context.read<EventDetailProvider>().event.isCancle != 1) ...[
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 30.0,
                    maxWidth: 30.0,
                  ),
                  child: PopupMenuButton<PopupMenu>(
                    elevation: 10,
                    offset: const Offset(-25, 25),
                    padding: EdgeInsets.zero,
                    icon: const AppImage.asset(
                      AppImages.menuIcon,
                    ),
                    onSelected: (PopupMenu item) {
                      // Log.debug(item);
                      if (item.id == 1) {
                        context.read<EventDetailProvider>().onReport();
                      } else if (item.id == 2) {
                        context.read<EventDetailProvider>().onEdit();
                      }
                    },
                    itemBuilder: (ctx) =>
                        context.read<EventDetailProvider>().event.userId ==
                                Singletons.I.pref.userData?.id
                            ? userPopupMenu
                                .map(
                                  (e) => PopupMenuItem(
                                    enabled: true,
                                    value: e,
                                    child: Row(
                                      children: [
                                        Text(
                                          e.name,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                            fontSize: 14,
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList()
                            : popupMenu
                                .map(
                                  (e) => PopupMenuItem(
                                    enabled: true,
                                    value: e,
                                    child: Row(
                                      children: [
                                        Text(
                                          e.name,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                                  fontSize: 14,
                                                  color: context.colorScheme
                                                      .onSurfaceVariant,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                  ),
                ),
              ],
            ],
            const Gap(15),
          ]
        ],
        onBackTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: context.watch<EventDetailProvider>().event.eId != null
          ? SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      fit: StackFit.loose,
                      alignment: Alignment.center,
                      children: [
                        if (context
                            .watch<EventDetailProvider>()
                            .imageVideoList
                            .isNullOrEmpty) ...[
                          Container(
                            height: MediaQuery.of(context).size.height * 0.26,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: context.colorScheme.outline),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: AppImage.asset(
                              AppImages.eventPlaceholder,
                              height: MediaQuery.of(context).size.height * 0.26,
                              width: MediaQuery.of(context).size.width,
                              fit: BoxFit.cover,
                            ),
                          )
                        ] else ...[
                          Consumer<EventDetailProvider>(
                              builder: (context, value, child) {
                            return Container(
                              height: MediaQuery.of(context).size.height * 0.4,
                              width: MediaQuery.of(context).size.width,
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: PageView.builder(
                                itemCount: value.imageVideoList.length,
                                onPageChanged: (index) {
                                  value.updateCurrentIndex(index);
                                },
                                itemBuilder: (context, index) {
                                  var photoVideo = value.imageVideoList[index];
                                  return Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      if (photoVideo.thumbnail != null) ...[
                                        SizedBox(
                                          height: MediaQuery.of(context)
                                              .size
                                              .height,
                                          child: VideoWidget(
                                            play: false,
                                            videoResponse: VideoResponse(
                                                thumbnail:
                                                    photoVideo.thumbnail ?? "",
                                                video: photoVideo
                                                    .imageOrVideoPath),
                                            id: photoVideo.thumbnail.toString(),
                                            baseUrlPath: Singletons
                                                .I
                                                .environment
                                                .config
                                                .postImageVideo,
                                          ),
                                        ),
                                      ] else ...[
                                        InkWell(
                                          onTap: () => context
                                              .read<EventDetailProvider>()
                                              .openPhoto(
                                                  "${Singletons.I.environment.config.imageVideo}${photoVideo.imageOrVideoPath}"),
                                          child: AppImage.squareNetwork(
                                            photoVideo.thumbnail != null
                                                ? "${Singletons.I.environment.config.videoThumbNail}${photoVideo.thumbnail}"
                                                : "${Singletons.I.environment.config.imageVideo}${photoVideo.imageOrVideoPath}",
                                            fit: BoxFit.cover,
                                            size: MediaQuery.of(context)
                                                .size
                                                .height,
                                            placeHolder:
                                                AppImages.eventPlaceholder,
                                          ),
                                        ),
                                      ],
                                    ],
                                  );
                                },
                              ),
                            );
                          }),
                        ],
                        /*if (context.read<EventDetailProvider>().imageVideoList.isNotEmpty) ...[
                          InkWell(
                            onTap: () => context.read<EventDetailProvider>().openPhoto(
                                "${Singletons.I.environment.config.imageVideo}${context.read<EventDetailProvider>().imageVideoList.first.imageOrVideoPath}"),
                            child: Container(
                              height: MediaQuery.of(context).size.height * 0.26,
                              width: MediaQuery.of(context).size.width,
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: AppImage.squareNetwork(
                                context.watch<EventDetailProvider>().imageVideoList.first.thumbnail != null
                                    ? "${Singletons.I.environment.config.videoThumbNail}${context.watch<EventDetailProvider>().imageVideoList.first.thumbnail}"
                                    : "${Singletons.I.environment.config.imageVideo}${context.watch<EventDetailProvider>().imageVideoList.first.imageOrVideoPath}",
                                fit: BoxFit.cover,
                                placeHolder: AppImages.eventPlaceholder,
                              ),
                            ),
                          ),
                          if (context.watch<EventDetailProvider>().imageVideoList.first.thumbnail != null) ...[
                            const CircleAvatar(
                              child: AppImage.asset(AppImages.playIcon),
                            ),
                          ],
                        ] else ...[
                          Container(
                            height: MediaQuery.of(context).size.height * 0.26,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              border: Border.all(color: context.colorScheme.outline),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: AppImage.asset(
                              AppImages.eventPlaceholder,
                              height: MediaQuery.of(context).size.height * 0.26,
                              width: MediaQuery.of(context).size.width,
                              fit: BoxFit.cover,
                            ),
                          )
                        ],*/
                        if (context
                                    .read<EventDetailProvider>()
                                    .event
                                    .isGuestShow ==
                                1 ||
                            context.read<EventDetailProvider>().event.userId ==
                                Singletons.I.pref.userData?.id) ...[
                          Positioned(
                            bottom: 5,
                            left: 5,
                            child: Stack(
                              children: List.generate(
                                context
                                            .read<EventDetailProvider>()
                                            .eventInvitedUser
                                            .length <
                                        4
                                    ? context
                                        .read<EventDetailProvider>()
                                        .eventInvitedUser
                                        .length
                                    : 4,
                                (index) {
                                  var eventInvitedUserData = context
                                      .watch<EventDetailProvider>()
                                      .eventInvitedUser;
                                  return index != 3
                                      ? InkWell(
                                          onTap: context
                                              .read<EventDetailProvider>()
                                              .onGuestList,
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                left: 0.6 * 20 * index),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: context
                                                        .colorScheme.onPrimary,
                                                    width: 1),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: AppImage.circleNetwork(
                                                Singletons.I.environment.config
                                                        .imageUrl +
                                                    (eventInvitedUserData[index]
                                                            .image ??
                                                        ""),
                                                fit: BoxFit.cover,
                                                size: 30,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Padding(
                                          padding: EdgeInsets.only(
                                              left: 0.6 * 20 * index),
                                          child: CircleAvatar(
                                            radius: 16,
                                            child: Text(
                                              (eventInvitedUserData.length) -
                                                          3 ==
                                                      0
                                                  ? ""
                                                  : "+${(eventInvitedUserData.length) - 3}",
                                              style: context
                                                  .textTheme.headlineSmall
                                                  ?.copyWith(
                                                color: context
                                                    .colorScheme.onPrimary,
                                              ),
                                            ),
                                          ),
                                        );
                                },
                              ),
                            ),
                          ),
                        ],
                        if (context
                            .watch<EventDetailProvider>()
                            .getIcon()
                            .isNotEmpty) ...[
                          Positioned(
                            top: 5,
                            right: 5,
                            child: commonEventButton(context,
                                colorCode: context
                                        .watch<EventDetailProvider>()
                                        .event
                                        .colorCode ??
                                    "",
                                icon: context
                                    .watch<EventDetailProvider>()
                                    .getIcon()),
                          ),
                        ],
                        if (context
                                .watch<EventDetailProvider>()
                                .getActiveEventStatusName()
                                .isNotEmpty &&
                            context
                                    .watch<EventDetailProvider>()
                                    .event
                                    .isCancle ==
                                0) ...[
                          Positioned(
                            top: 7,
                            left: 5,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 15,
                              ),
                              decoration: BoxDecoration(
                                color: context
                                    .watch<EventDetailProvider>()
                                    .getActiveEventColorName(),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                context
                                    .watch<EventDetailProvider>()
                                    .getActiveEventStatusName(),
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 10,
                                  color: context.colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ],
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 15,
                            ),
                            decoration: BoxDecoration(
                              color: (context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .visibility !=
                                      0)
                                  ? AppColor.darkRed.withOpacity(0.8)
                                  : AppColor.colorGreen,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              (context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .visibility !=
                                      0)
                                  ? S.of(context).privateLabel
                                  : S.of(context).publicLabel,
                              style: context.textTheme.headlineLarge?.copyWith(
                                fontSize: 10,
                                color: context.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        /*Positioned(
                          bottom: 10,
                          right: 15,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: context.watch<EventDetailProvider>().event.visibility == 0
                                  ? context.colorScheme.tertiaryContainer
                                  : context.colorScheme.error,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              context.watch<EventDetailProvider>().event.visibility == 0 ? "public" : "private",
                              style: context.textTheme.headlineLarge?.copyWith(
                                fontSize: 14,
                                color: context.colorScheme.onPrimary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),*/
                      ],
                    ),
                    const Gap(8),
                    if ((!context
                            .watch<EventDetailProvider>()
                            .imageVideoList
                            .isNullOrEmpty) &&
                        ((context.watch<EventDetailProvider>().imageVideoList)
                                .length) >=
                            2) ...[
                      Container(
                        height: 22,
                        width: double.infinity,
                        alignment: Alignment.bottomCenter,
                        padding: const EdgeInsets.only(bottom: 8),
                        child: DotsIndicator.circle(
                          selectedRadius: 4,
                          itemCount: context
                              .watch<EventDetailProvider>()
                              .imageVideoList
                              .length,
                          selectedIndex:
                              context.watch<EventDetailProvider>().currentIndex,
                        ),
                      ),
                    ],
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (context
                                .watch<EventDetailProvider>()
                                .difference
                                ?.isNegative ==
                            true) ...[
                          /*const Gap(15),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "event started",
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.headlineLarge?.copyWith(fontSize: 18,color: AppColor.green.shade800),
                                ),
                              ),
                            ],
                          ),*/
                        ] else ...[
                          if (context
                                  .watch<EventDetailProvider>()
                                  .event
                                  .isCancle ==
                              0) ...[
                            Consumer<EventDetailProvider>(
                              builder: (context, value, child) {
                                return value.difference != null
                                    ? Column(
                                        children: [
                                          const Gap(15),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              const Gap(32),
                                              if ((value.difference?.inDays ??
                                                      0) >=
                                                  1) ...[
                                                Expanded(
                                                  child: getCountDownWidget(
                                                      title: "days",
                                                      count: value.difference
                                                              ?.inDays ??
                                                          0),
                                                ),
                                                const Gap(4),
                                              ],
                                              Expanded(
                                                child: getCountDownWidget(
                                                    title: "hours",
                                                    count: (value.difference
                                                                ?.inHours ??
                                                            0)
                                                        .remainder(24)),
                                              ),
                                              const Gap(4),
                                              Expanded(
                                                child: getCountDownWidget(
                                                    title: "minutes",
                                                    count: (value.difference
                                                                ?.inMinutes ??
                                                            0)
                                                        .remainder(60)),
                                              ),
                                              if ((value.difference?.inDays ??
                                                      0) <
                                                  1) ...[
                                                const Gap(4),
                                                Expanded(
                                                  child: getCountDownWidget(
                                                      title: "seconds",
                                                      count: (value.difference
                                                                  ?.inSeconds ??
                                                              0)
                                                          .remainder(60)),
                                                ),
                                              ],
                                              const Gap(32),
                                            ],
                                          ),
                                          const Gap(20),
                                          Divider(
                                            thickness: 0.5,
                                            color: context
                                                .colorScheme.surfaceVariant
                                                .withOpacity(0.5),
                                          ),
                                          const Gap(15),
                                        ],
                                      )
                                    : const SizedBox.shrink();
                              },
                            ),
                          ],
                        ],
                        /*Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppImage.asset(
                              context.watch<EventDetailProvider>().event.visibility == 0
                                  ? AppImages.iconEarth
                                  : AppImages.iconLock,
                              color: context.colorScheme.tertiary,
                              height: 12,
                              width: 12,
                            ),
                            const Gap(4),
                            Expanded(
                              child: Text(
                                context.watch<EventDetailProvider>().event.title ?? "",
                                style: context.textTheme.headlineMedium?.copyWith(
                                  fontSize: 24,
                                  color: context.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(2),*/

                        ExpandablePanel(
                          expanded: const SizedBox.shrink(),
                          theme: const ExpandableThemeData(
                              hasIcon: false,
                              tapHeaderToExpand: false,
                              tapBodyToCollapse: false,
                              tapBodyToExpand: false),
                          header: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppImage.asset(
                                context
                                            .watch<EventDetailProvider>()
                                            .event
                                            .visibility ==
                                        0
                                    ? AppImages.iconEarth
                                    : AppImages.iconLock,
                                color: context.colorScheme.tertiary,
                                height: 12,
                                width: 12,
                              ),
                              const Gap(4),
                              Expanded(
                                child: Text(
                                  context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .title ??
                                      "",
                                  style: context.textTheme.headlineMedium
                                      ?.copyWith(
                                    fontSize: 24,
                                    color: context.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          collapsed: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Linkify(
                                onOpen: openLink,
                                text: context
                                        .watch<EventDetailProvider>()
                                        .event
                                        .description ??
                                    "",
                                maxLines: !isExpand ? 1 : null,
                                style: context.textTheme.labelMedium?.copyWith(
                                  fontSize: 14,
                                  overflow: TextOverflow.ellipsis,
                                  letterSpacing: 0,
                                  height: 1.8,
                                ),
                              ),
                              // if (context.watch<EventDetailProvider>().event.description!.length > 20)
                              if (context
                                          .watch<EventDetailProvider>()
                                          .getDescLine() >
                                      1 ||
                                  context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .description!
                                          .length >
                                      30)
                                InkWell(
                                  onTap: onShowMore,
                                  child: Text(
                                    isExpand ? "show less" : "show more",
                                    style: context.theme.textTheme.bodyMedium
                                        ?.copyWith(
                                      color: context.colorScheme.primary,
                                    ),
                                  ),
                                )
                            ],
                          ),
                          controller: expandableController,
                        ),

                        /*Row(
                          children: [
                            Expanded(
                              child: Linkify(
                                onOpen: openLink,
                                text: ((context.watch<EventDetailProvider>().event.description ?? "").isNotEmpty)
                                    ? (context.watch<EventDetailProvider>().event.description??"")
                                    : S.of(context).noInformationAvailable,
                                style: context.textTheme.labelMedium?.copyWith(
                                  fontSize: 14,
                                  letterSpacing: 0,
                                  height: 1.8,
                                ),
                              ),
                            ),
                          ],
                        ),*/

                        /* ReadMoreText(
                          context.watch<EventDetailProvider>().event.description ?? "",
                          style: context.textTheme.labelMedium?.copyWith(
                            fontSize: 14,
                            letterSpacing: 0,
                            height: 1.8,
                          ),
                          trimLines: 3,
                          trimMode: TrimMode.Line,
                          trimCollapsedText: S.of(context).readMore,
                          trimExpandedText: "  ${S.of(context).less}",
                          moreStyle: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 14,
                            color: context.colorScheme.primary,
                          ),
                          lessStyle: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 14,
                            color: context.colorScheme.primary,
                          ),
                        ),*/

                        /// RSVP and Interested icon with count.
                        const Gap(15),
                        Divider(
                          thickness: 0.5,
                          color: context.colorScheme.surfaceVariant
                              .withOpacity(0.5),
                        ),
                        const Gap(15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                commonEventButton(context,
                                    colorCode: context
                                            .watch<EventDetailProvider>()
                                            .event
                                            .colorCode ??
                                        "",
                                    icon: AppImages.interested,
                                    rightMargin: 0),
                                const Gap(2),
                                Text(
                                  "interested",
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style:
                                      context.textTheme.labelMedium?.copyWith(
                                    letterSpacing: 0,
                                    color: AppColor.primaryDark,
                                    fontSize: 10,
                                  ),
                                  maxLines: 5,
                                ),
                              ],
                            ),
                            // const Gap(8),
                            Text(
                              "${context.watch<EventDetailProvider>().event.interestedUserCount}",
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelMedium?.copyWith(
                                letterSpacing: 0,
                                color: AppColor.primaryDark,
                                fontSize: 12,
                              ),
                              maxLines: 1,
                            ),
                            const Gap(16),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                commonEventButton(context,
                                    colorCode: context
                                            .watch<EventDetailProvider>()
                                            .event
                                            .colorCode ??
                                        "",
                                    icon: AppImages.rsvp,
                                    rightMargin: 0),
                                const Gap(2),
                                Text(
                                  "accepted",
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style:
                                      context.textTheme.labelMedium?.copyWith(
                                    letterSpacing: 0,
                                    color: AppColor.primaryDark,
                                    fontSize: 10,
                                  ),
                                  maxLines: 5,
                                ),
                              ],
                            ),
                            // commonEventButton(context, colorCode: context.watch<EventDetailProvider>().event.colorCode ?? "", icon: AppImages.rsvp),
                            const Gap(8),
                            Text(
                              "${context.watch<EventDetailProvider>().event.rsvpUserCount}",
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelMedium?.copyWith(
                                letterSpacing: 0,
                                color: AppColor.primaryDark,
                                fontSize: 12,
                              ),
                              maxLines: 1,
                            ),
                          ],
                        ),
                        const Gap(20),
                        Divider(
                          thickness: 0.5,
                          color: context.colorScheme.surfaceVariant
                              .withOpacity(0.5),
                        ),
                        /*if((context.read<EventDetailProvider>().event.eventDates.first.timeZone ?? "").isNotEmpty)...[
                          const Gap(15),
                          Text(
                            "event time zone : ${context.read<EventDetailProvider>().event.eventDates.first.timeZone}",
                            textAlign: TextAlign.center,
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 18),
                          ),
                          const Gap(2),
                          Text(
                            "event start at ${DateFormat('yyyy-MM-dd, h:mm a').format(DateFormat(context.read<EventDetailProvider>().eventDateFormat).parse(context.watch<EventDetailProvider>().event.startDateTime)).toString()} (${context.read<EventDetailProvider>().dayName})",
                            textAlign: TextAlign.center,
                            style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                          ),
                          const Gap(15),
                          Divider(
                            thickness: 0.5,
                            color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                          ),
                        ],*/
                        const Gap(15),
                        Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height:
                                    MediaQuery.of(context).size.height * .066,
                                width: MediaQuery.of(context).size.width * .14,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColor.lightCard,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: AppImage.asset(
                                  AppImages.calendar,
                                  color: context.colorScheme.primary,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const Gap(20),
                              if (context
                                      .watch<EventDetailProvider>()
                                      .event
                                      .isCancle ==
                                  1) ...[
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "cancelled on",
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(fontSize: 18),
                                      ),
                                      const Gap(4),
                                      Text(
                                        // "${context.read<EventDetailProvider>().date.toString()} at ${DateFormat('h:mm a').format(DateFormat(context.read<EventDetailProvider>().eventDateFormat).parse(context.watch<EventDetailProvider>().event.startDateTime ?? "")).toString()} (${context.read<EventDetailProvider>().dayName})",
                                        "${context.read<EventDetailProvider>().date.toString()} at ${(context.watch<EventDetailProvider>().event.eventDates.first.startUtc ?? "").isNotEmpty ? getEventLocalTime(eventUtcTime: context.watch<EventDetailProvider>().event.eventDates.first.startUtc ?? "") : DateFormat('h:mm a').format(DateFormat(context.read<EventDetailProvider>().eventDateFormat).parse(context.watch<EventDetailProvider>().event.startDateTime ?? "")).toString()} (${context.read<EventDetailProvider>().dayName})",
                                        style: context.textTheme.labelMedium
                                            ?.copyWith(
                                          letterSpacing: 0.5,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ] else ...[
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      context
                                          .read<EventDetailProvider>()
                                          .viewEventDateTime();
                                    },
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          // context.read<EventDetailProvider>().date.toString(),
                                          context
                                              .read<EventDetailProvider>()
                                              .getEventDate(),
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(fontSize: 18),
                                        ),
                                        if (context
                                                .read<EventDetailProvider>()
                                                .event
                                                .eventDates
                                                .length ==
                                            1) ...[
                                          const Gap(4),
                                          Text(
                                            // "${DateFormat('h:mm a').format(DateFormat(context.read<EventDetailProvider>().eventDateFormat).parse(context.watch<EventDetailProvider>().event.startDateTime)).toString()} (${context.read<EventDetailProvider>().dayName})",
                                            "${(context.watch<EventDetailProvider>().event.eventDates.first.startUtc ?? "").isNotEmpty ? getEventLocalTime(eventUtcTime: context.watch<EventDetailProvider>().event.eventDates.first.startUtc ?? "") : DateFormat('h:mm a').format(DateFormat(context.read<EventDetailProvider>().eventDateFormat).parse(context.watch<EventDetailProvider>().event.startDateTime ?? "")).toString()} (${context.read<EventDetailProvider>().dayName})",
                                            style: context.textTheme.labelMedium
                                                ?.copyWith(
                                              letterSpacing: 0.5,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ],

                              /*Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(
                                context.watch<EventDetailProvider>().event.isCancle == 1 ? "cancelled on" : context.read<EventDetailProvider>().date.toString(),
                                style: context.textTheme.headlineLarge?.copyWith(fontSize: 18),
                              ),
                              const Gap(4),
                              Text(
                                context.watch<EventDetailProvider>().event.isCancle == 1
                                    ? "${context.read<EventDetailProvider>().date.toString()} at ${DateFormat('h:mm a').format(DateFormat("HH:mm:ss").parse(context.watch<EventDetailProvider>().event.time ?? "")).toString()} (${context.read<EventDetailProvider>().dayName})"
                                    : "${DateFormat('h:mm a').format(DateFormat("HH:mm:ss").parse(context.watch<EventDetailProvider>().event.time ?? "")).toString()} (${context.read<EventDetailProvider>().dayName})",
                                style: context.textTheme.labelMedium?.copyWith(
                                  letterSpacing: 0.5,
                                  fontSize: 14,
                                ),
                              ),
                            ]),
                          ),*/
                            ]),
                        if (context
                            .read<EventDetailProvider>()
                            .isEventDateTimeShow) ...[
                          const Gap(12),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  // "event schedule ( as per current timezone )",
                                  "event schedule",
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(fontSize: 18),
                                ),
                              ),
                            ],
                          ),
                          const Gap(8),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context, int index) {
                              EventDateTimeData selectDateTime = (context
                                  .read<EventDetailProvider>()
                                  .event
                                  .eventDates)[index];
                              return Column(
                                children: [
                                  const Divider(
                                    color: AppColor.enable,
                                    thickness: 0.5,
                                  ),
                                  const Gap(12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          selectDateTime.date,
                                          style: context.textTheme.bodyLarge
                                              ?.copyWith(fontSize: 14),
                                        ),
                                      ),
                                      Text(
                                        (selectDateTime.startUtc ?? "")
                                                .isNotEmpty
                                            ? getFormattedDate(
                                                selectDateTime.startUtc ?? "",
                                                isFromUtc: true)
                                            : getFormattedDate(
                                                selectDateTime.start ?? ""),
                                        textAlign: TextAlign.center,
                                        style: context.textTheme.bodyLarge
                                            ?.copyWith(fontSize: 14),
                                      ),
                                      const Gap(8),
                                      Text(
                                        "to",
                                        textAlign: TextAlign.center,
                                        style: context.textTheme.bodyLarge
                                            ?.copyWith(fontSize: 14),
                                      ),
                                      const Gap(8),
                                      Text(
                                        (selectDateTime.endUtc ?? "").isNotEmpty
                                            ? getFormattedDate(
                                                selectDateTime.endUtc ?? "",
                                                isFromUtc: true)
                                            : getFormattedDate(
                                                selectDateTime.end ?? ""),
                                        textAlign: TextAlign.center,
                                        style: context.textTheme.bodyLarge
                                            ?.copyWith(fontSize: 14),
                                      )
                                    ],
                                  ),
                                  const Gap(12),
                                  if (index ==
                                      (context
                                                  .read<EventDetailProvider>()
                                                  .event
                                                  .eventDates)
                                              .length -
                                          1) ...[
                                    const Divider(
                                      color: AppColor.enable,
                                      thickness: 0.5,
                                    ),
                                  ],
                                ],
                              );
                            },
                            separatorBuilder: (context, index) => const Gap(4),
                            itemCount: (context
                                    .read<EventDetailProvider>()
                                    .event
                                    .eventDates)
                                .length,
                          ),
                        ],

                        ///Rsvp date
                        if ((context
                                    .read<EventDetailProvider>()
                                    .event
                                    .rsvpDate ??
                                "")
                            .isNotEmpty) ...[
                          const Gap(15),
                          //rsvp date
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * .066,
                                  width:
                                      MediaQuery.of(context).size.width * .14,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.lightCard,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: AppImage.asset(
                                    AppImages.rsvpDetails,
                                    color: context.colorScheme.primary,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const Gap(20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "rsvp date",
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(fontSize: 18),
                                      ),
                                      const Gap(4),
                                      Text(
                                        // context.read<EventDetailProvider>().date.toString(),
                                        context
                                            .read<EventDetailProvider>()
                                            .getRsvpDate(),
                                        style: context.textTheme.labelMedium
                                            ?.copyWith(
                                                fontSize: 14,
                                                letterSpacing: 0.5),
                                      ),
                                    ],
                                  ),
                                ),
                              ]),
                        ],
                        const Gap(15),
                        Divider(
                          thickness: 0.5,
                          color: context.colorScheme.surfaceVariant
                              .withOpacity(0.5),
                        ),
                        const Gap(8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "event locations",
                                style: context.textTheme.headlineLarge
                                    ?.copyWith(fontSize: 18),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                context
                                    .read<EventDetailProvider>()
                                    .openAllLocationView();
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(0),
                                child: AppImage.asset(
                                  AppImages.map,
                                  color: context.colorScheme.onBackground,
                                  height: 34,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(8),

                        /// Event Locations
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (BuildContext context, int index) {
                            var addressData = context
                                .watch<EventDetailProvider>()
                                .eventLocationList[index];
                            return Row(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * .066,
                                  width:
                                      MediaQuery.of(context).size.width * .14,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.lightCard,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: AppImage.asset(
                                    AppImages.location2,
                                    color: context.colorScheme.primary,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const Gap(20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          context
                                              .read<EventDetailProvider>()
                                              .openLocationView(addressData);
                                        },
                                        child: Text(
                                          addressData.physicalAddress ?? "",
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                            fontSize: 12,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                      const Gap(4),
                                      Text(
                                        "${addressData.distance} km away",
                                        style: context.textTheme.headlineSmall
                                            ?.copyWith(
                                                fontSize: 12,
                                                color: context
                                                    .colorScheme.onBackground),
                                      )
                                    ],
                                  ),
                                ),
                                const Gap(4),
                                InkWell(
                                  onTap: () {
                                    context
                                        .read<EventDetailProvider>()
                                        .openNavigateRoute(addressData);
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: AppColor.lightCard,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                    ),
                                    child: const Center(
                                      child: AppImage.asset(
                                        AppImages.navigation,
                                        fit: BoxFit.cover,
                                        color: AppColor.textPrimaryDark,
                                        height: 20,
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    context
                                        .read<EventDetailProvider>()
                                        .openRideView();
                                  },
                                  child: Container(
                                    margin: const EdgeInsetsDirectional.only(
                                        start: 8),
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: AppColor.lightCard,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                    ),
                                    child: const Center(
                                      child: AppImage.asset(
                                        AppImages.taxi,
                                        fit: BoxFit.cover,
                                        color: AppColor.textPrimaryDark,
                                        height: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => const Gap(12),
                          itemCount: context
                              .watch<EventDetailProvider>()
                              .eventLocationList
                              .length,
                        ),
                        const Gap(15),
                        if ((context
                                            .read<EventDetailProvider>()
                                            .eventArgument
                                            .type !=
                                        EventType.posted &&
                                    context
                                            .read<EventDetailProvider>()
                                            .event
                                            .isCancle !=
                                        1) &&
                                (context
                                            .read<EventDetailProvider>()
                                            .eventInviteDetail
                                            ?.status ==
                                        EventActionStatus.eventAccepted.value ||
                                    context
                                            .read<EventDetailProvider>()
                                            .eventInviteDetail
                                            ?.status ==
                                        EventActionStatus
                                            .youRsvpMemberForEvent.value ||
                                    context
                                            .read<EventDetailProvider>()
                                            .eventInviteDetail
                                            ?.status ==
                                        EventActionStatus
                                            .youInterestedForEvent.value) ||
                            (context.read<EventDetailProvider>().event.userId ==
                                    Singletons.I.pref.userData?.id &&
                                context
                                        .watch<EventDetailProvider>()
                                        .event
                                        .isCancle ==
                                    0)) ...[
                          Divider(
                            thickness: 0.5,
                            color: context.colorScheme.surfaceVariant
                                .withOpacity(0.5),
                          ),
                          const Gap(15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height:
                                    MediaQuery.of(context).size.height * .066,
                                width: MediaQuery.of(context).size.width * .14,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColor.lightCard,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: AppImage.asset(
                                  AppImages.createGroup,
                                  color: context.colorScheme.primary,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const Gap(20),
                              Expanded(
                                child: Text(
                                  // "total guest (${context.watch<EventDetailProvider>().event.noOfGuest})",
                                  "event chat",
                                  style:
                                      context.textTheme.headlineLarge?.copyWith(
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  context.read<EventDetailProvider>().onChat();
                                },
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    color: AppColor.lightCard,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                  ),
                                  child: const Center(
                                    child: AppImage.asset(
                                      AppImages.chat,
                                      fit: BoxFit.cover,
                                      color: AppColor.textPrimaryDark,
                                      height: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        const Gap(15),
                        Divider(
                          thickness: 0.5,
                          color: context.colorScheme.surfaceVariant
                              .withOpacity(0.5),
                        ),
                        const Gap(15),
                        Row(
                          children: [
                            Expanded(
                                child: Text(
                              "share or copy",
                              style: context.textTheme.headlineLarge?.copyWith(
                                  color: AppColor.black, fontSize: 16),
                            )),
                            InkWell(
                              onTap: () {
                                print("i am in the getsms function ");
                                inviteUser(
                                  Singletons.I.pref.userData?.fullName ??
                                      Singletons.I.pref.userData?.userName ??
                                      "",
                                  sms: context
                                      .read<EventDetailProvider>()
                                      .getSms(),
                                );
                              },
                              child: AppImage.asset(
                                AppImages.share,
                                color: context.colorScheme.primary,
                                height: 16,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const Gap(12),
                            InkWell(
                              onTap: () {
                                context.read<EventDetailProvider>().copyLink();
                              },
                              child: AppImage.asset(
                                AppImages.copy,
                                color: context.colorScheme.primary,
                                height: 20,
                                fit: BoxFit.contain,
                              ),
                            )
                          ],
                        ),
                        const Gap(8),
                        Text(
                          context.read<EventDetailProvider>().getCopyText(),
                          style: context.textTheme.bodyMedium
                              ?.copyWith(color: AppColor.lightBlue),
                        ),
                        const Gap(15),
                        Divider(
                          thickness: 0.5,
                          color: context.colorScheme.surfaceVariant
                              .withOpacity(0.5),
                        ),
                        const Gap(15),
                        if (context.read<EventDetailProvider>().event.userId !=
                                Singletons.I.pref.userData?.id ||
                            context
                                    .watch<EventDetailProvider>()
                                    .event
                                    .isCancle ==
                                1) ...[
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: AppImage.network(
                                    height: MediaQuery.of(context).size.height *
                                        .066,
                                    width:
                                        MediaQuery.of(context).size.width * .14,
                                    context
                                                .watch<EventDetailProvider>()
                                                .event
                                                .userImage !=
                                            null
                                        ? Singletons
                                                .I.environment.config.imageUrl +
                                            (context
                                                    .watch<
                                                        EventDetailProvider>()
                                                    .event
                                                    .businessImage ??
                                                context
                                                    .watch<
                                                        EventDetailProvider>()
                                                    .event
                                                    .userImage ??
                                                "")
                                        : AppImages.placeHolder,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                const Gap(20),
                                Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          context
                                                      .watch<
                                                          EventDetailProvider>()
                                                      .event
                                                      .isCancle ==
                                                  1
                                              ? "cancelled by"
                                              : S.of(context).createdBy,
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(fontSize: 18),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            context
                                                .read<EventDetailProvider>()
                                                .openUserProfile();
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.baseline,
                                            textBaseline:
                                                TextBaseline.ideographic,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                child: Wrap(
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.center,
                                                  clipBehavior: Clip.hardEdge,
                                                  spacing: 4,
                                                  children: [
                                                    Text(
                                                      context
                                                              .watch<
                                                                  EventDetailProvider>()
                                                              .event
                                                              .businessName ??
                                                          context
                                                              .watch<
                                                                  EventDetailProvider>()
                                                              .event
                                                              .userName ??
                                                          "",
                                                      style: context
                                                          .textTheme.labelMedium
                                                          ?.copyWith(
                                                        letterSpacing: 0.5,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    /*Text(
                                              "${context.watch<EventDetailProvider>().event.averageTrust?.toDouble()}",
                                              style: context.textTheme.headlineLarge?.copyWith(
                                                color: AppColor.primaryDark,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const AppImage.squareAsset(
                                              AppImages.star1,
                                            )*/

                                                    if (!context
                                                        .watch<
                                                            EventDetailProvider>()
                                                        .event
                                                        .businessId
                                                        .isNullOrEmpty) ...[
                                                      if (context
                                                              .watch<
                                                                  EventDetailProvider>()
                                                              .event
                                                              .businessIsApprove ==
                                                          1) ...[
                                                        const AppImage.asset(
                                                          AppImages.verify,
                                                          height: 18,
                                                          width: 18,
                                                          color: Colors.blue,
                                                        ),
                                                      ] else ...[
                                                        const AppImage.asset(
                                                          AppImages.verify,
                                                          height: 18,
                                                          width: 18,
                                                          color: Colors.orange,
                                                        )
                                                      ]
                                                    ] else ...[
                                                      RatingBarIndicator(
                                                        itemBuilder:
                                                            (context, index) =>
                                                                const AppImage
                                                                    .asset(
                                                          AppImages.fullRating,
                                                          height: 15,
                                                          width: 15,
                                                        ),
                                                        itemSize: 15,
                                                        itemCount: 5,
                                                        rating: context
                                                                .watch<
                                                                    EventDetailProvider>()
                                                                .event
                                                                .averageTrust
                                                                ?.toDouble() ??
                                                            0.0,
                                                        unratedColor:
                                                            AppColor.grey,
                                                      ),
                                                    ]
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                ),
                                const Gap(10),
                                if (context
                                        .read<EventDetailProvider>()
                                        .event
                                        .userId !=
                                    Singletons.I.pref.userData?.id) ...[
                                  InkWell(
                                    onTap: () {
                                      context
                                          .read<EventDetailProvider>()
                                          .onUserChat();
                                    },
                                    child: CircleAvatar(
                                      radius: 16,
                                      backgroundColor:
                                          context.colorScheme.primary,
                                      child: AppImage.asset(
                                        AppImages.chat,
                                        color: context.colorScheme.background,
                                      ),
                                    ),
                                  ),
                                  const Gap(8),
                                  InkWell(
                                    onTap: () {
                                      context
                                          .read<EventDetailProvider>()
                                          .followUnfollow();
                                    },
                                    child: CircleAvatar(
                                        radius: 16,
                                        backgroundColor: context
                                                .watch<EventDetailProvider>()
                                                .isUserBusinessFollow()
                                            ? AppColor.green
                                            : context.colorScheme.primary,
                                        child: context
                                                .watch<EventDetailProvider>()
                                                .isUserBusinessFollow()
                                            ? const AppImage.squareAsset(
                                                AppImages.iconUserRight,
                                                color: AppColor.white,
                                                fit: BoxFit.cover,
                                                size: 18,
                                              )
                                            : const AppImage.squareAsset(
                                                AppImages.iconUserAdd,
                                                color: AppColor.white,
                                                fit: BoxFit.cover,
                                                size: 18,
                                              )),
                                  ),
                                  /*InkWell(
                                onTap: context.read<EventDetailProvider>().onLink,
                                radius: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    getStatusName(context.watch<EventDetailProvider>().event.friendStatus ?? 0),
                                    style: context.textTheme.headlineLarge?.copyWith(
                                      fontSize: 14,
                                      color: context.colorScheme.onPrimary,
                                    ),
                                  ),
                                ),
                              ),*/
                                ]
                              ]),
                          const Gap(15),
                        ],
                        if (context
                                .watch<EventDetailProvider>()
                                .event
                                .isCancle ==
                            1) ...[
                          Divider(
                            thickness: 1,
                            color: context.colorScheme.surfaceVariant
                                .withOpacity(0.5),
                          ),
                          const Gap(15),
                          Text(
                            S.of(context).reason,
                            style: context.textTheme.headlineLarge?.copyWith(
                              fontSize: 18,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            context
                                    .watch<EventDetailProvider>()
                                    .event
                                    .cancelledReason ??
                                "",
                            style: context.textTheme.labelMedium?.copyWith(
                              color: AppColor.darkRed.withOpacity(0.8),
                              letterSpacing: 0.5,
                              height: 1.5,
                            ),
                          ),
                        ],
                        if (context
                                    .watch<EventDetailProvider>()
                                    .eventInviteDetail
                                    ?.status ==
                                EventActionStatus.eventRejected.value &&
                            (context
                                        .watch<EventDetailProvider>()
                                        .eventInviteDetail
                                        ?.rejectReason ??
                                    "")
                                .isNotEmpty) ...[
                          Divider(
                            thickness: 1,
                            color: context.colorScheme.surfaceVariant
                                .withOpacity(0.5),
                          ),
                          const Gap(15),
                          Text(
                            S.of(context).declinedBecause,
                            style: context.textTheme.headlineLarge?.copyWith(
                              fontSize: 16,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            context
                                    .watch<EventDetailProvider>()
                                    .eventInviteDetail
                                    ?.rejectReason ??
                                "",
                            style: context.textTheme.labelMedium?.copyWith(
                                color: AppColor.darkRed.withOpacity(0.8),
                                letterSpacing: 0.5,
                                height: 1.5,
                                fontSize: 14),
                          ),
                        ]
                      ],
                    )
                  ],
                ),
              ),
            )
          : SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: const Center(child: CircularProgressIndicator.adaptive())),

      // Center(
      //     child: Text(
      //       "no event details",
      //       style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
      //     ),
      //   ),
      bottomNavigationBar: context.watch<EventDetailProvider>().event.eId !=
              null
          ? context.read<EventDetailProvider>().eventArgument.type !=
                  EventType.posted
              ? SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BottomAppBar(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 24,
                            right: 24,
                            top: 8,
                            bottom: context.bottomInset + 12,
                          ),
                          child: context
                                      .read<EventDetailProvider>()
                                      .event
                                      .userId ==
                                  Singletons.I.pref.userData?.id
                              ? context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .isCancle ==
                                      0
                                  ? ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<EventDetailProvider>()
                                            .onEdit();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            context.colorScheme.primary,
                                      ),
                                      child: Text(
                                        "edit event",
                                        style: context.textTheme.headlineLarge
                                            ?.copyWith(
                                          fontSize: 16,
                                          color: context.colorScheme.secondary,
                                        ),
                                      ),
                                    )
                                  /*ElevatedButton(
                                      onPressed: () {
                                        context.read<EventDetailProvider>().onCancel();
                                        // showDialog(context: context, builder: (_) => showCancelDialog(context));
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFFFE4E4),
                                      ),
                                      child: Text(
                                        S.of(context).btnCancelEvent,
                                        style: context.textTheme.headlineLarge?.copyWith(
                                          fontSize: 16,
                                          color: AppColor.darkRed,
                                        ),
                                      ),
                                    )*/
                                  : Text(
                                      "cancelled",
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(color: AppColor.red),
                                    )
                              : context
                                          .watch<EventDetailProvider>()
                                          .event
                                          .isCancle ==
                                      0
                                  ? context
                                                  .watch<EventDetailProvider>()
                                                  .activeEventStatus !=
                                              ActiveEventStatus
                                                  .completed.index &&
                                          context
                                                  .watch<EventDetailProvider>()
                                                  .activeEventStatus !=
                                              -1
                                      ? Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            context
                                                .read<EventDetailProvider>()
                                                .getBottomContent()
                                          ],
                                        )
                                      : const SizedBox.shrink()
                                  : Text(
                                      "cancelled",
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(color: AppColor.red),
                                    ),
                        ),
                      ),
                      if ((context
                                      .read<EventDetailProvider>()
                                      .eventInviteDetail
                                      ?.status ==
                                  EventActionStatus.eventAccepted.value ||
                              context
                                      .read<EventDetailProvider>()
                                      .eventInviteDetail
                                      ?.status ==
                                  EventActionStatus
                                      .youRsvpMemberForEvent.value ||
                              context
                                      .read<EventDetailProvider>()
                                      .eventInviteDetail
                                      ?.status ==
                                  EventActionStatus
                                      .youInterestedForEvent.value) &&
                          (context
                              .watch<EventDetailProvider>()
                              .isCheckInEligible()) &&
                          context
                                  .watch<EventDetailProvider>()
                                  .activeEventStatus !=
                              ActiveEventStatus.completed.index &&
                          context.watch<EventDetailProvider>().difference !=
                              null &&
                          (context
                                      .watch<EventDetailProvider>()
                                      .eventInviteDetail
                                      ?.checkInTime ??
                                  "")
                              .isNullOrEmpty) ...[
                        BottomAppBar(
                          padding: EdgeInsets.only(
                            left: 24,
                            right: 24,
                            bottom: context.bottomInset + 12,
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: (context
                                                .read<EventDetailProvider>()
                                                .eventInviteDetail
                                                ?.checkInTime ??
                                            "")
                                        .isNullOrEmpty
                                    ? context.colorScheme.primary
                                    : context.colorScheme.primary
                                        .withOpacity(0.5)),
                            onPressed: () {
                              context
                                  .read<EventDetailProvider>()
                                  .eventCheckin();
                            },
                            child: Text(
                              S.of(context).btnCheckInEvent,
                              style: context.textTheme.headlineLarge?.copyWith(
                                fontSize: 16,
                                color: context.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        )
                      ],
                    ],
                  ),
                )
              : const SizedBox.square()
          : null,
    );
  }

  getCountDownWidget({required String title, required int count}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: context.colorScheme.primary,
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge
                ?.copyWith(fontSize: 14, color: context.colorScheme.background),
          ),
          const Gap(4),
          Text(
            "$count".length == 1 ? "0$count" : "$count",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge
                ?.copyWith(fontSize: 12, color: context.colorScheme.background),
          ),
        ],
      ),
    );
  }
}

class PopupMenu {
  final int id;
  final String name;

  const PopupMenu({
    required this.id,
    required this.name,
  });
}
