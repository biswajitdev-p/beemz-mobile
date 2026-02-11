import 'dart:convert';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'track_trace_provider.dart';

class TrackTraceView extends StatefulWidget {
  const TrackTraceView({Key? key}) : super(key: key);

  static const String routeName = "/track_trace_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TrackTraceProvider(context),
      child: const TrackTraceView(),
    );
  }

  @override
  State<TrackTraceView> createState() => _TrackTraceViewState();
}

class _TrackTraceViewState extends State<TrackTraceView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<TrackTraceProvider>().updateCount,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleTrackTrace),
        ),
        body: CommonAuthView(
          child: Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonProfileTile(
                    title: S.of(context).titleTrackingEnabled,
                    /*isPrefixRequired: false,
                    padding: const EdgeInsets.all(18),*/
                    image: AppImage.asset(
                      AppImages.trackingEnable,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<TrackTraceProvider>().trackEnable();
                    },
                    backgroundColor: const Color(0xFFFF7302),
                    isNotificationCountShow: true,
                    notificationCount: context.watch<TrackTraceProvider>().trackEnableCount,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                      title: S.of(context).titleTrackRequests,
                      /*isPrefixRequired: false,
                    padding: const EdgeInsets.all(18),*/
                      image: AppImage.asset(
                        AppImages.trackRequest,
                        color: context.colorScheme.surface,
                      ),
                      onTap: () {
                        context.read<TrackTraceProvider>().trackRequest();
                      },
                      backgroundColor: const Color(0xFFF152FF),
                      isNotificationCountShow: true,
                      notificationCount: context.watch<TrackTraceProvider>().trackRequestCount),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
