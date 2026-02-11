import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:beemz/app/app.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/archive_chat/archive_chat.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/chat/sliver_hide_header.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/my_contact/my_contact_view.dart';
import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/new_chat/new_chat_view.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/widgets/delete_messgae_dialog.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart' as de;
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shimmer/shimmer.dart';

import 'package:path_provider/path_provider.dart';
part 'inbox_list_provider.dart';

class InboxListView extends StatefulWidget {
  static const String routeName = "inbox_list_view";

  static Widget builder(BuildContext context) {
    var argument =
        (ModalRoute.of(context)?.settings.arguments ?? false) as bool;

    return ChangeNotifierProvider(
      create: (context) => InboxListProvider(context, argument),
      child: const InboxListView(),
    );
  }

  const InboxListView({super.key});

  @override
  State<InboxListView> createState() => _InboxListViewState();
}

class _InboxListViewState extends State<InboxListView> {
  String formatMessage(String msg) {
    final mentionPattern =
        RegExp(r'<:(\w+(\s\w+)*)>'); // Matches <: firstName lastName>
    return msg.replaceAllMapped(mentionPattern, (match) {
      final name = match.group(1)!;
      return '@$name'; // Replace with @firstName lastName
    });
  }

  void progressListener() {
    if (!context.read<MainProvider>().inInProgress.value) {
      context.read<InboxListProvider>().getInboxDetails();
    }
  }

  @override
  void initState() {
    context.read<MainProvider>().inInProgress.addListener(progressListener);
    super.initState();
  }

  @override
  void dispose() {
    context.read<MainProvider>().inInProgress.removeListener(progressListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.hideKeyboard(),
      child: Scaffold(
          appBar: AppBar(
            leading: InkWell(
              onTap: context.read<InboxListProvider>().openProfile,
              child: context.read<InboxListProvider>().isFromMenu
                  ? AppImage.asset(
                      AppImages.backArrow,
                      color: context.colorScheme.background,
                    )
                  : AppImage.asset(
                      AppImages.drawerMenu,
                      color: context.colorScheme.background,
                    ),
            ),
            title: Text(
              context.read<InboxListProvider>().isFromMenu
                  ? S.of(context).titleChat
                  : S.of(context).titleMenu,
              style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 16, color: context.colorScheme.background),
            ),
            actions: [
              Row(
                children: [
                  Selector<InboxListProvider, bool>(
                      selector: (p0, p1) => p1.isSearchEnable,
                      builder: (cntx, value, child) {
                        return InkWell(
                          onTap: () {
                            context.read<InboxListProvider>().searchEnable();
                          },
                          child: Singletons.I.pref.isLogin
                              ? AppImage.asset(
                                  value ? AppImages.btnClose : AppImages.search,
                                  color: AppColor.white,
                                  fit: BoxFit.cover,
                                  width: 20,
                                  height: 20,
                                )
                              : const SizedBox.shrink(),
                        );
                      }),
                  if (!context.watch<InboxListProvider>().isSearchEnable &&
                      context
                          .watch<InboxListProvider>()
                          .selectedConversation
                          .isEmpty) ...[
                    const Gap(8),
                    InkWell(
                      onTap: () {
                        context.read<InboxListProvider>().trackTraceView();
                      },
                      child: AppImage.asset(
                        AppImages.trackRequest,
                        color: context.colorScheme.background,
                      ),
                    ),
                    const Gap(8),
                    InkWell(
                      onTap: () {
                        context.read<InboxListProvider>().myContacts();
                      },
                      child: AppImage.asset(
                        AppImages.myContacts,
                        color: context.colorScheme.background,
                      ),
                    ),
                    const Gap(8),
                    InkWell(
                      onTap: () {
                        context.read<InboxListProvider>().onTapNotification();
                      },
                      child: Stack(
                        children: [
                          AppImage.asset(
                            AppImages.notifications,
                            color: context.colorScheme.background,
                          ),
                          if (context
                                  .watch<InboxListProvider>()
                                  .notificationCount >
                              0) ...[
                            Positioned(
                                top: 0,
                                right: 0,
                                child: CircleAvatar(
                                  backgroundColor: AppColor.red,
                                  radius: 8,
                                  child: Padding(
                                    padding: const EdgeInsets.all(1),
                                    child: Text(
                                      context
                                          .watch<InboxListProvider>()
                                          .setNotificationCount(context
                                              .read<InboxListProvider>()
                                              .notificationCount),
                                      style: context.textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: context.colorScheme.onPrimary,
                                          fontSize: context
                                                      .watch<
                                                          InboxListProvider>()
                                                      .setNotificationCount(context
                                                          .watch<
                                                              InboxListProvider>()
                                                          .notificationCount)
                                                      .length >
                                                  2
                                              ? 6
                                              : 8),
                                    ),
                                  ),
                                ))
                          ],
                        ],
                      ),
                    ),
                  ],
                  if (context
                      .watch<InboxListProvider>()
                      .selectedConversation
                      .isNullOrNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 16, left: 16),
                      child: InkWell(
                        onTap: () => context
                            .read<InboxListProvider>()
                            .showDeleteConfirmation(),
                        child: const AppImage.asset(
                          AppImages.delete,
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  if (context
                      .watch<InboxListProvider>()
                      .selectedConversation
                      .isNullOrNotEmpty)
                    InkWell(
                      onTap: () =>
                          context.read<InboxListProvider>().addArchiveChat(),
                      child: const AppImage.asset(
                        AppImages.archive,
                        color: AppColor.white,
                        fit: BoxFit.cover,
                        width: 20,
                        height: 20,
                      ),
                    ),
                ],
              ),
              if (Singletons.I.pref.isLogin) ...[
                PopupMenuButton(
                  padding: EdgeInsets.zero,
                  elevation: 10,
                  offset: const Offset(0, kToolbarHeight),
                  icon: const AppImage.asset(
                    AppImages.menuIcon,
                    height: 24,
                  ),
                  shape: const RoundedRectangleBorder(
                      side: BorderSide(color: AppColor.border)),
                  onSelected: (PopupMenuData item) async {
                    if (item.id == 1) {
                      context.read<InboxListProvider>().chatBackUp();
                    } else if (item.id == 2) {
                      final pickFile = await FilePicker.platform.pickFiles(
                        allowMultiple: false,
                      );
                      if (pickFile != null &&
                          pickFile.files.first.extension == 'sqlite') {
                        await context
                            .read<InboxListProvider>()
                            .chatBackUpImportHelper(
                                File(pickFile.files.first.path ?? ''))
                            .then((v) {
                          if (v) {
                            context
                                .read<InboxListProvider>()
                                .chatBackUpRestore();
                          }
                        });
                      } else {
                        Fluttertoast.showToast(
                            msg: 'File type is not supported!',
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            timeInSecForIosWeb: 1,
                            backgroundColor: context.theme.primaryColorDark,
                            textColor: Colors.white,
                            fontSize: 16.0);
                      }
                    }
                  },
                  itemBuilder: (ctx) => context
                      .read<InboxListProvider>()
                      .popUpMenu
                      .map(
                        (e) => PopupMenuItem(
                          enabled: true,
                          value: e,
                          child: Row(
                            children: [
                              AppImage.asset(
                                e.image,
                                color: e.id == 1
                                    ? context.colorScheme.primary
                                    : null,
                                fit: BoxFit.cover,
                              ),
                              const Gap(8),
                              Text(
                                e.name,
                                style: context.textTheme.labelLarge?.copyWith(
                                    fontSize: 14,
                                    color: context.colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
          body: SafeArea(
            child:
                Consumer<InboxListProvider>(builder: (context, value, child) {
              return value.searchChatList.isEmpty &&
                      value.chatListArchive.isEmpty &&
                      value.chatList.isEmpty
                  ?    //* Implemented Shimmer effect while data is not loading
                  ValueListenableBuilder<bool>(
                      valueListenable:
                          context.read<AppProvider>().isChatSyncing,
                      builder: (context, chatListLoading, _) {
                            if(chatListLoading){
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount: 15,
                                itemBuilder: (context,index){
                                return const ShimmerWidget();
                              });
                            }
                      return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                context.watch<InboxListProvider>().isBackUpAvailable
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 20),
                                        child: Column(
                                          children: [
                                            const AppImage.asset(
                                              AppImages.emptyBackupIcon,
                                              height: 135,
                                              width: 135,
                                              fit: BoxFit.cover,
                                            ),
                                            const Gap(16),
                                            TextButton(
                                                onPressed: () {
                                                  context
                                                      .read<InboxListProvider>()
                                                      .chatBackUpRestore();
                                                },
                                                child: Text(
                                                  S.of(context).restoreChatBackup,
                                                  style: context
                                                      .textTheme.titleLarge
                                                      ?.copyWith(
                                                          color: context
                                                              .colorScheme.primary,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 18),
                                                )),
                                          ],
                                        ),
                                      )
                                    //           : SizedBox(
                                    // height: MediaQuery.of(context).size.height * 0.5,
                                    // child: const Center(
                                    //     child: CircularProgressIndicator.adaptive()))
                                    : Text(
                                        S.of(context).noChatHistory,
                                        style: context.textTheme.displayMedium
                                            ?.copyWith(
                                                color: context
                                                    .colorScheme.onSurfaceVariant),
                                      ),
                              ],
                            ),
                          ),
                        );
                    }
                  )
                  : CustomScrollView(
                      slivers: [
                        if (value.isSearchEnable) ...[
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 16.0, left: 16, right: 16, top: 20),
                              child: TextField(
                                controller: context
                                    .watch<InboxListProvider>()
                                    .searchController,
                                textInputAction: TextInputAction.search,
                                onChanged: (value) {
                                  context
                                      .read<InboxListProvider>()
                                      .onSearchMessages(value);
                                },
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
                          ),
                        ],
                        if (context
                            .watch<InboxListProvider>()
                            .chatListArchive
                            .isNullOrNotEmpty) ...[
                          SliverHidedHeader(
                            child: Opacity(
                              opacity: context
                                      .watch<InboxListProvider>()
                                      .selectedConversation
                                      .isNotEmpty
                                  ? 0.2
                                  : 1,
                              child: ListTile(
                                onTap: () => context
                                    .read<InboxListProvider>()
                                    .navigateArchiveView(),
                                leading: const CircleAvatar(
                                  child: AppImage.asset(AppImages.archive,
                                      color: AppColor.white,
                                      height: 20,
                                      width: 20),
                                ),
                                title: Row(
                                  children: [
                                    Expanded(
                                        child: Text("Archived",
                                            style: context
                                                .textTheme.headlineLarge)),
                                    if (context
                                            .watch<NotificationCountProvider>()
                                            .notificationArchiveCount >
                                        0) ...[
                                      CircleAvatar(
                                        radius: 10,
                                        backgroundColor: AppColor.red,
                                        child: Text(
                                            "${context.watch<NotificationCountProvider>().notificationArchiveCount}",
                                            style: context.textTheme.bodyLarge
                                                ?.copyWith(
                                                    color: context
                                                        .colorScheme.onPrimary,
                                                    fontSize: 10)),
                                      )
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],

                        //* Implemented Shimmer effect while data is not loading
                        ValueListenableBuilder<bool>(
                            valueListenable:
                                context.read<AppProvider>().isChatSyncing,
                            builder: (context, chatListLoading, _) {
                              return SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                      childCount: chatListLoading
                                          ? 15
                                          : value.searchChatList.length,
                                      (context, index) {
                                if (chatListLoading) {
                                  return const ShimmerWidget();
                                } else {
                                  var inboxDetail = value.searchChatList[index];
                                  print("inboxDetail Message Data:");
                                  bool isReceived =
                                      Singletons.I.pref.userData?.id !=
                                          inboxDetail.messageSenderId;

                                  bool lastMsgSeen =
                                      inboxDetail.unreadCount > 0;

                                  getGroupMessage() {
                                    print(
                                        "${inboxDetail.message} get group messsage fxn getGroup Fxn error.....................");
                                    try {
                                      GroupTextMessageData
                                          groupTextMessageData =
                                          GroupTextMessageData.fromJson(
                                              jsonDecode(
                                                  inboxDetail.message ?? ""));

                                      return formatMessage(
                                          groupTextMessageData.message ?? "");
                                      // return groupTextMessageData.message ?? "";
                                    } on FormatException catch (e) {
                                      print(
                                          'The provided string is not valid JSON: ${inboxDetail.message}');
                                      return inboxDetail.message ?? "";
                                    }
                                  }

                                  getMessage(
                                      {required int msgType,
                                      required int convType}) {
                                    // return msgType == MessageType.text.index + 1 ? inboxDetail.message : context.read<InboxListProvider>().getLastMessage(inboxDetail);
                                    return context
                                        .read<InboxListProvider>()
                                        .getLastMessage(inboxDetail);
                                  }

                                  messageTypeMassage(
                                      {required int msgType,
                                      required int convType}) {
                                    print(
                                        "${msgType},msgtypeeeeeeee------------------------------eeeee");
                                    print(
                                        "${convType},convType------------------------------eeeee");
                                    //Log.success("MESSAGE_TYPE ${msgType} ${MessageType.groupAction.index + 1}");
                                    if (inboxDetail.active == false &&
                                        msgType !=
                                            MessageType.groupAction.index + 1 &&
                                        convType == 2) {
                                      print(
                                          "${MessageType.groupAction.index},MessageType.groupAct-ffffffffffffffffffffffffffffffffffffffff---------------------xMessageType.groupAction.index");
                                      return S
                                          .of(context)
                                          .conversationHasBeenClosed;
                                    } else if ((inboxDetail.reaction ?? "[]") !=
                                        "[]") {
                                      print(
                                          "${inboxDetail.reaction},inboxDetail.reactioninboxDe---------------------tail.reaction");
                                      var dataList = jsonDecode(
                                          inboxDetail.reaction ?? "");
                                      dataList = (dataList as List)
                                          .map((e) => ReactionData.fromJson(e))
                                          .toList();
                                      if (dataList.isNotEmpty) {
                                        if (inboxDetail.convType ==
                                            ConvType.user.index + 1) {
                                          if (dataList.last.reactionById ==
                                              Singletons.I.pref.userData?.id) {
                                            return "you reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          } else {
                                            return "reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          }
                                        } else if (inboxDetail.convType ==
                                            ConvType.business.index + 1) {
                                          if (dataList.last.reactionById ==
                                              Singletons.I.pref.userData?.id) {
                                            return "you reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          } else {
                                            return "${dataList.last.reactionByName} reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          }
                                        } else {
                                          if (dataList.last.reactionById ==
                                              Singletons.I.pref.userData?.id) {
                                            return "you reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          } else {
                                            return "${dataList.last.reactionByName} reacted ${dataList.last.reactionEmoji} to : \"${getMessage(msgType: msgType, convType: convType)}\"";
                                          }
                                        }
                                      } else {
                                        if (msgType ==
                                            MessageType.text.index + 1) {
                                          print(
                                              "I am Here--------------------");
                                          return inboxDetail.message ?? "";
                                        } else {
                                          print(
                                              "I am Here else--------------------");
                                          return getGroupMessage();
                                        }
                                      }
                                    } else if (msgType ==
                                            MessageType.text.index + 1 &&
                                        convType == ConvType.group.index + 1) {
                                      return getGroupMessage();
                                    } else if (msgType ==
                                        MessageType.text.index + 1) {
                                      return formatMessage(
                                          inboxDetail.message ?? "");
                                    } else if (msgType ==
                                        MessageType.image.index + 1) {
                                      return S.of(context).image;
                                    } else if (msgType ==
                                        MessageType.audio.index + 1) {
                                      return S.of(context).audio;
                                    } else if (msgType ==
                                        MessageType.video.index + 1) {
                                      return S.of(context).video;
                                    } else if (msgType ==
                                        MessageType.document.index + 1) {
                                      return S.of(context).document;
                                    } else if (msgType ==
                                        MessageType.location.index + 1) {
                                      return S.of(context).location;
                                    } else if (msgType ==
                                        MessageType.contact.index + 1) {
                                      return S.of(context).contact;
                                    } else if (msgType ==
                                        MessageType.voice.index + 1) {
                                      return S.of(context).voiceNote;
                                    } else if (msgType ==
                                        MessageType.groupAction.index + 1) {
                                      AddRemoveMemberData addRemoveMemberData =
                                          AddRemoveMemberData.fromJson(
                                              jsonDecode(
                                                  inboxDetail.message ?? ""));
                                      return getAddRemoveUserName(
                                          addRemoveMemberData);
                                    } else {
                                      // return 'inboxDetail.message ' ?? "";
                                      //* Instead static value show no previous messages
                                      return 'no previous message';
                                    }
                                  }

                                  return Column(
                                    children: [
                                      if (/*index == 0 || */ (inboxDetail
                                                  .chatCategory ??
                                              "")
                                          .isNotEmpty) ...[
                                        const Gap(10),
                                      ],
                                      ListTile(
                                        onTap: () {
                                          if (context
                                              .read<InboxListProvider>()
                                              .selectedConversation
                                              .isNullOrNotEmpty) {
                                            context
                                                .read<InboxListProvider>()
                                                .archiveSelection(
                                                    index: index,
                                                    inboxDetails: inboxDetail);
                                          } else {
                                            context
                                                .read<InboxListProvider>()
                                                .onChatTap(
                                                    inboxDetails: inboxDetail);
                                          }
                                        },
                                        onLongPress: () {
                                          context
                                              .read<InboxListProvider>()
                                              .archiveSelection(
                                                  index: index,
                                                  inboxDetails: inboxDetail);
                                        },
                                        horizontalTitleGap: 12,
                                        tileColor: inboxDetail.isArchiveSelected
                                            ? context.colorScheme.primary
                                                .withOpacity(0.2)
                                            : null,
                                        leading: Stack(
                                          children: [
                                            /*Material(
                                    type: MaterialType.transparency,
                                    borderRadius: BorderRadius.circular(100),
                                    clipBehavior: Clip.hardEdge,
                                    child: InkWell(
                                      onTap: () {
                                        if (inboxDetail.user?.image?.isNotEmpty ?? false) {
                                          context.read<InboxListProvider>().openProfileImage(inboxDetail.user?.image ?? "");
                                        }
                                      },
                                      child: getImage(inboxDetail),
                                    ),
                                  ),*/
                                            ClipRRect(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: (inboxDetail
                                                                .groupData
                                                                ?.isEvent ??
                                                            false)
                                                        ? 0
                                                        : 0),
                                                child: getImage(inboxDetail),
                                              ),
                                            ),
                                            if (inboxDetail.online == true)
                                              Positioned(
                                                right: 0,
                                                bottom: 0,
                                                child: Transform.translate(
                                                  offset: const Offset(3, 4),
                                                  child: Container(
                                                    height: 20,
                                                    padding:
                                                        const EdgeInsetsDirectional
                                                            .all(6),
                                                    decoration: BoxDecoration(
                                                        color: AppColor
                                                            .green.shade600,
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                            color:
                                                                AppColor.white,
                                                            width: 2)),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                        title: Text(
                                          context
                                              .read<InboxListProvider>()
                                              .getName(inboxDetail),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            if (/*inboxDetail.convType == ConvType.business.index+1 && */ (inboxDetail
                                                        .chatCategory ??
                                                    "")
                                                .isNotEmpty) ...[
                                              Text(
                                                inboxDetail.chatCategory ?? "",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      fontSize: 15,
                                                      color: context
                                                          .colorScheme.primary,
                                                      fontWeight: lastMsgSeen
                                                          ? FontWeight.w600
                                                          : FontWeight.w400,
                                                    ),
                                              ),
                                            ],
                                            Text(
                                              // 'Last Message',
                                              /*(!context.read<InboxListProvider>().isMyGrp(index) && (inboxDetail.message ?? "").isEmpty && (inboxDetail.type == ConvType.group.index + 1))
                                            ? S.of(context).youreNoLongerAParticipant
                                            : */
                                              (inboxDetail.blockedByMe == 1)
                                                  ? S
                                                      .of(context)
                                                      .youHaveBlockedThisUser
                                                  : inboxDetail.blockedByThem ==
                                                          1
                                                      ? S
                                                          .of(context)
                                                          .youHaveBeenBlockedByThisUser
                                                      : inboxDetail.typing ==
                                                              true
                                                          ? inboxDetail.typingBy
                                                                  .isEmpty
                                                              ? S
                                                                  .of(context)
                                                                  .typing
                                                              : "${inboxDetail.typingBy} is typing..."
                                                          : inboxDetail
                                                                      .deletedStatus ==
                                                                  DeleteStatus
                                                                      .deleteForEveryOne
                                                                      .index
                                                              ? S
                                                                  .of(context)
                                                                  .thisMessageWasDeleted
                                                              : messageTypeMassage(
                                                                  msgType:
                                                                      inboxDetail
                                                                              .msgType ??
                                                                          0,
                                                                  convType:
                                                                      inboxDetail
                                                                              .convType ??
                                                                          0),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontSize: 15,
                                                    color: /*(!context.read<InboxListProvider>().isMyGrp(index) && (inboxDetail.type == ConvType.group.index + 1))
                                                  ? AppColor.grey.shade400
                                                  : */
                                                        inboxDetail.typing ==
                                                                true
                                                            ? context
                                                                .colorScheme
                                                                .primary
                                                            : lastMsgSeen
                                                                ? AppColor.grey
                                                                    .shade900
                                                                : AppColor.grey
                                                                    .shade300,
                                                    fontWeight: lastMsgSeen
                                                        ? FontWeight.w600
                                                        : FontWeight.w400,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        trailing: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                                      .read<InboxListProvider>()
                                                      .getLastMessageTime(
                                                          inboxDetail
                                                              .messageDate!),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontSize: 14,
                                                    color:
                                                        AppColor.grey.shade400,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                            const Gap(4),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                if (inboxDetail.mute ??
                                                    false) ...[
                                                  Icon(Icons.volume_off,
                                                      color: AppColor
                                                          .grey.shade300,
                                                      size: 15),
                                                  const Gap(4),
                                                ],
                                                if (inboxDetail.unreadCount ==
                                                    0) ...[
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
                                                    backgroundColor: context
                                                        .colorScheme.primary,
                                                    maxRadius: 15,
                                                    minRadius: 5,
                                                    child: Text(
                                                      //"99+",
                                                      inboxDetail.unreadCount >
                                                              99
                                                          ? "99+"
                                                          : inboxDetail
                                                              .unreadCount
                                                              .toString(),
                                                      //context.watch<ChatProvider>().chatList[index].unreadCount.toString(),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .labelSmall!
                                                          .copyWith(
                                                              color: context
                                                                  .colorScheme
                                                                  .surface),
                                                    ),
                                                  )
                                                ]
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      if ((inboxDetail.chatCategory ?? "")
                                          .isNotEmpty) ...[
                                        const Gap(10),
                                      ],
                                    ],
                                  );
                                }
                              }));
                            })
                      ],
                    );
            }),
          ),
          floatingActionButton: Container(
            margin: EdgeInsetsDirectional.only(
                bottom: context.mediaQueryPadding.bottom),
            child: FloatingActionButton(
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusDirectional.circular(30)),
              onPressed: () {
                if (Singletons.I.pref.isLogin) {
                  context.read<InboxListProvider>().openNewChat();
                } else {
                  showDialog(
                    context: context,
                    builder: (ctx) => const LoginDialog(),
                  );
                }
              },
              child: Container(
                height: 46,
                width: 46,
                padding: const EdgeInsetsDirectional.all(12),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const AppImage.asset(AppImages.allChat),
              ),
            ),
          )),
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
            : InkWell(
                onTap: () {
                  context
                      .read<InboxListProvider>()
                      .openProfileImage(inboxDetail.user?.image ?? "");
                },
                child: AppImage.circleNetwork(
                  Singletons.I.environment.config.imageUrl +
                      (inboxDetail.user?.image ?? ""),
                  size: 46,
                  fit: BoxFit.cover,
                ),
              );

      case 2:
        return inboxDetail.business?.image?.isNullOrEmpty ?? true
            ? const AppImage.circleAsset(
                AppImages.userPlaceholder,
                size: 46,
                fit: BoxFit.cover,
              )
            : InkWell(
                onTap: () {
                  context
                      .read<InboxListProvider>()
                      .openProfileImage(inboxDetail.business?.image ?? "");
                },
                child: AppImage.circleNetwork(
                  // Singletons.I.environment.config.imageUrl + (inboxDetail.business?.image ?? ""),
                  getBusinessUserImage(inboxDetail),
                  size: 46,
                  fit: BoxFit.cover,
                ),
              );
      case 3:
        return inboxDetail.groupData?.image?.isNullOrEmpty ?? true
            ? AppImage.circleAsset(
                (inboxDetail.groupData?.isEvent ?? false)
                    ? AppImages.eventPngPlaceholder
                    : AppImages.userPlaceholder,
                size: /*(inboxDetail.groupData?.isEvent ?? false) ? 50 : */ 46,
                fit: BoxFit.cover,
              )
            : GestureDetector(
                onTap: () {
                  context
                      .read<InboxListProvider>()
                      .openProfileImage(inboxDetail.groupData?.image ?? "");
                },
                child: AppImage.circleNetwork(
                  Singletons.I.environment.config.imageUrl +
                      (inboxDetail.groupData?.image ?? ""),
                  size: 46,
                  fit: BoxFit.cover,
                  placeHolder: (inboxDetail.groupData?.isEvent ?? false)
                      ? AppImages.eventPngPlaceholder
                      : AppImages.userPlaceholder,
                ),
              );
    }
  }
}

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: const CircleAvatar(
              radius:
                  24.0, // Adjust based on your design
              backgroundColor: Colors.white,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                height: 14.0,
                width: 14.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey[100]!,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      title: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 16.0,
          width: double.infinity,
          color: Colors.white,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8.0),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 14.0,
              width: 200.0,
              color: Colors.white,
            ),
          ),
        ],
      ),
      trailing: Column(
        crossAxisAlignment:
            CrossAxisAlignment.end,
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 16.0,
              width: 40.0,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8.0),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 14.0,
              width: 20.0,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
