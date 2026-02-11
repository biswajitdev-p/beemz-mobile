import 'dart:convert';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/group_chat_details/add_member.dart';
import 'package:beemz/ui/group_details/group_details_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:drift/drift.dart' as dr;
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';
import 'package:url_launcher/url_launcher.dart' as url_launch;
part 'group_chat_details_provider.dart';

class GroupChatDetailsView extends StatefulWidget {
  GroupChatDetailsView({Key? key}) : super(key: key);
  static const String routeName = "groupChatDetailsView";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as InboxDetails;
    // Log.debug("CheckGroupDetails: ${argument.toJson()}");

    return ChangeNotifierProvider(
        create: (context) => GroupChatDetailsProvider(context, argument),
        child: GroupChatDetailsView());
  }

  @override
  State<GroupChatDetailsView> createState() => _GroupChatDetailsViewState();
}

class _GroupChatDetailsViewState extends State<GroupChatDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<GroupChatDetailsProvider>().getGroupMember(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: AppImage.asset(
            AppImages.backArrow,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        backgroundColor: context.colorScheme.surface,
        actions: [
          if (!context
              .watch<GroupChatDetailsProvider>()
              .groupMember
              .isEvent) ...[
            Consumer<GroupChatDetailsProvider>(
              builder: (context, value, child) {
                return Singletons.I.pref.userData!.id == value.adminId
                    ? InkWell(
                        onTap: () {
                          context
                              .read<GroupChatDetailsProvider>()
                              .openAddNewMember();
                        },
                        child: AppImage.asset(
                          AppImages.newChat,
                          height: 20,
                          width: 20,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      )
                    : const SizedBox.shrink();
              },
            ),
            Consumer<GroupChatDetailsProvider>(
              builder: (context, value, child) {
                return Singletons.I.pref.userData!.id == value.adminId &&
                        !context
                            .read<GroupChatDetailsProvider>()
                            .inboxDetails
                            .isDeletedGroup
                    ? Theme(
                        data: ThemeData.from(
                            useMaterial3: false,
                            colorScheme: context.colorScheme),
                        child: PopupMenuButton<int>(
                          padding: EdgeInsets.zero,
                          onSelected: (value) {
                            context
                                .read<GroupChatDetailsProvider>()
                                .onTapGroupEdit(value);
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 1,
                              child: Row(
                                children: [
                                  Icon(Icons.edit,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      size: 15),
                                  const Gap(
                                    10,
                                  ),
                                  Text(
                                    S.of(context).edit,
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(
                                            fontSize: 14,
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            )
                          ],
                          offset: const Offset(0, 30),
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                            child: AppImage.asset(AppImages.menuIcon,
                                color: context.colorScheme.onSurfaceVariant),
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              },
            )
          ],
        ],
      ),
      body: Container(
        padding: EdgeInsetsDirectional.only(
            top: 16, bottom: context.bottomPadding, end: 16, start: 16),
        child: SingleChildScrollView(
          child: Consumer<GroupChatDetailsProvider>(
            builder: (context, value, child) {
              var isGroupMember =
                  Singletons.I.pref.userData!.id == value.memberId;
              var isGroupAdmin =
                  Singletons.I.pref.userData!.id == value.adminId;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: AlignmentDirectional.center,
                    child: Column(
                      children: [
                        value.inboxDetails.groupData!.image.isNullOrEmpty
                            ? const AppImage.circleAsset(
                                AppImages.userPlaceholder,
                                size: 100,
                                fit: BoxFit.cover,
                              )
                            : AppImage.circleNetwork(
                                Singletons.I.environment.config.imageUrl +
                                    value.inboxDetails.groupData!.image!,
                                size: 100,
                                fit: BoxFit.cover,
                              ),
                        const Gap(20),
                        Text(
                          value.inboxDetails.groupData!.name,
                          style: context.textTheme.displayMedium?.copyWith(
                              color: context.colorScheme.primary, fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  const Gap(20),
                  Text(
                    "description",
                    style:
                        context.textTheme.labelMedium?.copyWith(fontSize: 16),
                  ),
                  const Gap(12),
                  Linkify(
                    onOpen: context.read<GroupChatDetailsProvider>().openLink,
                    text: ((context
                                    .read<GroupChatDetailsProvider>()
                                    .inboxDetails
                                    .groupData
                                    ?.description ??
                                "")
                            .isNotEmpty)
                        ? (context
                                .read<GroupChatDetailsProvider>()
                                .inboxDetails
                                .groupData
                                ?.description ??
                            "")
                        : S.of(context).noInformationAvailable,
                    style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSecondary, fontSize: 14),
                  ),

                  /* Text(
                    context.read<GroupChatDetailsProvider>().inboxDetails.groupData?.description ?? "",
                    style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
                  ),*/
                  const Gap(10),
                  const Divider(),
                  const Gap(10),
                  Text(
                    "address",
                    style:
                        context.textTheme.labelMedium?.copyWith(fontSize: 16),
                  ),
                  const Gap(12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          context
                                  .read<GroupChatDetailsProvider>()
                                  .inboxDetails
                                  .groupData
                                  ?.geoTag
                                  ?.address ??
                              "",
                          style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onSecondary,
                              fontSize: 14),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          context
                              .read<GroupChatDetailsProvider>()
                              .openLocationView();
                        },
                        child: const AppImage.asset(
                          AppImages.locationIconLarge,
                          height: 32,
                          width: 32,
                        ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  const Divider(),
                  const Gap(10),
                  if (!context
                      .read<GroupChatDetailsProvider>()
                      .inboxDetails
                      .isDeletedGroup) ...[
                    Text(
                      S.of(context).admins,
                      style:
                          context.textTheme.labelMedium?.copyWith(fontSize: 16),
                    ),
                    const Gap(10),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          value.index = index;
                          var admin = value.groupMember.admins![index];
                          return InkWell(
                            onLongPress: () {
                              if (!context
                                  .read<GroupChatDetailsProvider>()
                                  .groupMember
                                  .isEvent) {
                                if (Singletons.I.pref.userData!.id !=
                                    admin.userId) {
                                  context
                                      .read<GroupChatDetailsProvider>()
                                      .onTapRemoveAdmin(
                                          admin.userId, admin.name);
                                }
                              }
                            },
                            child: Row(
                              children: [
                                AppImage.circleNetwork(
                                    "${Singletons.I.environment.config.imageUrl}${admin.image ?? ""}",
                                    size: 50),
                                const Gap(5),
                                Expanded(
                                  child: Text(
                                    Singletons.I.pref.userData!.id ==
                                            admin.userId
                                        ? S.of(context).you
                                        : admin.name!,
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.onSecondary,
                                            fontSize: 14),
                                  ),
                                ),
                                if (!context
                                    .read<GroupChatDetailsProvider>()
                                    .groupMember
                                    .isEvent) ...[
                                  const Gap(5),
                                  (Singletons.I.pref.userData!.id ==
                                              admin.userId ||
                                          value.adminId.isNullOrEmpty)
                                      ? const SizedBox.shrink()
                                      : InkWell(
                                          onTap: () {
                                            context
                                                .read<
                                                    GroupChatDetailsProvider>()
                                                .onTapRemoveMember(
                                                    admin.userId, admin.name);
                                          },
                                          child: Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                              color: AppColor.error
                                                  .withOpacity(0.2),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(8)),
                                            ),
                                            child: const Center(
                                              child: AppImage.asset(
                                                AppImages.delete,
                                                color: AppColor.error,
                                                height: 18,
                                              ),
                                            ),
                                          ),
                                        )
                                ],
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Column(
                            children: const [Gap(10), Divider(), Gap(10)],
                          );
                        },
                        padding:
                            const EdgeInsetsDirectional.only(bottom: 8, top: 8),
                        itemCount: value.groupMember.admins?.length ?? 0),
                    if ((value.groupMember.members ?? []).isNotEmpty) ...[
                      const Gap(10),
                      Text(
                        S.of(context).members,
                        style: context.textTheme.labelMedium
                            ?.copyWith(fontSize: 16),
                      ),
                    ],
                    const Gap(10),
                    ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          var member = value.groupMember.members![index];
                          return InkWell(
                            onLongPress: () {
                              // Log.debug("LongPressed");
                              if (!context
                                  .read<GroupChatDetailsProvider>()
                                  .groupMember
                                  .isEvent) {
                                // Log.debug("LongPressed123456");
                                if (Singletons.I.pref.userData!.id ==
                                    value.adminId) {
                                  context
                                      .read<GroupChatDetailsProvider>()
                                      .onTapMakeAdmin(
                                          member.userId, member.name);
                                }
                              }
                            },
                            child: Row(
                              children: [
                                AppImage.circleNetwork(
                                    "${Singletons.I.environment.config.imageUrl}${member.image ?? ""}",
                                    size: 50),
                                const Gap(5),
                                Expanded(
                                  child: Text(
                                    Singletons.I.pref.userData!.id ==
                                            member.userId
                                        ? S.of(context).you
                                        : member.name!,
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.onSecondary,
                                            fontSize: 14),
                                  ),
                                ),
                                if (!context
                                    .read<GroupChatDetailsProvider>()
                                    .groupMember
                                    .isEvent) ...[
                                  const Gap(5),
                                  Singletons.I.pref.userData!.id ==
                                          value.adminId
                                      ? InkWell(
                                          onTap: () {
                                            context
                                                .read<
                                                    GroupChatDetailsProvider>()
                                                .onTapRemoveMember(
                                                    member.userId, member.name);
                                          },
                                          child: Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                              color: AppColor.error
                                                  .withOpacity(0.2),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(8)),
                                            ),
                                            child: const Center(
                                              child: AppImage.asset(
                                                AppImages.delete,
                                                color: AppColor.error,
                                                height: 18,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink()
                                ],
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Column(
                            children: const [Gap(10), Divider(), Gap(10)],
                          );
                        },
                        padding:
                            const EdgeInsetsDirectional.only(bottom: 8, top: 8),
                        itemCount: value.groupMember.members?.length ?? 0),
                    const Gap(20),
                    /*Singletons.I.pref.userData!.id == value.memberId
                      ? */
                    (((value.groupMember.admins?.length ?? 0) > 1) &&
                            isGroupAdmin)
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              onTap: () {
                                context
                                    .read<GroupChatDetailsProvider>()
                                    .onTapExitUser();
                              },
                              child: Container(
                                height: 50,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColor.error.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.exit_to_app_outlined,
                                      color: AppColor.error,
                                    ),
                                    const Gap(10),
                                    Text(
                                      (context
                                              .watch<GroupChatDetailsProvider>()
                                              .groupMember
                                              .isEvent)
                                          ? "leave event chat"
                                          : S.of(context).exitGroup,
                                      style: context.textTheme.labelMedium
                                          ?.copyWith(
                                              fontSize: 16,
                                              color: AppColor.error),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : const SizedBox(),

                    //*
                    (isGroupMember || isGroupAdmin)
                        ? InkWell(
                            onTap: () {
                              // context.read<GroupChatDetailsProvider>().onTapExitGroup(widget.argument.id ?? "");
                              if (isGroupMember) {
                                context
                                    .read<GroupChatDetailsProvider>()
                                    .onTapExitUser();
                              } else {
                                context
                                    .read<GroupChatDetailsProvider>()
                                    .onTapDeleteGroup();
                              }
                            },
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColor.error.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isGroupMember
                                        ? Icons.exit_to_app_outlined
                                        : Icons.delete_forever,
                                    color: AppColor.error,
                                  ),
                                  const Gap(10),
                                  Text(
                                    (context
                                            .watch<GroupChatDetailsProvider>()
                                            .groupMember
                                            .isEvent)
                                        ? isGroupMember
                                            ? "leave event chat"
                                            : "delete event chat"
                                        : isGroupMember
                                            ? S.of(context).exitGroup
                                            : "delete group",
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                            fontSize: 16,
                                            color: AppColor.error),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : const SizedBox(),
                    const Gap(12),

                    //: const SizedBox.shrink()
                  ] else ...[
                    Center(
                      child: Text(
                        "group has been deleted",
                        style: context.textTheme.displayMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                            fontSize: 16),
                      ),
                    )
                  ],
                ],
              );
            },
          ),
        ),
      ),
      /*floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: Consumer<GroupChatDetailsProvider>(
        builder: (context, value, child) {
          return Singletons.I.pref.userData!.id == value.adminId
              ? FloatingActionButton(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 20,
                  onPressed: () {
                    context.read<GroupChatDetailsProvider>().openAddNewMember();
                  },
                  child: const AppImage.asset(
                    AppImages.newChat,
                    width: 100,
                    height: 100,
                  ),
                )
              : const SizedBox.shrink();
        },
      ),*/
    );
  }
}
