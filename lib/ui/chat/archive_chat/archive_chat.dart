import 'dart:async';
import 'dart:convert';

import 'package:beemz/app/app.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../group/group_chat_view.dart';

part 'archive_chat_privider.dart';

class ArchiveChatView extends StatefulWidget {
  const ArchiveChatView({Key? key}) : super(key: key);

  static const String routeName = "archiveChatView";

  static Widget builder(BuildContext context) {
    //var argument = ModalRoute.of(context)?.settings.arguments as InboxDetails;

    return ChangeNotifierProvider(
      create: (context) => ArchiveChatProvider(context),
      child: const ArchiveChatView(),
    );
  }

  @override
  State<ArchiveChatView> createState() => _ArchiveChatViewState();
}

class _ArchiveChatViewState extends State<ArchiveChatView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).archived),
        isShowLeading: true,
        actions: [
          if (context
              .watch<ArchiveChatProvider>()
              .archiveSelectList
              .isNullOrNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      context.read<ArchiveChatProvider>().removeArchiveChat();
                    },
                    child: const AppImage.asset(
                      AppImages.unArchive,
                      width: 24,
                      height: 24,
                      color: AppColor.white,
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
      body: Consumer<ArchiveChatProvider>(builder: (context, value, child) {
        return value.chatList.isNotEmpty
            ? ListView.separated(
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  var inboxDetail = value.chatList[index];
                  //  Log.debug("GetLastMessageData: ${inboxDetail.toJson()}");
                  bool isReceived = Singletons.I.pref.userData?.id !=
                      inboxDetail.messageSenderId;

                  bool lastMsgSeen = inboxDetail.unreadCount > 0;

                  messageTypeMassage(
                      {required int msgType, required int convType}) {
                    // Log.success("MESSAGE_TYPE ${msgType} ${MessageType.groupAction.index + 1}");
                    if (inboxDetail.active == false &&
                        msgType != MessageType.groupAction.index + 1) {
                      return S.of(context).conversationHasBeenClosed;
                    } else if (msgType == MessageType.text.index + 1 &&
                        convType == ConvType.group.index + 1) {
                      try {
                        GroupTextMessageData groupTextMessageData =
                            GroupTextMessageData.fromJson(
                                jsonDecode(inboxDetail.message ?? ""));
                        return groupTextMessageData.message ?? "";
                      } on FormatException catch (e) {
                        print(
                            'The provided string is not valid JSON: ${inboxDetail.message}');
                        return inboxDetail.message ?? "";
                      }
                    } else if (msgType == MessageType.text.index + 1) {
                      return inboxDetail.message ?? "";
                    } else if (msgType == MessageType.image.index + 1) {
                      return S.of(context).image;
                    } else if (msgType == MessageType.audio.index + 1) {
                      return S.of(context).audio;
                    } else if (msgType == MessageType.video.index + 1) {
                      return S.of(context).video;
                    } else if (msgType == MessageType.document.index + 1) {
                      return S.of(context).document;
                    } else if (msgType == MessageType.location.index + 1) {
                      return S.of(context).location;
                    } else if (msgType == MessageType.contact.index + 1) {
                      return S.of(context).contact;
                    } else if (msgType == MessageType.voice.index + 1) {
                      return S.of(context).voiceNote;
                    } else if (msgType == MessageType.groupAction.index + 1) {
                      AddRemoveMemberData addRemoveMemberData =
                          AddRemoveMemberData.fromJson(
                              jsonDecode(inboxDetail.message ?? ""));
                      return getAddRemoveUserName(addRemoveMemberData);
                    } else {
                      //   print("===> ${inboxDetail.message}");
                      return inboxDetail.message ?? "";
                    }
                  }

                  return ListTile(
                    onTap: () {
                      if (context
                          .read<ArchiveChatProvider>()
                          .archiveSelectList
                          .isNullOrNotEmpty) {
                        context.read<ArchiveChatProvider>().archiveSelection(
                            index: index, inboxDetails: inboxDetail);
                      } else {
                        context
                            .read<ArchiveChatProvider>()
                            .onChatTap(inboxDetails: inboxDetail);
                      }
                    },
                    onLongPress: () {
                      context.read<ArchiveChatProvider>().archiveSelection(
                          index: index, inboxDetails: inboxDetail);
                    },
                    horizontalTitleGap: 12,
                    tileColor: inboxDetail.isArchiveSelected
                        ? context.colorScheme.primary.withOpacity(0.2)
                        : null,
                    leading: Stack(
                      children: [
                        Material(
                          type: MaterialType.transparency,
                          borderRadius: BorderRadius.circular(50),
                          clipBehavior: Clip.hardEdge,
                          child: getImage(inboxDetail),
                        ),
                        if (inboxDetail.online == true)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Transform.translate(
                              offset: const Offset(3, 4),
                              child: Container(
                                height: 20,
                                padding: const EdgeInsetsDirectional.all(6),
                                decoration: BoxDecoration(
                                    color: AppColor.green.shade600,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AppColor.white, width: 2)),
                              ),
                            ),
                          ),
                      ],
                    ),
                    title: Text(
                      context.read<ArchiveChatProvider>().getName(inboxDetail),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                    ),
                    subtitle: Text(
                      // 'Last Message',
                      /*(!context.read<InboxListProvider>().isMyGrp(index) && (inboxDetail.message ?? "").isEmpty && (inboxDetail.type == ConvType.group.index + 1))
                                      ? S.of(context).youreNoLongerAParticipant
                                      : */
                      (inboxDetail.blockedByMe == 1)
                          ? S.of(context).youHaveBlockedThisUser
                          : inboxDetail.blockedByThem == 1
                              ? S.of(context).youHaveBeenBlockedByThisUser
                              : inboxDetail.typing == true
                                  ? inboxDetail.typingBy.isEmpty
                                      ? S.of(context).typing
                                      : "${inboxDetail.typingBy} is typing..."
                                  : inboxDetail.deletedStatus ==
                                          DeleteStatus.deleteForEveryOne.index
                                      ? S.of(context).thisMessageWasDeleted
                                      : messageTypeMassage(
                                          msgType: inboxDetail.msgType ?? 0,
                                          convType: inboxDetail.convType ?? 0),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 15,
                            color: /*(!context.read<InboxListProvider>().isMyGrp(index) && (inboxDetail.type == ConvType.group.index + 1))
                                            ? AppColor.grey.shade400
                                            : */
                                inboxDetail.typing == true
                                    ? context.colorScheme.primary
                                    : lastMsgSeen
                                        ? AppColor.grey.shade900
                                        : AppColor.grey.shade300,
                            fontWeight:
                                lastMsgSeen ? FontWeight.w600 : FontWeight.w400,
                          ),
                    ),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          /*timeago.format(
                                        DateTime.now().subtract(
                                            Duration(seconds: (inboxDetail.messageDate != null ? inboxDetail.messageDate!.second : DateTime.now().second))),
                                        locale: 'en_short',
                                      ),*/
                          inboxDetail.messageDate == null
                              ? ""
                              : context
                                  .read<ArchiveChatProvider>()
                                  .getLastMessageTime(inboxDetail.messageDate!),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14,
                                    color: AppColor.grey.shade400,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                        const Gap(4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (inboxDetail.mute ?? false) ...[
                              Icon(Icons.volume_off,
                                  color: AppColor.grey.shade300, size: 15),
                              const Gap(4),
                            ],
                            if (inboxDetail.unreadCount == 0) ...[
                              /*if (!isReceived && inboxDetail.message != null && inboxDetail.type != 3) ...[
                                            inboxDetail.readStatus == 0 || inboxDetail.readStatus == 1
                                                ? const AppImage.asset(
                                                    AppImages.check,
                                                    fit: BoxFit.cover,
                                                    height: 10,
                                                    width: 10,
                                                  )
                                                : inboxDetail.readStatus == 2
                                                    ? AppImage.asset(
                                                        AppImages.checkDoubleLine,
                                                        fit: BoxFit.cover,
                                                        color: AppColor.grey.shade300,
                                                        height: 12,
                                                        width: 12,
                                                      )
                                                    : AppImage.asset(
                                                        AppImages.checkDoubleLine,
                                                        fit: BoxFit.cover,
                                                        color: AppColor.grey.shade300,
                                                        height: 12,
                                                        width: 12,
                                                      )
                                          ]*/
                              /*else ...[
                                        const AppImage.asset(
                                          AppImages.arrowLeftDown,
                                          fit: BoxFit.cover,
                                          height: 10,
                                          width: 10,
                                        )
                                      ],*/
                            ] else ...[
                              CircleAvatar(
                                backgroundColor: context.colorScheme.primary,
                                maxRadius: 10,
                                minRadius: 5,
                                child: Text(
                                  inboxDetail.unreadCount.toString(),
                                  //context.watch<ChatProvider>().chatList[index].unreadCount.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                          color: context.colorScheme.surface),
                                ),
                              )
                            ]
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(0),
                itemCount: value.chatList.length,
              )
            : Center(
                child: Text(S.of(context).archivedDataNotFound,
                    style: context.textTheme.headlineLarge),
              );
      }),
    );
  }

  getImage(InboxDetails inboxDetail) {
    switch (inboxDetail.type) {
      case 1:
        return inboxDetail.user?.image?.isNullOrEmpty ?? true
            ? const AppImage.circleAsset(
                AppImages.userPlaceholder,
                size: 46,
                fit: BoxFit.cover,
              )
            : AppImage.circleNetwork(
                Singletons.I.environment.config.imageUrl +
                    (inboxDetail.user?.image ?? ""),
                size: 46,
                fit: BoxFit.cover,
              );

      case 2:
        return inboxDetail.business?.image?.isNullOrEmpty ?? true
            ? const AppImage.circleAsset(
                AppImages.userPlaceholder,
                size: 46,
                fit: BoxFit.cover,
              )
            : AppImage.circleNetwork(
                Singletons.I.environment.config.imageUrl +
                    (inboxDetail.business?.image ?? ""),
                size: 46,
                fit: BoxFit.cover,
              );
      case 3:
        return inboxDetail.groupData?.image?.isNullOrEmpty ?? true
            ? const AppImage.circleAsset(
                AppImages.userPlaceholder,
                size: 46,
                fit: BoxFit.cover,
              )
            : AppImage.circleNetwork(
                Singletons.I.environment.config.imageUrl +
                    (inboxDetail.groupData?.image ?? ""),
                size: 46,
                fit: BoxFit.cover,
              );
    }
  }
}
