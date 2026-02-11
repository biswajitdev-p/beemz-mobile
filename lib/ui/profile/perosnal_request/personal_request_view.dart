import 'dart:async';
import 'dart:convert';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/contact/parent_guardian_request/parent_guardian_request_view.dart';
import 'package:beemz/ui/contact/reference_request/reference_request_view.dart';
import 'package:beemz/ui/employee_leaves/employee_leaves_view.dart';
import 'package:beemz/ui/employee_request/employee_request_view.dart';
import 'package:beemz/ui/event_request/event_request_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'personal_request_provider.dart';

class PersonalRequestView extends StatefulWidget {
  const PersonalRequestView({Key? key}) : super(key: key);

  static const String routeName = "personal_request_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PersonalRequestProvider(context),
      child: const PersonalRequestView(),
    );
  }

  @override
  State<PersonalRequestView> createState() => _PersonalRequestViewState();
}

class _PersonalRequestViewState extends State<PersonalRequestView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<PersonalRequestProvider>().updateCount,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleRequests),
        ),
        body: CommonAuthView(
          child: Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonProfileTile(
                    title: S.of(context).parentguardianRequest,
                    image: AppImage.asset(
                      AppImages.parentGuardian,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<PersonalRequestProvider>().openParentRequestView,
                    backgroundColor: const Color(0xFFFF7302),
                    notificationCount: context.watch<PersonalRequestProvider>().parantCount,
                    isNotificationCountShow: true,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleReferenceApprovals,
                    image: AppImage.asset(
                      AppImages.referenceApprovals,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<PersonalRequestProvider>().openReferenceRequest,
                    backgroundColor: const Color(0xFFF152FF),
                    notificationCount: context.watch<PersonalRequestProvider>().referenceCount,
                    isNotificationCountShow: true,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleEmployeeRequest,
                    image: AppImage.asset(
                      AppImages.employeeRequest,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<PersonalRequestProvider>().openEmployeeRequest,
                    backgroundColor: const Color(0xFF404EFF),
                    notificationCount: context.watch<PersonalRequestProvider>().employeeCount,
                    isNotificationCountShow: true,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: "event requests",
                    image: AppImage.asset(
                      AppImages.eventsMenu,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<PersonalRequestProvider>().openEventRequest,
                    backgroundColor: const Color(0xFFFF70AD),
                    //notificationCount: context.watch<PersonalRequestProvider>().employeeCount,
                    //isNotificationCountShow: true,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).leaveRequest,
                    image: AppImage.asset(
                      AppImages.employeeAvailability,
                      color: context.colorScheme.background,
                    ),
                    onTap: context.read<PersonalRequestProvider>().openEmployeeLeave,
                    backgroundColor: AppColor.green,
                    notificationCount: context.watch<PersonalRequestProvider>().employeeCount,
                    isNotificationCountShow: true,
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
