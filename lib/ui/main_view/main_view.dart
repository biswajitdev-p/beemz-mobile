import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:background_downloader/background_downloader.dart' as background_downloader;
import 'package:beemz/app/app.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/main.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/business_employee_availability/business_employee_availability_view.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/inbox_list_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/chat/open_share_media_view.dart';
import 'package:beemz/ui/chat/send_local_share_view.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/parent_guardian_request/parent_guardian_request_view.dart';
import 'package:beemz/ui/contact/reference_request/reference_request_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/employee_availability/assign_business_employee_view.dart';
import 'package:beemz/ui/employee_leaves/employee_leaves_view.dart';
import 'package:beemz/ui/employee_request/employee_request_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_history_view.dart';
import 'package:beemz/ui/feed/comment_view/comment_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/feed/other_post/other_post_view.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/profile/trust_setting/trust_setting_view.dart';
import 'package:beemz/ui/ride_share/registration_screens/RideSelection.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:drift/drift.dart' as drift;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_badge/flutter_app_badge.dart';
import 'package:flutter_flushbar/flutter_flushbar.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    as flutter_local_notifications;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:permission_manager/permission_manager.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';

part 'main_provider.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  static const String routeName = "main_view";

  static Widget builder(BuildContext context) {
    var args = context.args as DeepLinkData?;

    return ChangeNotifierProvider(
      create: (context) => MainProvider(context, deepLinkData: args),
      child: const MainView(),
    );
  }

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  @override
  void initState() {
    context.read<NotificationCountProvider>().startListening();
    Provider.of<AppProvider>(context, listen: false).isChatSyncing.value = true;
    super.initState();
  }

  @override
  void deactivate() {
    context.read<NotificationCountProvider>().stopListening();
    Provider.of<AppProvider>(context, listen: false).isChatSyncing.value = false;
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      body:
          //  Placeholder(),
          Selector<MainProvider, int>(
        selector: (context, provider) => provider.selectedIndex,
        builder: (context, selectedIndex, child) {
          context.read<MainProvider>().getLoginUserProfile();
          debugPrint('onTap---------------------------------------->>>> ');
          switch (selectedIndex) {
            case 0:
              return const Builder(builder: HomePageView.builder);
            // return const FirstRoute();
            case 1:
              /*return Center(
                child: Text(S.of(context).thisFeaturesIsNotAvailable, style: context.textTheme.labelMedium?.copyWith(fontSize: 14)),
              );*/
              return const Builder(builder: FeedView.builder);
            case 2:
              //context.read<MainProvider>().syncGroups();

              return const Builder(builder: InboxListView.builder);
            case 3:
              return const Builder(builder: EventHistoryView.builder);
            case 4:
               return const RideSelection();
             // return const FirstRoute();

            // Center(
            //   child: Text(S.of(context).thisFeaturesIsNotAvailable,
            //       style:
            //           context.textTheme.labelMedium?.copyWith(fontSize: 14)),
            // );
            default:
              return const SizedBox.shrink();
          }
        },
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      bottomNavigationBar: Material(
        color: context.colorScheme.onBackground.withOpacity(0.05),
        clipBehavior: Clip.hardEdge,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: SafeArea(
            child: SizedBox(
              height: 72,
              child: Row(
                children: [
                  Expanded(
                    child: BottomNavItem(
                        title: S.of(context).tabHome,
                        icon: AppImages.bottomHome,
                        index: 0),
                  ),
                  Expanded(
                    child: BottomNavItem(
                        title: S.of(context).posts,
                        icon: AppImages.bottomSocials,
                        index: 1),
                  ),
                  Expanded(
                    child: BottomNavItem(
                        title: S.of(context).tabChat,
                        icon: AppImages.chat,
                        index: 2,
                        showBadge: true,
                        unreadCount: context
                            .watch<NotificationCountProvider>()
                            .notificationCount),
                  ),
                  Expanded(
                    child: BottomNavItem(
                        title: S.of(context).tabEvents,
                        icon: AppImages.bottomEvents,
                        index: 3),
                  ),
                  Expanded(
                    child: BottomNavItem(
                        title: S.of(context).tabRide,
                        icon: AppImages.bottomRide,
                        index: 4),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  final String title;
  final String icon;
  final int index;
  final bool showBadge;
  final int? unreadCount;

  const BottomNavItem(
      {super.key,
      required this.title,
      required this.icon,
      required this.index,
      this.showBadge = false,
      this.unreadCount});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (index == 4) {
          //* Feature is coming soon
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
          );
        } else {
          context.read<MainProvider>().selectedIndex = index;
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Selector<MainProvider, bool>(
          selector: (context, provider) => provider.selectedIndex == index,
          builder: (context, selected, child) {
            var color =
                selected ? context.colorScheme.primary : AppColor.primaryDark;
            return IconTheme(
              data: IconThemeData(color: color),
              child: DefaultTextStyle(
                style: TextStyle(
                    color: color, fontSize: 12, fontWeight: FontWeight.w600),
                child: child!,
              ),
            );
          },
          child: Builder(builder: (context) {
            return Column(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: context.colorScheme.background,
                        shape: BoxShape.circle,
                      ),
                      child: AppImage.asset(icon,
                          color: IconTheme.of(context).color),
                    ),
                    if (showBadge && (unreadCount ?? 0) > 0)
                      Positioned(
                        top: -1,
                        right: -1,
                        child: Padding(
                          padding: const EdgeInsets.all(1),
                          child: CircleAvatar(
                            radius: 7,
                            backgroundColor: AppColor.red,
                            child: Text(
                                (unreadCount ?? 0) < 10 ? "$unreadCount" : "9+",
                                style: context.textTheme.titleSmall?.copyWith(
                                    fontSize: 7, color: AppColor.white)),
                          ),
                        ),
                      )
                  ],
                ),
                const Gap(4),
                Flexible(
                  child: FittedBox(fit: BoxFit.scaleDown, child: Text(title)),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
