import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:drift/drift.dart' as dr;

import '../../../permission/permission_helper.dart';

part 'add_member_provider.dart';

class AddGroupMember extends StatefulWidget {
  AddGroupMember({Key? key, required this.index, required this.groupMemberList}) : super(key: key);

  String index;
  final List<Members> groupMemberList;

  static Widget builder(BuildContext context, index, groupMemberList) {
    return ChangeNotifierProvider(
      create: (context) => AddMemberProvider(context),
      child: AddGroupMember(
        index: index,
        groupMemberList: groupMemberList,
      ),
    );
  }

  @override
  State<AddGroupMember> createState() => _AddGroupMemberState();
}

class _AddGroupMemberState extends State<AddGroupMember> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<AddMemberProvider>().initTabController(this);
    context.read<AddMemberProvider>().getLinkedUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AddMemberProvider>(
        builder: (context, value, child) {
          return Padding(
            padding: EdgeInsetsDirectional.only(top: (20 + context.topPadding), start: 16, end: 16),
            child: Column(
              children: [
                Text(
                  S.of(context).addMember,
                  style: context.textTheme.labelMedium?.copyWith(fontSize: 18),
                ),
                const Gap(20),
                /*const Divider(
                  thickness: 1,
                ),
                const Gap(20),*/
                Container(
                  // margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  padding: const EdgeInsetsDirectional.all(5),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceVariant.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(
                      28,
                    ),
                  ),
                  child: TabBar(
                    controller: context.read<AddMemberProvider>().tabController,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        25.0,
                      ),
                      color: context.colorScheme.background,
                    ),
                    labelColor: context.colorScheme.primary,
                    unselectedLabelColor: context.colorScheme.onSecondary,
                    tabs: [
                      Tab(
                        text: S.of(context).linkList,
                      ),
                      Tab(
                        text: S.of(context).followerList,
                      ),
                      Tab(
                        text: S.of(context).contactList,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: context.read<AddMemberProvider>().tabController,
                    children: [
                      linkListView(value),
                      followerListView(value),
                      contactListView(value),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  linkListView(AddMemberProvider value) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) => const Gap(0.2),
      itemCount: value.linkedListData.length,
      itemBuilder: (context, index) {
        var data = value.linkedListData[index];
        return ListTile(
          onTap: () {
         //   Log.success("Id Are ::- ${data.id}");
            if (!value.isAlreadyMember(widget.groupMemberList, userId: data.id ?? "")) {
              value.addMember(widget.index, data.id);
            }
          },
          horizontalTitleGap: 12,
          leading: AppImage.circleNetwork(
            data.permissions?.visibility.picture ?? true ? Singletons.I.environment.config.imageUrl + (data.image ?? "") : "",
            size: 40,
            placeHolder: AppImages.userProfilePlaceHolder,
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  data.name ?? data.userName ?? "",
                  style: context.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: value.isAlreadyMember(widget.groupMemberList, userId: data.id ?? "")
                        ? context.colorScheme.surfaceVariant
                        : context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          subtitle: value.isAlreadyMember(widget.groupMemberList, userId: data.id ?? "")
              ? Text(
                  "already added to the group",
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: context.colorScheme.surfaceVariant,
                  ),
                )
              : ((data.userStatus ?? "").isNotEmpty && (data.permissions?.visibility.status ?? true))
                  ? Row(
                      children: [
                        if (data.permissions?.visibility.status ?? true) ...[
                          Text(
                            data.userStatus ?? "",
                            style: context.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: value.isAlreadyMember(widget.groupMemberList, userId: data.id ?? "")
                                  ? context.colorScheme.surfaceVariant
                                  : context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    )
                  : null,
        );
      },
    );
  }

  followerListView(AddMemberProvider value) {
    return context.watch<AddMemberProvider>().followerList.isNotEmpty
        ? ListView.separated(
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Gap(0.2),
            itemCount: (context.watch<AddMemberProvider>().followerList.length),
            itemBuilder: (context, index) {
              var data = (context.watch<AddMemberProvider>().followerList[index]);
              return Row(
                children: [
                  Expanded(
                    child: ListTile(
                      onTap: () {
                 //       Log.success("Id Are ::- ${data.fromUser}");
                        if (!value.isAlreadyMember(widget.groupMemberList, userId: data.fromUser ?? "")) {
                          value.addMember(widget.index, data.fromUser);
                        }
                      },
                      horizontalTitleGap: 12,
                      leading: InkWell(
                        child: AppImage.circleNetwork(
                          /*data.permission?.visibility.picture ?? true ? */
                          Singletons.I.environment.config.imageUrl + (data.userImage ?? "") /* : ""*/,
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                      ),
                      title: ((data.fullName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                          ? Text(
                              "${data.fullName ?? data.userName}",
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: value.isAlreadyMember(widget.groupMemberList, userId: data.fromUser ?? "")
                                    ? context.colorScheme.surfaceVariant
                                    : context.colorScheme.onSurfaceVariant,
                              ),
                            )
                          : Text(
                              data.userName ?? "${data.fullName}",
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: value.isAlreadyMember(widget.groupMemberList, userId: data.fromUser ?? "")
                                    ? context.colorScheme.surfaceVariant
                                    : context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                      subtitle: value.isAlreadyMember(widget.groupMemberList, userId: data.fromUser ?? "")
                          ? Text(
                              "already added to the group",
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            )
                          : ((data.userStatus ?? "").isNotEmpty && (data.permission?.visibility.status ?? true))
                              ? Row(
                                  children: [
                                    if (data.permission?.visibility.status ?? true) ...[
                                      Text(
                                        data.userStatus ?? "",
                                        style: context.textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                          color: value.isAlreadyMember(widget.groupMemberList, userId: data.fromUser ?? "")
                                              ? context.colorScheme.surfaceVariant
                                              : context.colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                              : null,
                    ),
                  ),
                ],
              );
            },
          )
        : Center(
            child: Text(
              "no ${S.of(context).btnUsers} found",
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          );
  }

  contactListView(AddMemberProvider value) {
    return value.beemzUserList.isNotEmpty
        ? ListView.separated(
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Gap(0.2),
            itemCount: value.beemzUserList.length,
            itemBuilder: (context, index) {
              var data = value.beemzUserList[index];
              return ListTile(
                onTap: () {
               //   Log.success("Id Are ::- ${data.userId}");
                  if (!value.isAlreadyMember(widget.groupMemberList, userId: data.userId ?? "")) {
                    value.addMember(widget.index, data.userId);
                  }
                },
                horizontalTitleGap: 12,
                leading: AppImage.circleNetwork(
                  data.permissions?.visibility.picture ?? true ? Singletons.I.environment.config.imageUrl + (data.image ?? "") : "",
                  size: 40,
                  placeHolder: AppImages.userProfilePlaceHolder,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        data.name,
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: value.isAlreadyMember(widget.groupMemberList, userId: data.userId ?? "")
                              ? context.colorScheme.surfaceVariant
                              : context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                subtitle: value.isAlreadyMember(widget.groupMemberList, userId: data.userId ?? "")
                    ? Text(
                        "already added to the group",
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: context.colorScheme.surfaceVariant,
                        ),
                      )
                    : data.email.isNotEmpty
                        ? Text(
                            data.email,
                            style: context.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          )
                        : Text(
                            data.mobile,
                            style: context.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
              );
            },
          )
        : Center(
            child: Text(
              "no contact user found",
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          );
  }
}
