import 'dart:ui' as ui;

import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/event_filter/event_filter_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_history_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'event_provider.dart';

class EventView extends StatefulWidget {
  const EventView({Key? key}) : super(key: key);

  static const String routeName = "event_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EventProvider(context),
      child: const EventView(),
    );
  }

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  @override
  Widget build(BuildContext context) {
    var read = context.read<EventProvider>();
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.colorScheme.onPrimary,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                  blurRadius: 2,
                ),
              ],
            ),
            clipBehavior: Clip.hardEdge,
            margin: EdgeInsetsDirectional.only(start: 16, end: 16, top: context.topPadding + 12),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                padding: const EdgeInsetsDirectional.all(18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                            onTap: () {
                              context.read<EventProvider>().openProfile();
                            },
                            child: const AppImage.asset(AppImages.drawerMenu)),
                        const Gap(18),
                        Text(
                          S.of(context).titleMenu,
                          style: context.textTheme.displayLarge,
                        ),
                        const Spacer(),
                        /*InkWell(
                          onTap: () {
                            // context.read<HomePageProvider>().onTapSearchPeople();
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            elevation: 5,
                            borderOnForeground: false,
                            child: Container(
                              height: 44,
                              width: 44,
                              color: context.colorScheme.onPrimary,
                              child: const AppImage.asset(
                                AppImages.searchUser,
                                color: AppColor.black,
                              ),
                            ),
                          ),
                        )*/
                      ],
                    ),
                    const Gap(24),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: read.searchController,
                            textInputAction: TextInputAction.search,
                            // onChanged: read.onChanged,
                            // onSubmitted: read.onSubmitted,
                            decoration: InputDecoration(
                                hintText: S.of(context).hintSearchAndConnectWithTrust,
                                prefixIcon: const AppImage.asset(
                                  AppImages.search,
                                  height: 2,
                                  width: 2,
                                )),
                          ),
                        ),
                        const Gap(8),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(EventHistoryView.routeName);
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            elevation: 5,
                            borderOnForeground: false,
                            child:
                                Container(height: 44, width: 44, color: context.colorScheme.onPrimary, child: const AppImage.asset(AppImages.list)),
                          ),
                        ),
                        const Gap(8),
                        InkWell(
                          onTap: () {
                            context.read<EventProvider>().onTapFilter();
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            elevation: 5,
                            borderOnForeground: false,
                            child: Container(
                              height: 44,
                              width: 44,
                              color: context.colorScheme.onPrimary,
                              child: Stack(
                                children: [
                                  const Align(
                                    alignment: Alignment.center,
                                    child: AppImage.asset(AppImages.filter),
                                  ),
                                  if (read.isFilterApply) ...[
                                    Positioned(
                                      top: 10,
                                      right: 8,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100),
                                        child: Container(
                                          padding: const EdgeInsetsDirectional.all(4),
                                          color: context.colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          const Gap(20),
          Expanded(
            child: context.watch<EventProvider>().eventList.isNullOrNotEmpty
                ? ListView.separated(
                    padding: EdgeInsets.only(bottom: 8 + context.mediaQueryPadding.bottom, right: 24, left: 24),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var event = context.read<EventProvider>().eventList[index];
                      return InkWell(
                        onTap: () {
                          // Navigator.of(context).pushNamed(CreateEventView.routeName);
                       //   Navigator.of(context).pushNamed(EventDetailView.routeName, arguments: EventArgument(type: 'user-event', id: event.sId));
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: context.colorScheme.outline),
                          ),
                          elevation: 5,
                          child: Container(
                            padding: const EdgeInsetsDirectional.all(16),
                            decoration: ShapeDecoration(
                              color: context.colorScheme.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: context.colorScheme.outline),
                              ),
                            ),
                            child: Row(
                              children: [
                                AppImage.squareNetwork(
                                  Singletons.I.environment.config.imageUrl + (event.image[0] ?? ""),
                                  fit: BoxFit.cover,
                                  radius: 10,
                                  size: 80,
                                ),
                                const Gap(10),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "${context.watch<EventProvider>().date} at ${event.startTime}",
                                        style: context.textTheme.titleMedium?.copyWith(fontSize: 12, color: context.colorScheme.primary),
                                      ),
                                      const Gap(5),
                                      Text(
                                        "${event.name}",
                                        style: context.textTheme.titleMedium?.copyWith(
                                          fontSize: 18,
                                        ),
                                      ),
                                      const Gap(5),
                                      Text(
                                        "${event.userName}",
                                        style: context.textTheme.titleMedium?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                                      ),
                                      const Gap(5),
                                      event.address != null
                                          ? Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const AppImage.asset(AppImages.locationBlack),
                                                Flexible(
                                                  child: Text(
                                                    event.address ?? "",
                                                    style: context.textTheme.titleMedium?.copyWith(
                                                      fontSize: 12,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : const SizedBox.shrink()
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const Gap(20);
                    },
                    itemCount: context.watch<EventProvider>().eventList.length)
                : Center(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 100),
                      child: Text(
                        S.of(context).noDataFound,
                        style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
          )
        ],
      ),
    );
  }
}
