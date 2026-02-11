import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'event_request_provider.dart';

class EventRequestView extends StatefulWidget {
  const EventRequestView({Key? key}) : super(key: key);

  static const String routeName = "event_request_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EventRequestProvider(context),
      child: const EventRequestView(),
    );
  }

  @override
  State<EventRequestView> createState() => _EventRequestViewState();
}

class _EventRequestViewState extends State<EventRequestView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: const Text("event requests"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 22, end: 22, top: 16, bottom: 4),
            child: TextField(
              controller: context.read<EventRequestProvider>().searchController,
              onChanged: context.read<EventRequestProvider>().searchData,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: S.of(context).hintSearch,
                contentPadding: EdgeInsetsDirectional.zero,
                prefixIcon: const AppImage.asset(
                  AppImages.search,
                  height: 2,
                  width: 2,
                ),
              ),
            ),
          ),
          Expanded(
            child: context.watch<EventRequestProvider>().eventUserRequestSearchData.isNotEmpty
                ? ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var eventRequestData = context.read<EventRequestProvider>().eventUserRequestSearchData[index];
                      // Log.debug("image = ${eventRequestData.eventImage}");
                      return ListTile(
                        horizontalTitleGap: 12,
                        onTap: () {
                          context.read<EventRequestProvider>().onEventDetail(eventId: eventRequestData.eventId ?? "");
                        },
                        leading: AppImage.circleNetwork(
                          eventRequestData.permissions?.visibility.picture ?? true
                              ? eventRequestData.eventImage.isNullOrNotEmpty
                                  ? Singletons.I.environment.config.imageVideo + (eventRequestData.eventImage?.first ?? "")
                                  : eventRequestData.eventVideo.isNullOrNotEmpty
                                      ? Singletons.I.environment.config.videoThumbNail + (eventRequestData.eventVideo?.first.thumbnail ?? "")
                                      : Singletons.I.environment.config.imageUrl + (eventRequestData.image ?? "")
                              : "",
                          size: 46,
                          placeHolder: AppImages.placeholderSquare,
                        ),
                        title: Text(
                          eventRequestData.eventTitle ?? "",
                          style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                        ),
                        subtitle: Text(
                          "@${eventRequestData.userName ?? eventRequestData.fullName ?? ""}",
                          style: context.textTheme.bodyMedium
                              ?.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            InkWell(
                              onTap: () {
                                context.read<EventRequestProvider>().acceptEventRequest(
                                      id: eventRequestData.id ?? "",
                                    );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary, border: Border.all(color: context.colorScheme.primary), borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnAccept,
                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                ),
                              ),
                            ),
                            const Gap(8),
                            InkWell(
                              onTap: () {
                                context.read<EventRequestProvider>().rejectEventDialog(id: eventRequestData.id ?? "");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary.withOpacity(0.1),
                                    border: Border.all(color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnReject,
                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Gap(0),
                    itemCount: context.watch<EventRequestProvider>().eventUserRequestSearchData.length,
                  )
                : Center(
                    child: Text(
                      "no event request found",
                      style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
