import 'dart:convert';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'parent_guardian_request_provider.dart';

class ParentGuardianRequestView extends StatefulWidget {
  const ParentGuardianRequestView({Key? key}) : super(key: key);

  static const String routeName = "/parent_guardian_request_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ParentGuardianRequestProvider(context),
      child: const ParentGuardianRequestView(),
    );
  }

  @override
  State<ParentGuardianRequestView> createState() => _ParentGuardianRequestViewState();
}

class _ParentGuardianRequestViewState extends State<ParentGuardianRequestView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, NotificationType.PARENT_VERIFICATION_REQUEST.value);
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).parentguardianRequest),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 22, end: 22, top: 16, bottom: 4),
              child: Column(
                children: [
                  Text(S.of(context).parentConfirmation, style: context.textTheme.displayMedium),
                  const Gap(12),
                  TextField(
                    textInputAction: TextInputAction.search,
                    onChanged: context.read<ParentGuardianRequestProvider>().searchUser,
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
                ],
              ),
            ),
            Expanded(
              child: context.watch<ParentGuardianRequestProvider>().requestSearchList.isNotEmpty
                  ? ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var requestData = context.watch<ParentGuardianRequestProvider>().requestSearchList[index];
                        return ListTile(
                          horizontalTitleGap: 12,
                          onTap: () {
                            // context.read<ParentGuardianRequestProvider>().openOtherUserProfile(requestData);
                          },
                          leading: AppImage.circleNetwork(
                            requestData.image != null ? Singletons.I.environment.config.imageUrl + (requestData.image?.profilePic ?? "") : "",
                            // : "",
                            size: 46,
                            placeHolder: AppImages.userProfilePlaceHolder,
                          ),
                          title: Text(
                            requestData.fullName ?? requestData.userName ?? "",
                            style:
                                context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                          ),
                          subtitle: Text(
                            "@${requestData.userName ?? requestData.fullName ?? ""}",
                            style: context.textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: context.colorScheme.surfaceVariant,
                                overflow: TextOverflow.ellipsis),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: () {
                                  context.read<ParentGuardianRequestProvider>().acceptRequest(requestData);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnAccept,
                                    style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                  ),
                                ),
                              ),
                              const Gap(8),
                              InkWell(
                                onTap: () {
                                  context.read<ParentGuardianRequestProvider>().rejectRequest(requestData);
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
                      itemCount: context.read<ParentGuardianRequestProvider>().requestSearchList.length,
                    )
                  : Center(
                      child: Text(
                        S.of(context).noRequestFound,
                        style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
