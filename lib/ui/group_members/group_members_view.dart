import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'group_members_provider.dart';

class GroupMembersView extends StatefulWidget {
  const GroupMembersView({Key? key}) : super(key: key);

  static const String routeName = "group_members_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GroupMembersProvider(context),
      child: const GroupMembersView(),
    );
  }

  @override
  State<GroupMembersView> createState() => _GroupMembersViewState();
}

class _GroupMembersViewState extends State<GroupMembersView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: AppColor.grey,
      appBar: CommonAppBar(
        title: Text(S.of(context).groupMembers),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const AppImage.squareAsset(AppImages.groupimg, size: 80),
            const Gap(12),
            Text(S.of(context).happyFriends,
                style: context.textTheme.headlineLarge?.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 16)),
            Padding(
              padding: const EdgeInsets.only(
                  left: 18, right: 20, bottom: 12, top: 24),
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AppDialog(
                      title: S.of(context).exit,
                      subTitle: S.of(context).exitNotification,
                      positiveButton: AppDialogButton(
                          label: S.of(context).cancel,
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                      negativeButton: AppDialogButton(
                          label: S.of(context).exit, onPressed: () {}),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.lighTred,
                ),
                child: Text(
                  S.of(context).exitfromgrp,
                  style: context.textTheme.headlineLarge?.copyWith(
                      color: AppColor.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const Gap(5),
            Expanded(
              child: SingleChildScrollView(
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.3),
                  itemCount:
                      context.read<GroupMembersProvider>().groupmembers.length,
                  itemBuilder: (context, index) {
                    var data = context
                        .read<GroupMembersProvider>()
                        .groupmembers[index];
                    return ListTile(
                      horizontalTitleGap: 11,
                      leading: Stack(
                        children: [
                          AppImage.circleAsset(
                            data.profileImage ?? "",
                            size: 40,
                          ),
                          Positioned(
                            bottom: 2,
                            right: 0,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ],
                      ),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            data.userName,
                            style: context.textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppColor.textPrimary),
                          ),
                          Theme(
                            data: ThemeData.from(
                                useMaterial3: false,
                                colorScheme: context.colorScheme),
                            child: PopupMenuButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              child:
                                  const AppImage.asset(AppImages.selectimage),
                              onSelected: (Map<String, dynamic> item) {
                                if (item['id'] == 1) {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AppDialog(
                                      title: S.of(context).removemembers,
                                      subTitle:
                                          S.of(context).notificationremove,
                                      positiveButton: AppDialogButton(
                                          label: S.of(context).cancel,
                                          onPressed: () {
                                            Navigator.pop(context);
                                          }),
                                      negativeButton: AppDialogButton(
                                          label: S.of(context).remove,
                                          onPressed: () {}),
                                    ),
                                  );
                                }
                              },
                              itemBuilder: (ctx) => context
                                  .read<GroupMembersProvider>()
                                  .popIpMenu
                                  .map(
                                    (e) => PopupMenuItem(
                                      enabled: true,
                                      value: e,
                                      child: Text(e['name']),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            data.subtitle,
                            style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: AppColor.grey),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
