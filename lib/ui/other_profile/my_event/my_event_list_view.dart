import 'dart:async';
import 'dart:convert';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'my_event_list_provider.dart';

class MyEventListView extends StatefulWidget {
  const MyEventListView({Key? key}) : super(key: key);

  static const String routeName = "my_event_list_view";

  static Widget builder(BuildContext context) {
    var args = context.args as EventDataArguments;
    return ChangeNotifierProvider(
      create: (context) => MyEventListProvider(context, eventDataArguments: args),
      child: const MyEventListView(),
    );
  }

  @override
  State<MyEventListView> createState() => _MyEventListViewState();
}

class _MyEventListViewState extends State<MyEventListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          context.watch<MyEventListProvider>().eventDataArguments.userId == Singletons.I.pref.userData?.id
              ? S.of(context).myEvents
              : "${context.watch<MyEventListProvider>().eventDataArguments.userName}'s events",
        ),
      ),
      body: ListView.separated(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.all(12),
          itemBuilder: (context, index) {
            var data = context.read<MyEventListProvider>().eventList[index];
            return InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(EventDetailView.routeName, arguments: EventArgument(id: data.eId ?? ""));
              },
              child: MyEventDetailsView(
                eventDetail: data,
                type: EventType.profile.index,
                onCancel: () {
                  // context.read<MyEventListProvider>().onCancel(context.read<MyEventListProvider>().eventUpcomingList[index], index);
                },
                isForm: "",
              ),
            );
          },
          separatorBuilder: (context, index) => const Gap(12),
          itemCount: context.watch<MyEventListProvider>().eventList.length),
    );
  }
}

class MyEventDetailsView extends StatelessWidget {
  final EventModel eventDetail;
  final int type;
  final VoidCallback? onCancel;
  final String isForm;

  const MyEventDetailsView({Key? key, required this.eventDetail, required this.type, this.onCancel, required this.isForm})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    String eventDateFormat = "yyyy-MM-dd HH:mm:ss";
    // String dayName = DateFormat('EEEE').format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    String date = DateFormat('dd MMM yyyy').format(DateFormat(eventDateFormat).parse(eventDetail.startDateTime ?? ""));
    String time = "";
    if ((eventDetail.eventDates.first.startUtc ?? "").isNotEmpty) {
      time = getEventLocalTime(eventUtcTime:(eventDetail.eventDates.first.startUtc ?? ""));
    } else {
      time = DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss").parse(eventDetail.startDateTime));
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
              child: (eventDetail.video ?? []).isNotEmpty?Stack(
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
              ):(eventDetail.image ?? []).isNotEmpty?AppImage.network(
                Singletons.I.environment.config.imageVideo + (eventDetail.image!.first),
                radius: 8,
                fit: BoxFit.cover,
                placeHolder: AppImages.eventPlaceholder,
              ):const AppImage.asset(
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
                          style: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 12,
                            overflow: TextOverflow.ellipsis
                          ),
                        ),
                      ),
                      if (eventDetail.userId == Singletons.I.pref.userData?.id) ...[
                        const Gap(4),
                        InkWell(
                          onTap: () {
                            context.read<MyEventListProvider>().onEdit(eventDetail:eventDetail);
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
                            if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false)) ...[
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
                  if (!isEventExpire(eventDetail.endDateTime, endUtcDateTime: (eventDetail.eventDates.last.endUtc ?? ""))&&(eventDetail.isCancle) == 0) ...[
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
    );
  }

  getRejectButton(BuildContext context, EventModel data) {
    return InkWell(
      onTap: () {
        onButtonClick(context, data, from: EventActionStatus.eventRejected.value);
      },
      child: commonEventButton(context, colorCode: eventDetail.colorCode ?? "", icon: AppImages.btnCloseRed),
    );
  }

  void onButtonClick(BuildContext context, EventModel eventDetail, {required int from}) {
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
        context
            .read<MyEventListProvider>()
            .interestedToRsvp(eventDetail.eId ?? "", status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: isForm,rsvpDate: eventDetail.rsvpDate ?? "",);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("you are interested in this event")),
        );
      }
    } else {
      if (from == EventActionStatus.youInterestedForEvent.value) {
        context
            .read<MyEventListProvider>()
            .interestedOrRsvpEvent(eventDetail.eId ?? "", status: EventActionStatus.youInterestedForEvent.value, isFrom: isForm);
      } else if (from == EventActionStatus.youRsvpMemberForEvent.value) {
        context
            .read<MyEventListProvider>()
            .interestedOrRsvpEvent(eventDetail.eId ?? "", status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: isForm);
      } else if (from == EventActionStatus.eventAccepted.value) {
        context
            .read<MyEventListProvider>()
            .acceptEventRequest(eventDetail.invitedUserId, eventId:eventDetail.eId ?? "",status: EventActionStatus.youRsvpMemberForEvent.value, isFrom: isForm,rsvpDate: eventDetail.rsvpDate ?? "");
      } else if (from == EventActionStatus.eventRejected.value) {
        context
            .read<MyEventListProvider>()
            .rejectDialog(eventDetail.invitedUserId, status: EventActionStatus.eventRejected.value, isFrom: isForm);
      }
    }
  }
}
