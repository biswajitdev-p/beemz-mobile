import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/invite_people/invite_people_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'event_create_cancel_provider.dart';

class EventCreateCancelView extends StatefulWidget {
  const EventCreateCancelView({Key? key}) : super(key: key);

  static const String routeName = "/event_create_cancel_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as SuccessArgument;
    return ChangeNotifierProvider(
      create: (context) => EventCreateCancelProvider(context, args),
      child: const EventCreateCancelView(),
    );
  }

  @override
  State<EventCreateCancelView> createState() => _EventCreateCancelViewState();
}

class _EventCreateCancelViewState extends State<EventCreateCancelView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushReplacementNamed(MainView.routeName);
        return true;
      },
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppImage.squareAsset(
              AppImages.successImage,
              size: 160,
              fit: BoxFit.cover,
            ),
            const Gap(30),
            Text(
              context.watch<EventCreateCancelProvider>().successArgument.isBack
                  ? context.watch<EventCreateCancelProvider>().successArgument.isUpdated
                      ? "event updated"
                      : S.of(context).eventCreated
                  : S.of(context).eventCancelled,
              style: context.textTheme.headlineMedium,
            ),
            const Gap(12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: Text(
                context.watch<EventCreateCancelProvider>().successArgument.isBack
                    ? context.watch<EventCreateCancelProvider>().successArgument.isUpdated
                        ? context.watch<EventCreateCancelProvider>().getUpdateEventText()
                        // ? "your event on ${context.watch<EventCreateCancelProvider>().successArgument.date} at ${context.watch<EventCreateCancelProvider>().successArgument.time} on ${DateFormat("dd MMMM").format(DateTime.now())} is updated successfully"
                        : context.watch<EventCreateCancelProvider>().getCreateEventText()
                        // : "your event on ${context.watch<EventCreateCancelProvider>().successArgument.date} at ${context.watch<EventCreateCancelProvider>().successArgument.time} on ${DateFormat("dd MMMM").format(DateTime.now())} is created successfully"
                    : "your event on ${context.watch<EventCreateCancelProvider>().successArgument.date} at ${context.watch<EventCreateCancelProvider>().successArgument.time} on ${DateFormat("dd MMMM").format(DateTime.now())} is cancelled successfully",
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium?.copyWith(
                  fontSize: 14,
                  color: AppColor.primaryDark,
                  letterSpacing: 0.5,
                  height: 1.5,
                ),
              ),
            ),
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: context.watch<EventCreateCancelProvider>().successArgument.isBack
                  ? Row(
                      children: [
                        context.watch<EventCreateCancelProvider>().successArgument.visible == 0
                            ? Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    context.read<EventCreateCancelProvider>().onTapInvitePeople();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColor.lightCard,
                                    elevation: 0,
                                  ),
                                  child: FittedBox(
                                    child: Text(
                                      S.of(context).invitePeople,
                                      style: context.textTheme.headlineLarge?.copyWith(
                                        fontSize: 16,
                                        color: context.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                        const Gap(16),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigator.of(context).pushNamedAndRemoveUntil(MainView.routeName, (route) => false);
                              Navigator.of(context).popAndPushNamed(EventDetailView.routeName,arguments: EventArgument(
                                id: context.read<EventCreateCancelProvider>().successArgument.eventId,
                              ));
                            },
                            child: Text(
                              S.of(context).events,
                              style: context.textTheme.headlineLarge?.copyWith(
                                fontSize: 16,
                                color: context.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        )
                      ],
                    )
                  : ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        S.of(context).events,
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontSize: 16,
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
