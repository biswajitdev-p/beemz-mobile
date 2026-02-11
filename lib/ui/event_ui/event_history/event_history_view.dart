import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/contact/my_contact/my_contact_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/event_create_cancel_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_filter_view.dart';
import 'package:beemz/ui/event_ui/show_cancel_dialog.dart';
import 'package:beemz/ui/event_ui/show_verify_business%20copy.dart';
import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:layout/layout.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

part "event_history_provider.dart";

class EventHistoryView extends StatefulWidget {
  const EventHistoryView({Key? key}) : super(key: key);

  static const String routeName = "/event_history_view";

  static Widget builder(BuildContext context) {
    var argument = (ModalRoute.of(context)?.settings.arguments ?? false) as bool?;
    return ChangeNotifierProvider(
      create: (context) => EventHistoryProvider(context, isFromProfile: argument ?? false),
      child: const EventHistoryView(),
    );
  }

  @override
  State<EventHistoryView> createState() => _EventHistoryViewState();
}

class _EventHistoryViewState extends State<EventHistoryView> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    if (context.read<EventHistoryProvider>().tabController == null) {
      context.read<EventHistoryProvider>().initTab(this);
    }
    return Scaffold(
      appBar: AppBar(
        /*isShowLeading: context.read<EventHistoryProvider>().isFromProfile,
        title: const Text("events"),*/
        leading: InkWell(
          onTap: context.read<EventHistoryProvider>().openProfile,
          child: context.read<EventHistoryProvider>().isFromProfile
              ? AppImage.asset(
                  AppImages.backArrow,
                  color: context.colorScheme.background,
                )
              : AppImage.asset(
                  AppImages.drawerMenu,
                  color: context.colorScheme.background,
                ),
        ),
        title: Text(
          context.read<EventHistoryProvider>().isFromProfile ? S.of(context).events : S.of(context).titleMenu,
          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.background),
        ),
        actions: [
          if (context.watch<EventHistoryProvider>().selectedTabIndex == 0) ...[
            InkWell(
              onTap: () {
                context.read<EventHistoryProvider>().openDateFilterView();
              },
              child: Center(
                child: Stack(
                  children: [
                    AppImage.asset(
                      AppImages.calendar,
                      fit: BoxFit.contain,
                      height: 20,
                      width: 20,
                      color: context.colorScheme.background,
                    ),
                    if (context.watch<EventHistoryProvider>().isDateFilterApply) ...[
                      Positioned(
                        top: 0,
                        right: 0,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Container(
                            padding: const EdgeInsetsDirectional.all(4),
                            color: context.colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const Gap(6),
          ],
          Padding(
            padding: const EdgeInsets.all(0),
            child: InkWell(
              onTap: () {
                context.read<EventHistoryProvider>().onCreateEvent();
              },
              child: AppImage.asset(
                AppImages.addIcon,
                color: context.colorScheme.surface,
              )
              /*Icon(
                Icons.add,
                color: context.colorScheme.surface,
              )*/
              ,
            ),
          ),
          const Gap(6),
          InkWell(
            onTap: () {
              context.read<EventHistoryProvider>().trackTraceView();
            },
            child: AppImage.asset(
              AppImages.trackRequest,
              color: context.colorScheme.background,
            ),
          ),
          const Gap(6),
          InkWell(
            onTap: () {
              context.read<EventHistoryProvider>().myContacts();
            },
            child: AppImage.asset(
              AppImages.myContacts,
              color: context.colorScheme.background,
            ),
          ),
          const Gap(6),
          InkWell(
            onTap: () {
              print(";;;;;;;;;;;;;;;;;;;;;;;;;;;;");
              context.read<EventHistoryProvider>().onTapNotification();
            },
            child: Center(
              child: Stack(
                children: [
                  AppImage.asset(
                    AppImages.notifications,
                    color: context.colorScheme.background,
                  ),
                  if (context.watch<EventHistoryProvider>().notificationCount > 0) ...[
                    Positioned(
                        top: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: AppColor.red,
                          radius: 8,
                          child: Padding(
                            padding: const EdgeInsets.all(1),
                            child: Text(
                              setNotificationCount(context.watch<EventHistoryProvider>().notificationCount),
                              style: context.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: context.colorScheme.onPrimary,
                                  fontSize: setNotificationCount(context.watch<EventHistoryProvider>().notificationCount).length > 2 ? 6 : 8),
                            ),
                          ),
                        ))
                  ],
                ],
              ),
            ),
          ),
          const Gap(6),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsetsDirectional.all(5),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceVariant.withOpacity(0.2),
              borderRadius: BorderRadius.circular(
                28,
              ),
            ),
            child: TabBar(
              controller: context.read<EventHistoryProvider>().tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  25.0,
                ),
                color: context.colorScheme.background,
              ),
              labelColor: context.colorScheme.primary,
              unselectedLabelColor: context.colorScheme.onSecondary,
              tabs: [
                Tab(
                  text: S.of(context).all,
                ),
                Tab(
                  text: S.of(context).upcoming,
                ),
                Tab(
                  text: S.of(context).completed,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TabBarView(
                controller: context.read<EventHistoryProvider>().tabController,
                children: [
                  allEventView(),
                  upcomingEventView(),
                  postedEventView(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  allEventView() {
    return Column(
      children: [
        //if (context.watch<EventHistoryProvider>().eventList.isNotEmpty) ...[
        TextFormField(
          controller: context.read<EventHistoryProvider>().allSearchController,
          textInputAction: TextInputAction.search,
          keyboardType: TextInputType.text,
          onFieldSubmitted: context.read<EventHistoryProvider>().searchAllList,
          decoration: InputDecoration(
            hintText: MaterialLocalizations.of(context).searchFieldLabel,
            hintStyle: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: context.colorScheme.surfaceVariant,
            ),
            prefixIcon: IconButton(
              splashRadius: 24,
              onPressed: () {},
              icon: const Icon(Icons.search),
            ),
          ),
        ),
        const Gap(12),
        //],
        Expanded(
          child: Selector<EventHistoryProvider, Tuple2<List<AllEventData>, ScrollController>>(
              selector: (p0, p1) => Tuple2(p1.eventList, p1.allScrollController),
              builder: (context, value, child) => EventView(
                    eventList: value.item1,
                    scrollController: value.item2,
                  )),
        ),
        /*Expanded(
          child: context.watch<EventHistoryProvider>().eventList.isNotEmpty
              ? RefreshIndicator(
            key: context.read<EventHistoryProvider>().allRefreshKey,
            onRefresh: () => context.read<EventHistoryProvider>().onAllRefresh(showLoader: false),
                child: ListView.separated(
                    itemBuilder: (context, index) {
                      var upComingDetail = context.watch<EventHistoryProvider>().eventList[index];
                      return InkWell(
                        onTap: () {
                          context.read<EventHistoryProvider>().onTapEvent(
                              id: context.read<EventHistoryProvider>().eventList[index].eId ?? "",
                              eventType: EventType.upcoming,
                              index: index);
                        },
                        child: AllEventDataView(
                          eventDetail: upComingDetail,
                          onCancel: () {
                            //context.read<EventHistoryProvider>().onCancel(context.read<EventHistoryProvider>().eventFilterList[index], index);
                          },
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Gap(10),
                    itemCount: context.watch<EventHistoryProvider>().eventList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                  ),
              )
              : Center(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 100),
                    child: Text(
                      S.of(context).noEventFound,
                      style: context.textTheme.labelMedium
                          ?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
        ),*/
      ],
    );
  }

  upcomingEventView() {
    return Column(
      children: [
        //if (context.read<EventHistoryProvider>().eventUpcomingList.isNotEmpty) ...[
        TextFormField(
          controller: context.read<EventHistoryProvider>().upcomingSearchController,
          textInputAction: TextInputAction.search,
          keyboardType: TextInputType.text,
          onChanged: context.read<EventHistoryProvider>().searchUpcomingList,
          decoration: InputDecoration(
            hintText: MaterialLocalizations.of(context).searchFieldLabel,
            hintStyle: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: context.colorScheme.surfaceVariant,
            ),
            prefixIcon: IconButton(
              splashRadius: 24,
              onPressed: () {},
              icon: const Icon(Icons.search),
            ),
          ),
        ),
        const Gap(12),
        CustomCheckBoxListTile(
          
          label: S.of(context).myEvents,
          onChanged: (bool? value) {
            context.read<EventHistoryProvider>().onChangeCheckBox("showOnlyMyUpcomingEvent", value!);
          },
          value: context.watch<EventHistoryProvider>().showOnlyMyUpcomingEvent,
        ),
        const Gap(12),
        //],
        Expanded(
          child: Selector<EventHistoryProvider, Tuple2<List<EventModel>, ScrollController>>(
              selector: (p0, p1) => Tuple2(p1.eventUpcomingSearchList, p1.upcomingScrollController),
              builder: (context, value, child)=>
              //  {
              //   inspect(value);
              //   print("vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv");
              //  return Text("lllll");
              // }
              
              RefreshIndicator(
                key: context.read<EventHistoryProvider>().upComingRefreshKey,
                onRefresh: () => context.read<EventHistoryProvider>().onUpcomingRefresh(showLoader: false),
                child: UpComingPostedEventView(
                  eventList: value.item1,
                  scrollController: value.item2,
                ),
              )
              
              ),
        ),
        // Expanded(
        //   child: context.watch<EventHistoryProvider>().eventUpcomingSearchList.isNotEmpty
        //       ? RefreshIndicator(
        //           key: context.read<EventHistoryProvider>().upComingRefreshKey,
        //           onRefresh: () => context.read<EventHistoryProvider>().onUpcomingRefresh(showLoader: false),
        //           child: ListView.separated(
        //             shrinkWrap: true,
        //             itemBuilder: (context, index) {
        //               var upComingDetail = context.watch<EventHistoryProvider>().eventUpcomingSearchList[index];
        //               return InkWell(
                        
        //                 onTap: () {
        //                   print("Iam in upcoming events.......................");
        //                   context.read<EventHistoryProvider>().onTapEvent(
        //                       id: context.read<EventHistoryProvider>().eventUpcomingSearchList[index].eId ?? "", eventType: EventType.upcoming, index: index);
        //                 },
        //                 child: EventDetailData(
        //                   eventDetail: upComingDetail,
        //                   type: EventType.upcoming.index,
        //                   onCancel: () {
        //                     context.read<EventHistoryProvider>().onCancel(context.read<EventHistoryProvider>().eventUpcomingSearchList[index], index);
        //                   },
        //                   isForm: "upcoming",
        //                 ),
        //               );
        //             },
        //             separatorBuilder: (context, index) => const Gap(10),
        //             itemCount: context.watch<EventHistoryProvider>().eventUpcomingSearchList.length,
        //             physics: const AlwaysScrollableScrollPhysics(),
        //           ),
        //         )
        //       : Center(
        //           child: Text(
        //             S.of(context).noEventFound,
        //             style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
        //           ),
        //         ),
        // ),
      ],
    );
  }

  postedEventView() {
    return Column(
      children: [
        //if (context.read<EventHistoryProvider>().eventPostedList.isNotEmpty) ...[
        TextFormField(
          controller: context.read<EventHistoryProvider>().postedSearchController,
          textInputAction: TextInputAction.search,
          keyboardType: TextInputType.text,
          onChanged: context.read<EventHistoryProvider>().searchPostedList,
          decoration: InputDecoration(
            hintText: MaterialLocalizations.of(context).searchFieldLabel,
            hintStyle: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: context.colorScheme.surfaceVariant,
            ),
            prefixIcon: IconButton(
              splashRadius: 24,
              onPressed: () {},
              icon: const Icon(Icons.search),
            ),
          ),
        ),
        const Gap(12),
        CustomCheckBoxListTile(
          label: S.of(context).myEvents,
          onChanged: (bool? value) {
            context.read<EventHistoryProvider>().onChangeCheckBox("showOnlyMyPostedEvent", value!);
          },
          value: context.watch<EventHistoryProvider>().showOnlyMyPostedEvent,
        ),
        const Gap(12),
        //],
        Expanded(
            child: context.watch<EventHistoryProvider>().eventPostedSearchList.isNullOrNotEmpty
                ? RefreshIndicator(
                    key: context.read<EventHistoryProvider>().completedRefreshKey,
                    onRefresh: () => context.read<EventHistoryProvider>().onCompletedEventRefresh(showLoader: false),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var postedDetail = context.watch<EventHistoryProvider>().eventPostedSearchList[index];
                        return InkWell(
                          onTap: () {
                            context.read<EventHistoryProvider>().onTapEvent(
                                id: context.read<EventHistoryProvider>().eventPostedSearchList[index].eId ?? "", eventType: EventType.posted, index: index);
                          },
                          child: EventDetailData(
                            eventDetail: postedDetail,
                            type: EventType.posted.index,
                            isForm: "posted",
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(10),
                      itemCount: context.watch<EventHistoryProvider>().eventPostedSearchList.length,
                      physics: const AlwaysScrollableScrollPhysics(),
                    ),
                  )
                : 
               SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: const Center(
                          child: CircularProgressIndicator.adaptive()))),
      ],
    );
  }
}

class AllEventDataView extends StatelessWidget {
  final AllEventData eventDetail;
  final String? type;
  final VoidCallback? onCancel;

  const AllEventDataView({Key? key, required this.eventDetail, this.type, this.onCancel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // String date = DateFormat('dd MMM yyyy').format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    String date = "";
    String time = "";
    if (!eventDetail.isLast) {
      date = DateFormat('dd MMM yyyy').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
      // DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime ?? "")).toString()
      if ((eventDetail.eventDates.first.startUtc ?? "").isNotEmpty) {
        time = getEventLocalTime(eventUtcTime: (eventDetail.eventDates.first.startUtc ?? ""));
      } else {
        time = DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
      }
    }
    return Column(
      children: [
        if (eventDetail.isLast) ...[
          const Gap(12),
          Stack(
            alignment: Alignment.centerRight,
            children: [
              Center(
                child: Text(
                  "the end",
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineLarge?.copyWith(fontSize: 14, color: context.colorScheme.primary),
                ),
              ),
              InkWell(
                onTap: () {
                  context.read<EventHistoryProvider>().onAllRefresh(showLoader: true, isRefreshShow: false);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppColor.lightCard, borderRadius: BorderRadius.circular(100)),
                  child: AppImage.circleAsset(
                    AppImages.refresh,
                    size: 12,
                    color: context.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          // Gap(context.bottomPadding + 12),
        ] else ...[
          Container(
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
                        : (eventDetail.image ?? []).isNotEmpty
                            ? AppImage.network(
                                Singletons.I.environment.config.imageVideo + (eventDetail.image!.first),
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
                              eventDetail.visibility == 0 ? AppImages.iconEarth : AppImages.iconLock,
                              color: context.colorScheme.tertiary,
                              height: 12,
                              width: 12,
                            ),
                            const Gap(4),
                            Expanded(
                              child: Text(
                                eventDetail.title.toString(),
                                maxLines: 1,
                                style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, overflow: TextOverflow.ellipsis),
                              ),
                            ),
                            if (eventDetail.userId == Singletons.I.pref.userData?.id) ...[
                              const Gap(4),
                              InkWell(
                                onTap: () {
                                  context.read<EventHistoryProvider>().onEdit(eventId: eventDetail.eId ?? "");
                                },
                                child: Container(
                                  height: 18,
                                  width: 18,
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(color: context.colorScheme.onPrimary, borderRadius: BorderRadius.circular(100)),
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
                          // "$date at ${DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime ?? "")).toString()}",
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
                          style: context.textTheme.bodyMedium?.copyWith(fontSize: 12, overflow: TextOverflow.ellipsis),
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
                                eventDetail.physicalAddress ?? "",
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelMedium?.copyWith(
                                  letterSpacing: 0,
                                  color: AppColor.primaryDark,
                                  fontSize: 12,
                                ),
                                maxLines: 1,
                              ),
                            ),
                            /*if ((eventDetail.isCancel) == 1) ...[
                            if (eventDetail.userId == (Singletons.I.pref.userData?.id ?? "")) ...[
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
                            ]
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
                                  if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) &&
                                      context.read<EventHistoryProvider>().locationPermission) ...[
                                    Text(
                                      // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                      getKmAwayOnMap(
                                        context,
                                        latitude: (eventDetail.location?.coordinates.last ?? 0),
                                        longitude: (eventDetail.location?.coordinates.first ?? 0),
                                      ),
                                      textAlign: TextAlign.start,
                                      style: context.textTheme.labelMedium?.copyWith(color: AppColor.primaryDark, fontSize: 12),
                                    ),
                                  ] else ...[
                                    Text(
                                      S.of(context).noLocationAvailable,
                                      textAlign: TextAlign.start,
                                      style: context.textTheme.labelMedium?.copyWith(color: AppColor.primaryDark),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (eventDetail.isCancel == 1) ...[
                          const Gap(8),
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
                        ],
                        if (!isEventExpire(eventDetail.endDateTime, endUtcDateTime: (eventDetail.eventDates.last.endUtc ?? "")) &&
                            (eventDetail.isCancel) == 0) ...[
                          const Gap(8),
                          Row(
                            children: [
                              if (eventDetail.userId == Singletons.I.pref.userData?.id ||
                                  eventDetail.invitedStatus == EventActionStatus.youInterestedForEvent.value ||
                                  eventDetail.invitedStatus == EventActionStatus.youRsvpMemberForEvent.value ||
                                  eventDetail.invitedStatus == EventActionStatus.eventRejected.value ||
                                  eventDetail.invitedStatus == EventActionStatus.eventAccepted.value) ...[
                                getInterestedView(context, eventDetail),
                                if (eventDetail.visibility == 0) ...[
                                  getRsvpView(context, eventDetail),
                                ],
                              ] else if (eventDetail.invitedStatus == EventActionStatus.acceptOrRejectRequest.value) ...[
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
          ),
          if (eventDetail.isLoading) ...[
            const Gap(12),
            Center(
                child: Text(
              "loading....",
              style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
            )),
            const Gap(12),
          ],
        ],
      ],
    );
  }

  Widget getInterestedView(BuildContext context, AllEventData data) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            onButtonClick(context, data, from: EventActionStatus.youInterestedForEvent.value);
          },
          child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.interested),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration:  BoxDecoration(
              color: fromHex(data.colorCode ?? ""),
              borderRadius:const BorderRadius.all(Radius.circular(8)),
            ),
            child: const Center(
              child: AppImage.asset(
                AppImages.interested,
                fit: BoxFit.cover,
                height: 16,
                color: AppColor.lightCard,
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

  Widget getRsvpView(BuildContext context, AllEventData data) {
    return Row(
      children: [
        const Gap(6),
        InkWell(
          onTap: () {
            onButtonClick(context, data, from: EventActionStatus.youRsvpMemberForEvent.value);
          },
          child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration:  BoxDecoration(
              color: fromHex(data.colorCode ?? ""),
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: const Center(
              child: AppImage.asset(
                AppImages.rsvp,
                fit: BoxFit.cover,
                height: 16,
                color: AppColor.lightCard,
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

  Widget getAcceptButton(BuildContext context, AllEventData data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, eventDetail, from: EventActionStatus.eventAccepted.value);
      },
      child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration:  BoxDecoration(
            color: fromHex(data.colorCode ?? ""),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(
              AppImages.rsvp,
              fit: BoxFit.cover,
              height: 16,
              color: AppColor.lightCard,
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

  getRejectButton(BuildContext context, AllEventData data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, data, from: EventActionStatus.eventRejected.value);
      },
      child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.btnCloseRed),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: BoxDecoration(
            color: fromHex(data.colorCode ?? ""),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(
            AppImages.btnCloseRed,
            fit: BoxFit.cover,
            height: 16,
            color: AppColor.lightCard,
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

  void onButtonClick(BuildContext context, AllEventData data, {required int from}) {
    if (eventDetail.userId == Singletons.I.pref.userData?.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("this is your event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.eventRejected.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you already declined this event \nfor more details click on event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.eventAccepted.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you already accepted event invitation")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you have already rsvp’d for this event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.youInterestedForEvent.value) {
      if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<EventHistoryProvider>().interestedToRsvp(
              eventDetail.eId ?? "",
              status: EventActionStatus.youRsvpMemberForEvent.value,
              isFrom: "all",
              rsvpDate: eventDetail.rsvpDate ?? "",
            );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("you are interested in this event")),
        );
      }
    } else {
      if (from == EventActionStatus.youInterestedForEvent.value) {
        context.read<EventHistoryProvider>().interestedOrRsvpEvent(eventDetail.eId ?? "", status: EventActionStatus.youInterestedForEvent.value, isFrom: "all");
      } else if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<EventHistoryProvider>().interestedOrRsvpEvent(eventDetail.eId ?? "",
            status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: "all", rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventAccepted.value) {
        context.read<EventHistoryProvider>().acceptEventRequest(eventDetail.invitedUserId ?? "",
            eventId: eventDetail.eId ?? "", status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: "all", rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventRejected.value) {
        context.read<EventHistoryProvider>().rejectDialog(eventDetail.invitedUserId ?? "", status: EventActionStatus.eventRejected.value, isFrom: "all");
      }
    }
  }
}

class EventDetailData extends StatelessWidget {
  final EventModel eventDetail;
  final int type;
  final VoidCallback? onCancel;
  final String isForm;

  const EventDetailData({Key? key, required this.eventDetail, required this.type, this.onCancel, required this.isForm}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // String date = DateFormat('dd MMM yyyy').format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    String date = DateFormat('dd MMM yyyy').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
    String time = "";
    if ((eventDetail.eventDates.first.startUtc ?? "").isNotEmpty) {
      time = getEventLocalTime(eventUtcTime: (eventDetail.eventDates.first.startUtc ?? ""));
    } else {
      time = DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
    }

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColor.lightGray,
            ),
            borderRadius: BorderRadius.circular(10),
            color:
                (eventDetail.colorCode ?? "").isNotEmpty ? fromHex(eventDetail.colorCode ?? "").withOpacity(0.5) : context.colorScheme.primary.withOpacity(0.5),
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
                      : (eventDetail.image ?? []).isNotEmpty
                          ? AppImage.network(
                              Singletons.I.environment.config.imageVideo + (eventDetail.image!.first),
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
                            eventDetail.visibility == 0 ? AppImages.iconEarth : AppImages.iconLock,
                            color: context.colorScheme.tertiary,
                            height: 12,
                            width: 12,
                          ),
                          const Gap(4),
                          Expanded(
                            child: Text(
                              eventDetail.title.toString(),
                              maxLines: 1,
                              style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, overflow: TextOverflow.ellipsis),
                            ),
                          ),
                          if (eventDetail.userId == Singletons.I.pref.userData?.id && type == EventType.upcoming.index) ...[
                            const Gap(4),
                            InkWell(
                              onTap: () {
                                context.read<EventHistoryProvider>().onEdit(eventDetail: eventDetail);
                              },
                              child: Container(
                                height: 18,
                                width: 18,
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(color: context.colorScheme.onPrimary, borderRadius: BorderRadius.circular(100)),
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
                        // "$date at ${DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime ?? "")).toString()}",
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
                        style: context.textTheme.bodyMedium?.copyWith(fontSize: 12, overflow: TextOverflow.ellipsis),
                      ),
                      const Gap(5),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if ((eventDetail.addresses ?? []).isNotEmpty) ...[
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
                          ],
                          /*if (eventDetail.isCancle == 1) ...[
                            if (eventDetail.userId == (Singletons.I.pref.userData?.id ?? "")) ...[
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
                            ]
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
                                if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) &&
                                    context.read<EventHistoryProvider>().locationPermission) ...[
                                  Text(
                                    // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                    getKmAwayOnMap(
                                      context,
                                      latitude: (eventDetail.addresses.first.location?.coordinates.last ?? 0),
                                      longitude: (eventDetail.addresses.first.location?.coordinates.first ?? 0),
                                    ),
                                    textAlign: TextAlign.start,
                                    style: context.textTheme.labelMedium?.copyWith(color: AppColor.primaryDark, fontSize: 12),
                                  ),
                                ] else ...[
                                  Text(
                                    S.of(context).noLocationAvailable,
                                    textAlign: TextAlign.start,
                                    style: context.textTheme.labelMedium?.copyWith(color: AppColor.primaryDark),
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
                      ],
                      if (!isEventExpire(eventDetail.endDateTime, endUtcDateTime: (eventDetail.eventDates.last.endUtc ?? "")) &&
                          (eventDetail.isCancle) == 0 &&
                          type != EventType.posted.index &&
                          type != EventType.profile.index) ...[
                        const Gap(8),
                        Row(
                          children: [
                            if (eventDetail.userId == Singletons.I.pref.userData?.id ||
                                eventDetail.invitedStatus == EventActionStatus.youInterestedForEvent.value ||
                                eventDetail.invitedStatus == EventActionStatus.youRsvpMemberForEvent.value ||
                                eventDetail.invitedStatus == EventActionStatus.eventRejected.value ||
                                eventDetail.invitedStatus == EventActionStatus.eventAccepted.value) ...[
                              getInterestedView(context, eventDetail),
                              if (eventDetail.visibility == 0) ...[
                                getRsvpView(context, eventDetail),
                              ],
                            ] else if (eventDetail.invitedStatus == EventActionStatus.acceptOrRejectRequest.value) ...[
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
                      /*Text(
                        "$date at ${DateFormat('h:mm a').format(DateFormat("HH:mm:ss").parse(eventDetail.time ?? "")).toString()} ($dayName)",
                        style: context.textTheme.headlineLarge?.copyWith(
                          color: context.colorScheme.onSurface,
                          letterSpacing: 0,
                          fontSize: 14,
                        ),
                      ),
                      const Gap(5),
                      Text(
                        eventDetail.title.toString(),
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontSize: 18,
                        ),
                      ),
                      const Gap(5),
                      Row(
                        children: [
                          Text(S.of(context).labelTrustLevel, style: context.textTheme.bodyMedium),
                          const Gap(4),
                          RatingBarIndicator(
                            itemBuilder: (context, index) => const AppImage.asset(
                              AppImages.fullRating,
                              height: 15,
                              width: 15,
                            ),
                            itemCount: 5,
                            rating: eventDetail.averageTrust?.toDouble() ?? 0.0,
                            itemSize: 15,
                            itemPadding: const EdgeInsets.symmetric(horizontal: 2),
                            unratedColor: AppColor.grey,
                          )
                        ],
                      ),
                      const Gap(5),
                      Text(
                        eventDetail.userName.toString(),
                        style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surfaceVariant),
                      ),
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
                            child: Text(
                              eventDetail.addresses.first.physicalAddress ?? "",
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelMedium?.copyWith(
                                letterSpacing: 0,
                                color: AppColor.primaryDark,
                                fontSize: 14,
                              ),
                              maxLines: 1,
                            ),
                          ),
                          if (eventDetail.isCancle == 1) ...[
                            if (eventDetail.userId == Singletons.I.pref.userData?.id) ...[
                              Text(
                                S.of(context).cancelled,
                                textAlign: TextAlign.right,
                                style: context.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FontStyle.italic,
                                  color: context.colorScheme.error,
                                ),
                              )
                            ]
                          ],
                        ],
                      )*/
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (eventDetail.isLoading) ...[
          const Gap(12),
          Center(
              child: Text(
            "loading....",
            style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
          )),
          const Gap(80),
        ],
      ],
    );
  }

  Widget getInterestedView(BuildContext context, EventModel data) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            onButtonClick(context, data, from: EventActionStatus.youInterestedForEvent.value);
          },
          child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.interested),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration: BoxDecoration(
              color: (eventDetail.colorCode ?? "").isNotEmpty ? fromHex(data.colorCode ?? "") : AppColor.lightCard,
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: const Center(
              child: AppImage.asset(
                AppImages.interested,
                fit: BoxFit.cover,
                height: 16,
                color: AppColor.lightCard,
              ),
            ),
          )*/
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
            onButtonClick(context, data, from: EventActionStatus.youRsvpMemberForEvent.value);
          },
          child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
          /*Container(
            margin: const EdgeInsets.only(top: 4, right: 8),
            height: 26,
            width: 26,
            decoration: BoxDecoration(
              color: fromHex(data.colorCode ?? ""),
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: const Center(
              child: AppImage.asset(
                AppImages.rsvp,
                fit: BoxFit.cover,
                height: 16,
                color: AppColor.lightCard,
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

  Widget getAcceptButton(BuildContext context, EventModel data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, eventDetail, from: EventActionStatus.eventAccepted.value);
      },
      child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.rsvp),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration:  BoxDecoration(
            color: fromHex(data.colorCode ?? ""),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(
              AppImages.rsvp,
              fit: BoxFit.cover,
              height: 16,
              color: AppColor.lightCard,
            ),
          ),
        ),*/
    );
  }

  getRejectButton(BuildContext context, EventModel data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, data, from: EventActionStatus.eventRejected.value);
      },
      child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.btnCloseRed),
      /*Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: BoxDecoration(
            color: fromHex(data.colorCode ?? ""),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(
              AppImages.btnCloseRed,
              fit: BoxFit.cover,
              height: 16,
              color: AppColor.lightCard,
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

  void onButtonClick(BuildContext context, EventModel eventDetail, {required int from}) {
    Log.debug("ClickedFrom: $from");
    if (eventDetail.userId == Singletons.I.pref.userData?.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("this is your event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.eventRejected.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you already declined this event \nfor more details click on event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.eventAccepted.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you already accepted event invitation")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("you have already rsvp’d for this event")),
      );
    } else if (eventDetail.invitedStatus == EventActionStatus.youInterestedForEvent.value) {
      if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<EventHistoryProvider>().interestedToRsvp(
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
        context
            .read<EventHistoryProvider>()
            .interestedOrRsvpEvent(eventDetail.eId ?? "", status: EventActionStatus.youInterestedForEvent.value, isFrom: isForm);
      } else if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context.read<EventHistoryProvider>().interestedOrRsvpEvent(eventDetail.eId ?? "",
            status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: isForm, rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventAccepted.value) {
        context.read<EventHistoryProvider>().acceptEventRequest(eventDetail.invitedUserId,
            eventId: eventDetail.eId ?? "", status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: isForm, rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventRejected.value) {
        context.read<EventHistoryProvider>().rejectDialog(eventDetail.invitedUserId, status: EventActionStatus.eventRejected.value, isFrom: isForm);
      }
    }
  }
}

class EventView extends StatefulWidget {
  final List<AllEventData> eventList;
  final ScrollController scrollController;

  const EventView({Key? key, required this.eventList, required this.scrollController}) : super(key: key);

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  @override
  Widget build(BuildContext context) {
    return context.watch<EventHistoryProvider>().eventList.isNotEmpty
        ? RefreshIndicator(
            key: context.read<EventHistoryProvider>().allRefreshKey,
            onRefresh: () => context.read<EventHistoryProvider>().onAllRefresh(showLoader: false),
            child: ListView.separated(
              itemBuilder: (BuildContext context, int index) {
                var upComingDetail = context.watch<EventHistoryProvider>().eventList[index];
               // inspect(upComingDetail);
                print("PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP");
              
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: InkWell(
                    onTap: () {
                      context
                          .read<EventHistoryProvider>()
                          .onTapEvent(id: context.read<EventHistoryProvider>().eventList[index].eId ?? "", eventType: EventType.upcoming, index: index);
                    },
                    child: AllEventDataView(
                      eventDetail: upComingDetail,
                      onCancel: () {
                        //context.read<EventHistoryProvider>().onCancel(context.read<EventHistoryProvider>().eventFilterList[index], index);
                      },
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const Gap(0),
              itemCount: context.watch<EventHistoryProvider>().eventList.length,
            ),
            /*InViewNotifierList(
              itemCount: context.watch<EventHistoryProvider>().eventList.length,
              scrollDirection: Axis.vertical,
               physics: BouncingScrollPhysics(),
              controller: widget.scrollController,
              initialInViewIds: const ['0'],
              padding: EdgeInsets.only(bottom: context.bottomPadding + 16),
              isInViewPortCondition: (double deltaTop, double deltaBottom, double viewPortDimension) {
                return deltaTop < (0.5 * viewPortDimension) && deltaBottom > (0.5 * viewPortDimension);
              },
              builder: (context, index) {
                var upComingDetail = context.watch<EventHistoryProvider>().eventList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: InkWell(
                    onTap: () {
                      context
                          .read<EventHistoryProvider>()
                          .onTapEvent(id: context.read<EventHistoryProvider>().eventList[index].eId ?? "", eventType: EventType.upcoming, index: index);
                    },
                    child: AllEventDataView(
                      eventDetail: upComingDetail,
                      onCancel: () {
                        //context.read<EventHistoryProvider>().onCancel(context.read<EventHistoryProvider>().eventFilterList[index], index);
                      },
                    ),
                  ),
                );
              },
            ),*/
          )
            : SizedBox(
                          height: MediaQuery.of(context).size.height * 0.5,
                          child: const Center(
                              child: CircularProgressIndicator.adaptive()));
        // : Center(
        //     child: Container(
        //       margin: const EdgeInsets.only(bottom: 100),
        //       child: Text(
        //         context.read<EventHistoryProvider>().isAllEventNoFound ? S.of(context).noEventFound : "loading events...",
        //         style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
        //       ),
        //     ),
        //   );
  }
}

class UpComingPostedEventView extends StatefulWidget {
  final List<EventModel> eventList;
  final ScrollController scrollController;

  const UpComingPostedEventView({Key? key, required this.eventList, required this.scrollController}) : super(key: key);

  @override
  State<UpComingPostedEventView> createState() => _UpComingPostedEventViewState();
}

class _UpComingPostedEventViewState extends State<UpComingPostedEventView> {
  @override
  Widget build(BuildContext context) {
    print("eventlisttttttttttttttttttttttttttttttttttttttttt");
    print(widget.eventList.length);
    return Column(
      children: [
        Expanded(
          child: widget.eventList.isNotEmpty
              ? InViewNotifierList(
                  itemCount: widget.eventList.length,
                  scrollDirection: Axis.vertical,
                  controller: widget.scrollController,
                  initialInViewIds: const ['0'],
                  padding: const EdgeInsets.only(bottom: 16),
                  isInViewPortCondition: (double deltaTop, double deltaBottom, double viewPortDimension) {
                    return deltaTop < (0.5 * viewPortDimension) && deltaBottom > (0.5 * viewPortDimension);
                  },
                  builder: (context, index) {
                    var upComingDetail = widget.eventList[index];
                    print("DMLASMFKLMASKLMASFKLASMFKLASFKLSAF");
                    inspect(upComingDetail);
                    return InkWell(
                      onTap: () {
                        print("I am in upcoming eventssssssssss");
                        context
                            .read<EventHistoryProvider>()
                            .onTapEvent(id: context.read<EventHistoryProvider>().eventList[index].eId ?? "", eventType: EventType.upcoming, index: index);
                      },
                      child: EventDetailData(
                        eventDetail: upComingDetail,
                        type: EventType.upcoming.index,
                        onCancel: () {
                          context.read<EventHistoryProvider>().onCancel(context.read<EventHistoryProvider>().eventUpcomingSearchList[index], index);
                        },
                        isForm: "upcoming",
                      ),
                    );
                  },
                )
              : Center(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 100),
                    child: Text(
                      S.of(context).noEventFound,
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
