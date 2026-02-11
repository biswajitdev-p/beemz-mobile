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

part 'reference_request_provider.dart';

class ReferenceRequestView extends StatefulWidget {
  const ReferenceRequestView({Key? key}) : super(key: key);

  static const String routeName = "reference_request_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ReferenceRequestProvider(context),
      child: const ReferenceRequestView(),
    );
  }

  @override
  State<ReferenceRequestView> createState() => _ReferenceRequestViewState();
}

class _ReferenceRequestViewState extends State<ReferenceRequestView> {
  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async{
        Navigator.pop(context,NotificationType.REFERENCE_REQUEST.value);
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleReferenceApprovals),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 22, end: 22, top: 16, bottom: 4),
              child: TextField(
                controller: context.read<ReferenceRequestProvider>().searchController,
                onChanged: context.read<ReferenceRequestProvider>().searchRequest,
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
              child: context.watch<ReferenceRequestProvider>().referenceRequestUserList.isNotEmpty
                  ? ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var referenceData = context.read<ReferenceRequestProvider>().referenceRequestUserList[index];
                        return ListTile(
                          horizontalTitleGap: 12,
                          onTap: () {
                            context.read<ReferenceRequestProvider>().viewOtherProfile(referenceData.userId ?? "");
                          },
                          leading: AppImage.circleNetwork(
                            referenceData.permissions?.visibility.picture ?? true
                                ? Singletons.I.environment.config.imageUrl + (referenceData.image ?? "")
                                : "",
                            size: 46,
                            placeHolder: AppImages.placeholderSquare,
                          ),
                          title: Text(
                            referenceData.name ?? referenceData.userName ?? "",
                            style: context.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                          ),
                          subtitle: Text(
                            referenceData.endorsedType == 2
                                ? "@${referenceData.businessName ?? ""}"
                                : "@${referenceData.userName ?? referenceData.name ?? ""}",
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
                                  context.read<ReferenceRequestProvider>().acceptRequest(referenceData.requestId ?? "");
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnAccept,
                                    style:
                                    context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                  ),
                                ),
                              ),
                              const Gap(8),
                              InkWell(
                                onTap: () {
                                  context.read<ReferenceRequestProvider>().rejectRequest(context
                                      .read<ReferenceRequestProvider>()
                                      .referenceRequestUserList[index]
                                      .requestId ??
                                      "");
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
                      itemCount: context.watch<ReferenceRequestProvider>().referenceRequestUserList.length,
                    )
                  : Center(
                      child: Text(
                        S.of(context).noReferenceRequestFound,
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
