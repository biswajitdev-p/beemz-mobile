import 'dart:async';
import 'dart:convert';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/my_contact/my_contact_view.dart';
import 'package:beemz/ui/contact/parent_guardian_request/parent_guardian_request_view.dart';
import 'package:beemz/ui/contact/reference_request/reference_request_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/employee_request/employee_request_view.dart';
import 'package:beemz/ui/global_user/global_user_view.dart';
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

part 'user_provider.dart';

class UserView extends StatefulWidget {
  const UserView({Key? key}) : super(key: key);

  static const String routeName = "user_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UserProvider(context),
      child: const UserView(),
    );
  }

  @override
  State<UserView> createState() => _UserViewState();
}

class _UserViewState extends State<UserView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<UserProvider>().updateCount,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleMyContacts),
        ),
        body: CommonAuthView(
          child: Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonProfileTile(
                    title: S.of(context).linkedList,
                    image: AppImage.asset(
                      AppImages.linkList,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openLinkedList,
                    backgroundColor: const Color(0xFF00CF73),
                    isNotificationCountShow: true,
                    notificationCount: context.watch<UserProvider>().linkListCount,
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: "follower list",
                    image: AppImage.asset(
                      AppImages.iconUserRight,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openFollowerListView,
                    backgroundColor: const Color(0xFF70AEFF),
                  ),
                  /*const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleLinkedWith,
                    image: AppImage.asset(
                      AppImages.businessLinkList,
                      color: context.colorScheme.surface,
                    ),
                    onTap: () {
                      context.read<UserProvider>().openLinkedWith();
                    },
                    backgroundColor: const Color(0xFFF152FF),
                  ),*/
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleBeemzContacts,
                    image: AppImage.asset(
                      AppImages.beemzContacts,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openMyContact,
                    backgroundColor: const Color(0xFFFF7302),
                  ),
                 /* const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).parentguardianRequest,
                    image: AppImage.asset(
                      AppImages.parentGuardian,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openParentRequestView,
                    backgroundColor: const Color(0xFFFF7302),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleReferenceApprovals,
                    image: AppImage.asset(
                      AppImages.referenceApprovals,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openReferenceRequest,
                    backgroundColor: const Color(0xFFF152FF),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleEmployeeRequest,
                    image: AppImage.asset(
                      AppImages.employeeRequest,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openEmployeeRequest,
                    backgroundColor: const Color(0xFF404EFF),
                  ),*/
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).btnGlobalSearch,
                    image: AppImage.asset(
                      AppImages.globalSearch,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<UserProvider>().openGlobalSearchView,
                    backgroundColor: const Color(0xFFFF70AD),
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

class CommonUserTile extends StatelessWidget {
  const CommonUserTile({
    Key? key,
    required this.title,
    this.onTap,
  }) : super(key: key);

  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColor.lightGrey,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(18),
          child: Text(
            title,
            style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
