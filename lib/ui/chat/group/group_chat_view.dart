import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/main.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/flow_shadder.dart';
import 'package:beemz/ui/chat/global.dart';
import 'package:beemz/ui/chat/group/widgets/group_flutter_mentions_widget.dart';
import 'package:beemz/ui/chat/group_chat_details/group_chat_details_view.dart';
import 'package:beemz/ui/chat/model/media_file_model.dart';
import 'package:beemz/ui/chat/normal/asset_audio_player_widget.dart';
import 'package:beemz/ui/chat/normal/chat_contact/send_chat_contact_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/chat/normal/share_message/share_message_view.dart';
import 'package:beemz/ui/chat/reply_new_message.dart';
import 'package:beemz/ui/chat/widgets/selected_attachment_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/delete_messgae_dialog.dart';
import 'package:beemz/widgets/lottie.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart' as ext;
import 'package:data/data.dart';
import 'package:drift/drift.dart' as dr;
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart' as fc;
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:provider/provider.dart';
// import 'package:record/record.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:background_downloader/background_downloader.dart'
    as background_downloader; 

import '../chat_lib.dart';

part 'group_chat_provider.dart';

class GroupChatView extends StatefulWidget {
  const GroupChatView({super.key});

  static const String routeName = "groupChatView";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as InboxDetails;

    return ChangeNotifierProvider(
      create: (context) => GroupChatProvider(context, argument),
      child: const GroupChatView(),
    );
  }

  @override
  State<GroupChatView> createState() => _GroupChatViewState();
}

class _GroupChatViewState extends State<GroupChatView>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  List<Members> groupMembers = [];

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    context.read<GroupChatProvider>().getGroupMember();
  }

  // // /// Process the user tapping on a notification by printing a message
  // void myNotificationTapCallback(background_downloader.Task task,
  //     background_downloader.NotificationType notificationType) {
  //   debugPrint(
  //       'Tapped notification $notificationType for taskId ${task.taskId}');
  // }


  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<GroupChatProvider>(context);

    var placeholder = CircleAvatar(
      radius: 24,
      child: AppImage.squareAsset(
        AppImages.userPlaceholder,
        size: 32,
        fit: BoxFit.cover,
        color: context.colorScheme.surfaceVariant,
      ),
    );

    return WillPopScope(
      onWillPop: () async {
        if (context.read<GroupChatProvider>().isLongPress) {
          context.read<GroupChatProvider>().onLongPress(isMessage: false);
          return false;
        } else {
          context.read<GroupChatProvider>().setEmpty();
          Navigator.pop(context, true);
          return true;
        }
      },
      child:
          Consumer<GroupChatProvider>(builder: (context, groupChatProvider, _) {
        // print(
        //     '++++++ ++ +======== > DATATA : ${groupChatProvider.groupMember.admins?[1].name}');
        print(
            '++++++ ++ +======== > FInal DATATA : ${groupChatProvider.allAdminAndMemberData}');
        return Scaffold(
          backgroundColor: AppColor.chatBackGround,
          appBar: context.read<GroupChatProvider>().isLongPress
              ? AppBar(
                  leading: const BackIcon(),
                  title: Text(
                    "${context.read<GroupChatProvider>().selectedCount} selected",
                    style: context.textTheme.displayMedium?.copyWith(
                        color: context.colorScheme.onPrimary, fontSize: 18),
                  ),
                  actions: [
                    if (context.read<GroupChatProvider>().isEdit) ...[
                      InkWell(
                        onTap: () {
                          context.read<GroupChatProvider>().onTapEditIcon();
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(
                            top: 12,
                            right: 12,
                            bottom: 12,
                          ),
                          child: AppImage.asset(
                            AppImages.editIcon,
                          ),
                        ),
                      ),
                    ],
                    // if(context.read<GroupChatProvider>().isDeleteForThem)...[
                    InkWell(
                      onTap: () {
                        context.read<GroupChatProvider>().onTapDeleteIcon();
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 12,
                          right: 12,
                          bottom: 12,
                        ),
                        child: AppImage.asset(
                          AppImages.delete,
                          color: context.colorScheme.background,
                          height: 20,
                        ),
                      ),
                    ),
                    // ],
                    if (context
                        .read<GroupChatProvider>()
                        .isOnlyMessageCopy) ...[
                      InkWell(
                        onTap: () {
                          context.read<GroupChatProvider>().copyToClipBoard();
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(
                            top: 12,
                            right: 12,
                            bottom: 12,
                          ),
                          child: AppImage.asset(
                            AppImages.copy,
                          ),
                        ),
                      ),
                    ],
                    if (context.read<GroupChatProvider>().isForward) ...[
                      InkWell(
                        onTap: () {
                          context.read<GroupChatProvider>().getInboxList();
                        },
                        child: const Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                              right: 12,
                              bottom: 12,
                            ),
                            child: AppImage.asset(AppImages.shareMessage)),
                      ),
                    ],
                  ],
                )
              : AppBar(
                  leading: BackIcon(
                    onPressed: () {
                      context.read<GroupChatProvider>().setEmpty();
                      Navigator.of(context).pop(true);
                    },
                  ),
                  title: Row(
                    children: [
                      Container(
                        padding:
                            const EdgeInsetsDirectional.only(top: 7, bottom: 7),
                        child: Stack(
                          children: [
                            Material(
                              type: MaterialType.transparency,
                              borderRadius: BorderRadius.circular(50),
                              clipBehavior: Clip.hardEdge,
                              child: context
                                      .watch<GroupChatProvider>()
                                      .group
                                      .image
                                      .isNullOrEmpty
                                  ? const AppImage.circleAsset(
                                      AppImages.userPlaceholder,
                                      size: 46,
                                      fit: BoxFit.cover,
                                    )
                                  : InkWell(
                                      onTap: () {
                                        context
                                            .read<GroupChatProvider>()
                                            .openProfileImage(context
                                                    .watch<GroupChatProvider>()
                                                    .group
                                                    .image ??
                                                "");
                                      },
                                      child: AppImage.circleNetwork(
                                        Singletons
                                                .I.environment.config.imageUrl +
                                            context
                                                .watch<GroupChatProvider>()
                                                .group
                                                .image!,
                                        size: 46,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                            ),
                            if (context
                                    .watch<GroupChatProvider>()
                                    .inboxDetails
                                    .online ==
                                true)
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
                      ),
                      const Gap(10),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            if (!initialState.isGrpDeleted) {
                              print('=========><><><>>.. Not deleted');
                              context.read<GroupChatProvider>().onViewProfile();
                            } else {
                              //* Display snackbar if group has been deleted..
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Group has been deleted'),
                                  padding: EdgeInsets.all(16),
                                ),
                              );
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                8, 16, 8, 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  context
                                      .watch<GroupChatProvider>()
                                      .getChatName(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color: context.colorScheme.onPrimary),
                                ),
                                Text(
                                  context.watch<GroupChatProvider>().isTyping
                                      ? "${context.watch<GroupChatProvider>().typingBy} is typing..."
                                      : context
                                              .watch<GroupChatProvider>()
                                              .group
                                              .description ??
                                          "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                      color: context.colorScheme.onPrimary),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Selector<GroupChatProvider, bool>(
                        selector: (p0, p1) => p1.isSearchEnable,
                        builder: (cntx, value, child) {
                          return InkWell(
                            onTap: () {
                              context.read<GroupChatProvider>().searchEnable();
                            },
                            child: AppImage.asset(
                              value ? AppImages.btnClose : AppImages.search,
                              width: 30,
                              height: 30,
                              color: AppColor.white,
                            ),
                          );
                        }),
                    Theme(
                      data: ThemeData.from(
                          useMaterial3: false,
                          colorScheme: context.colorScheme),
                      child: PopupMenuButton<int>(
                        onSelected: (index) {
                          if (index == 2) {
                            context.read<GroupChatProvider>().onTapMuteChat();
                          } else if (index == 3) {
                            //TODO : confirm group id
                            context.read<GroupChatProvider>().openRepostAnIssue(
                                context.read<GroupChatProvider>().group.id);
                          } else if (index == 4) {
                            context.read<GroupChatProvider>().onTapClearChat();
                          } else if (index == 5) {
                            context
                                .read<GroupChatProvider>()
                                .onDeleteMessages();
                          }
                        },
                        itemBuilder: (context) => [
                          if (initialState.isGrpActive) ...[
                            PopupMenuItem(
                              value: 2,
                              child: Row(
                                children: [
                                  Icon(Icons.volume_off,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      size: 15),
                                  const Gap(
                                    10,
                                  ),
                                  Text(
                                    (context
                                                .read<GroupChatProvider>()
                                                .inboxDetails
                                                .mute ??
                                            false)
                                        ? S.of(context).unmute
                                        : S.of(context).mute,
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(
                                            fontSize: 14,
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            ),
                          ],
                          PopupMenuItem(
                            value: 3,
                            child: Row(
                              children: [
                                Icon(Icons.report_problem,
                                    color: context.colorScheme.onSurfaceVariant,
                                    size: 15),
                                const Gap(
                                  10,
                                ),
                                Text(
                                  S.of(context).titleReportAnIssue,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      fontSize: 14,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600),
                                )
                              ],
                            ),
                          ),
                          if (initialState.isGrpActive) ...[
                            PopupMenuItem(
                              value: 4,
                              child: Row(
                                children: [
                                  Icon(Icons.clear,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      size: 15),
                                  const Gap(
                                    10,
                                  ),
                                  Text(
                                    S.of(context).clearChat,
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(
                                            fontSize: 14,
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            ),
                          ],
                          if (((context
                                          .read<GroupChatProvider>()
                                          .inboxDetails
                                          .admins ??
                                      [])
                                  .where((element) =>
                                      element.id ==
                                      Singletons.I.pref.userData?.id)
                                  .toList()
                                  .isNotEmpty) &&
                              context
                                  .read<GroupChatProvider>()
                                  .listMessages
                                  .isNotEmpty &&
                              !context.read<GroupChatProvider>().isGrpDeleted &&
                              initialState.isGrpActive) ...[
                            PopupMenuItem(
                              value: 5,
                              child: Row(
                                children: [
                                  const Icon(Icons.delete_forever,
                                      color: AppColor.error, size: 15),
                                  const Gap(
                                    10,
                                  ),
                                  Text(
                                    "delete chat",
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(
                                            fontSize: 14,
                                            color: AppColor.error,
                                            fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ],
                        offset: const Offset(0, 50),
                        color: context.colorScheme.surface,
                        elevation: 5,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: AppImage.asset(AppImages.menuIcon),
                        ),
                      ),
                    ),
                  ],
                ),
          bottomNavigationBar: initialState.inboxDetails.blockedByMe == 0 &&
                  initialState.inboxDetails.blockedByThem == 0
              ? !(initialState.isMyGrp)
                  ? Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16,
                          16 + MediaQuery.of(context).padding.bottom),
                      child: Text(
                        S.of(context).youreNoLongerAParticipant,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : initialState.isGrpDeleted
                      ? Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16,
                              16 + MediaQuery.of(context).padding.bottom),
                          child: const Text(
                            "group has been deleted",
                            textAlign: TextAlign.center,
                          ),
                        )
                      : initialState.isGrpActive
                          ? BottomAppBar(
                              elevation: 0,
                              child: AnimatedPadding(
                                duration: const Duration(milliseconds: 100),
                                padding: EdgeInsets.fromLTRB(
                                    16, 8, 16, 8 + context.bottomInset),
                                child: Consumer<GroupChatProvider>(
                                  builder: (context, value, child) {
                                    return Material(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(24)),
                                      color: value.isReply
                                          ? AppColor.white
                                          : AppColor.chatBackGround,
                                      child: ValueListenableBuilder(
                                          valueListenable: context
                                              .watch<GroupChatProvider>()
                                              .isConfirmation,
                                          builder:
                                              (context, isConfirmation, _) {
                                            return Padding(
                                              padding: EdgeInsets.all(
                                                  value.isReply ? 16 : 0),
                                              child: (groupChatProvider
                                                      .isConfirmation.value)
                                                  ? ValueListenableBuilder(
                                                      valueListenable:
                                                          groupChatProvider
                                                              .audioFilePath,
                                                      builder: (context,
                                                          audioPath, _) {
                                                        return ValueListenableBuilder(
                                                            valueListenable:
                                                                groupChatProvider
                                                                    .audioFileDuration,
                                                            builder: (context,
                                                                audioDuration,
                                                                _) {
                                                              return Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                  vertical: 10,
                                                                  horizontal:
                                                                      15,
                                                                ),
                                                                width: groupChatProvider
                                                                    .timerWidth,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30),
                                                                  color: context
                                                                      .colorScheme
                                                                      .surface,
                                                                ),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    if (groupChatProvider
                                                                            .isReply ==
                                                                        true) ...[
                                                                      ReplyNewMessageWidget(
                                                                          message: groupChatProvider
                                                                              .replyMessage!,
                                                                          isReceived: groupChatProvider.replyMessage?.senderId !=
                                                                              Singletons
                                                                                  .I.pref.userData?.id,
                                                                          onCancelReply:
                                                                              () {
                                                                            groupChatProvider.closeReplyMode();
                                                                          }),
                                                                    ],
                                                                    //* Audio file view before sending
                                                                    AssetAudioPlayerWidget(
                                                                        audioFilePath:
                                                                            groupChatProvider.audioFilePath.value ??
                                                                                '',
                                                                        onAudioCancelTap:
                                                                            () {
                                                                          groupChatProvider
                                                                              .onAudioCancel();
                                                                        }),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Expanded(
                                                                          flex:
                                                                              5,
                                                                          child:
                                                                              GroupFlutterMentionsWidget(
                                                                            flutterMentionsKey:
                                                                                groupChatProvider.textFormFieldKey,
                                                                            mentioneUserData:
                                                                                groupChatProvider.allAdminAndMemberData,
                                                                            groupChatProvider:
                                                                                groupChatProvider,
                                                                          ),
                                                                        ),
                                                                        const SizedBox(
                                                                          width:
                                                                              10,
                                                                        ),
                                                                        CircleAvatar(
                                                                          child:
                                                                              IconButton(
                                                                            onPressed:
                                                                                () async {
                                                                              if (groupChatProvider.audioFilePath.value.isEmptyOrNull) {
                                                                                groupChatProvider.onSendMessageButtonTap();
                                                                              } else {
                                                                                groupChatProvider.onTapButtonRecord(groupChatProvider.audioFilePath.value ?? '', groupChatProvider.audioFileDuration.value ?? '', (groupChatProvider.textFormFieldKey.currentState?.controller?.text ?? '').trim());
                                                                              }
                                                                            },
                                                                            icon:
                                                                                const Icon(
                                                                              Icons.send,
                                                                            ),
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            });
                                                      })
                                                  : Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        if (value.isReply ==
                                                            true) ...[
                                                          ReplyNewMessageWidget(
                                                              message: value
                                                                  .replyMessage!,
                                                              isReceived: value
                                                                      .replyMessage
                                                                      ?.senderId !=
                                                                  Singletons
                                                                      .I
                                                                      .pref
                                                                      .userData
                                                                      ?.id,
                                                              onCancelReply:
                                                                  () {
                                                                context
                                                                    .read<
                                                                        GroupChatProvider>()
                                                                    .closeReplyMode();
                                                              }),
                                                        ],
                                                        const Gap(8),
                                                        value
                                                                .selectedMediaFileModel
                                                                .selectedLocalFiles
                                                                .isNotEmpty
                                                            ? SelectedAttachmentView(
                                                                selectedMediaFileModel:
                                                                    value
                                                                        .selectedMediaFileModel,
                                                                callback: () {
                                                                  value
                                                                      .notifyListeners();
                                                                },
                                                              )
                                                            : const SizedBox
                                                                .shrink(),
                                                        const Gap(8),
                                                        if (!context
                                                            .watch<
                                                                GroupChatProvider>()
                                                            .emojiShowing) ...[
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                flex: 5,
                                                                child:
                                                                    //                       TextField(
                                                                    //                     controller: context
                                                                    //                         .watch<
                                                                    //                             GroupChatProvider>()
                                                                    //                         .textFormFieldKey
                                                                    //                         .currentState
                                                                    //                         ?.controller,
                                                                    //                     style: const TextStyle(
                                                                    //                         fontSize:
                                                                    //                             14,
                                                                    //                         color: AppColor
                                                                    //                             .textPrimary,
                                                                    //                         fontWeight:
                                                                    //                             FontWeight.w500),
                                                                    //                     minLines:
                                                                    //                         1,
                                                                    //                     maxLines:
                                                                    //                         3,
                                                                    //                     maxLength:
                                                                    //                         10000,
                                                                    //                     decoration:
                                                                    //                         InputDecoration(
                                                                    //                       counterText:
                                                                    //                           "",
                                                                    //                       contentPadding: const EdgeInsetsDirectional
                                                                    //                           .only(
                                                                    //                           start:
                                                                    //                               28,
                                                                    //                           end:
                                                                    //                               0,
                                                                    //                           top:
                                                                    //                               20,
                                                                    //                           bottom:
                                                                    //                               20),
                                                                    //                       border:
                                                                    //                           OutlineInputBorder(
                                                                    //                         borderRadius:
                                                                    //                             BorderRadius.circular(30),
                                                                    //                         borderSide: BorderSide(
                                                                    //                             color: context.colorScheme.outline,
                                                                    //                             width: 1),
                                                                    //                       ),
                                                                    //                       enabledBorder:
                                                                    //                           OutlineInputBorder(
                                                                    //                         borderRadius:
                                                                    //                             BorderRadius.circular(30),
                                                                    //                         borderSide: BorderSide(
                                                                    //                             color: context.colorScheme.outline,
                                                                    //                             width: 1),
                                                                    //                       ),
                                                                    //                       focusedBorder:
                                                                    //                           OutlineInputBorder(
                                                                    //                         borderRadius:
                                                                    //                             BorderRadius.circular(30),
                                                                    //                         borderSide:
                                                                    //                             BorderSide(color: context.theme.primaryColor),
                                                                    //                       ),
                                                                    //                       hintText: context
                                                                    //                           .l10n
                                                                    //                           .writeAMessage,
                                                                    //                       /*prefixIcon: InkWell(
                                                                    //                         splashColor: Colors.transparent,
                                                                    //                         onTap: () {},
                                                                    //                         child: const Padding(
                                                                    //                           padding: EdgeInsetsDirectional.all(12),
                                                                    //                           child: AppImage.asset(
                                                                    // AppImages.chatEmoji,
                                                                    // fit: BoxFit.cover,
                                                                    // height: 10,
                                                                    //                           ),
                                                                    //                         ),
                                                                    //                       ),*/
                                                                    //                       suffixIcon: context.read<GroupChatProvider>().isAttachmentSending
                                                                    //                           ? Transform.rotate(
                                                                    //                               angle: -3 * pi / 4,
                                                                    //                               child: Icon(Icons.attachment, color: AppColor.colorGrey.withOpacity(0.5)),
                                                                    //                             )
                                                                    //                           /*AppImage.asset(
                                                                    //                     AppImages.chatAttachment,
                                                                    //                     height: 24,
                                                                    //                     color: AppColor.colorGrey.withOpacity(0.5),
                                                                    //                   )*/
                                                                    //                           : Theme(
                                                                    //                               data: ThemeData.from(useMaterial3: false, colorScheme: context.colorScheme),
                                                                    //                               child: PopupMenuButton(
                                                                    //                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                                    //                                 child: Transform.rotate(
                                                                    //                                   angle: -3 * pi / 4,
                                                                    //                                   child: Icon(Icons.attachment, color: AppColor.colorGrey.withOpacity(0.5)),
                                                                    //                                 )
                                                                    //                                 /*const AppImage.asset(
                                                                    //                         AppImages.chatAttachment,
                                                                    //                         height: 24,
                                                                    //                       )*/
                                                                    //                                 ,
                                                                    //                                 onSelected: (PopupMenuData item) {
                                                                    //                                   context.read<GroupChatProvider>().selectAttachment(item.id);
                                                                    //                                 },
                                                                    //                                 itemBuilder: (ctx) => context
                                                                    //                                     .read<GroupChatProvider>()
                                                                    //                                     .popUpMenu
                                                                    //                                     .map(
                                                                    //                                       (e) => PopupMenuItem(
                                                                    //                                         enabled: true,
                                                                    //                                         value: e,
                                                                    //                                         child: Row(
                                                                    //                                           children: [
                                                                    //                                             AppImage.asset(
                                                                    //                                               e.image,
                                                                    //                                               color: context.colorScheme.onSurfaceVariant,
                                                                    //                                               fit: BoxFit.cover,
                                                                    //                                               height: 15,
                                                                    //                                               width: 15,
                                                                    //                                             ),
                                                                    //                                             const Gap(8),
                                                                    //                                             Text(
                                                                    //                                               e.name,
                                                                    //                                               style: context.textTheme.labelLarge?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                                                                    //                                             ),
                                                                    //                                           ],
                                                                    //                                         ),
                                                                    //                                       ),
                                                                    //                                     )
                                                                    //                                     .toList(),
                                                                    //                               ),
                                                                    //                             ),
                                                                    //                     ),
                                                                    //                     onTap:
                                                                    //                         () {
                                                                    //                       context
                                                                    //                           .read<GroupChatProvider>()
                                                                    //                           .setFocus();
                                                                    //                     },
                                                                    //                     onChanged: context
                                                                    //                         .read<
                                                                    //                             GroupChatProvider>()
                                                                    //                         .onChangeValue,
                                                                    //                     onSubmitted:
                                                                    //                         (value) {
                                                                    //                       context
                                                                    //                           .read<GroupChatProvider>()
                                                                    //                           .onSendMessageButtonTap();
                                                                    //                     },
                                                                    //                     keyboardType:
                                                                    //                         TextInputType
                                                                    //                             .text,
                                                                    //                     textInputAction:
                                                                    //                         TextInputAction
                                                                    //                             .send,
                                                                    //                   ),
                                                                    GroupFlutterMentionsWidget(
                                                                  flutterMentionsKey:
                                                                      groupChatProvider
                                                                          .textFormFieldKey,
                                                                  mentioneUserData:
                                                                      groupChatProvider
                                                                          .allAdminAndMemberData,
                                                                  groupChatProvider:
                                                                      groupChatProvider,
                                                                ),
                                                              ),
                                                              const Gap(6),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Consumer<
                                                                    GroupChatProvider>(
                                                                  builder:
                                                                      (context,
                                                                          value,
                                                                          child) {
                                                                    return value.isSelfTyping ||
                                                                            value
                                                                                .selectedMediaFileModel.selectedLocalFiles.isNotEmpty /*|| !value.isRecording*/
                                                                        ? InkWell(
                                                                            onTap:
                                                                                context.watch<GroupChatProvider>().onSendMessageButtonTap,
                                                                            child:
                                                                                CircleAvatar(
                                                                              maxRadius: 25,
                                                                              backgroundColor: context.colorScheme.primary,
                                                                              child: AnimatedBuilder(
                                                                                animation: Listenable.merge([
                                                                                  context.read<GroupChatProvider>().messageFocus,
                                                                                  context.read<GroupChatProvider>().textFormFieldKey.currentState?.controller
                                                                                  // context.read<GroupChatProvider>().messageController
                                                                                ]),
                                                                                builder: (context, _) {
                                                                                  return const AppImage.squareAsset(
                                                                                    AppImages.chatSend,
                                                                                    fit: BoxFit.cover,
                                                                                    color: AppColor.white,
                                                                                  );
                                                                                },
                                                                              ),
                                                                            ),
                                                                          )
                                                                        : RecordButton(
                                                                            controller:
                                                                                controller);
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                        if (context
                                                            .watch<
                                                                GroupChatProvider>()
                                                            .emojiShowing) ...[
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Expanded(
                                                                  child: Text(
                                                                "select message reaction",
                                                                style: context
                                                                    .textTheme
                                                                    .labelMedium
                                                                    ?.copyWith(
                                                                        fontSize:
                                                                            14),
                                                              )),
                                                              const Gap(8),
                                                              InkWell(
                                                                onTap: () => context
                                                                    .read<
                                                                        GroupChatProvider>()
                                                                    .closeEmojiKeyboard(
                                                                        null),
                                                                child:
                                                                    CircleAvatar(
                                                                  maxRadius: 12,
                                                                  backgroundColor:
                                                                      context
                                                                          .colorScheme
                                                                          .primary,
                                                                      child: const AppImage
                                                                          .squareAsset(
                                                                        AppImages
                                                                            .btnCloseRed,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        color: AppColor
                                                                            .white,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                            const Gap(8),
                                                            Offstage(
                                                              offstage: !context
                                                                  .watch<
                                                                      GroupChatProvider>()
                                                                  .emojiShowing,
                                                              child: SizedBox(
                                                                  height: 250,
                                                                  child:
                                                                      EmojiPicker(
                                                                    onEmojiSelected:
                                                                        (category,
                                                                            emoji) {
                                                                      // Log.debug(
                                                                      //     "OnEmojiSelected: $emoji");
                                                                      context
                                                                          .read<
                                                                              GroupChatProvider>()
                                                                          .closeEmojiKeyboard(
                                                                              emoji);
                                                                    },
                                                                    config:
                                                                        Config(
                                                                      height:
                                                                          256,
                                                                      checkPlatformCompatibility:
                                                                          true,
                                                                      emojiViewConfig:
                                                                          EmojiViewConfig(
                                                                        columns:
                                                                            7,
                                                                        emojiSizeMax: 24 *
                                                                            (!foundation.kIsWeb && Platform.isIOS
                                                                                ? 1.30
                                                                                : 1.30),
                                                                        verticalSpacing:
                                                                            0,
                                                                        horizontalSpacing:
                                                                            0,
                                                                        gridPadding:
                                                                            EdgeInsets.zero,

                                                                        // showRecentsTab: true,
                                                                        recentsLimit:
                                                                            28,
                                                                        replaceEmojiOnLimitExceed:
                                                                            false,
                                                                        noRecents:
                                                                            const Text(
                                                                          'No Recents',
                                                                          style: TextStyle(
                                                                              fontSize: 20,
                                                                              color: Colors.black26),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                        ),
                                                                        loadingIndicator:
                                                                            const SizedBox.shrink(),

                                                                        buttonMode:
                                                                            ButtonMode.MATERIAL,
                                                                      ),
                                                                      swapCategoryAndBottomBar:
                                                                          false,
                                                                      skinToneConfig:
                                                                          const SkinToneConfig(
                                                                        dialogBackgroundColor:
                                                                            Colors.white,
                                                                        indicatorColor:
                                                                            Colors.grey,
                                                                        enabled:
                                                                            true,
                                                                      ),
                                                                      categoryViewConfig:
                                                                          CategoryViewConfig(
                                                                        categoryIcons:
                                                                            const CategoryIcons(),
                                                                        tabIndicatorAnimDuration:
                                                                            kTabScrollDuration,
                                                                        initCategory:
                                                                            Category.SMILEYS,
                                                                        backgroundColor:
                                                                            const Color(0xFFF2F2F2),
                                                                        indicatorColor: Colors
                                                                            .green
                                                                            .shade600,
                                                                        iconColor:
                                                                            Colors.grey,
                                                                        iconColorSelected:
                                                                            Colors.grey,
                                                                        backspaceColor: Colors
                                                                            .green
                                                                            .shade600,
                                                                      ),
                                                                      bottomActionBarConfig:
                                                                          const BottomActionBarConfig(),
                                                                      searchViewConfig:
                                                                          const SearchViewConfig(),
                                                                    ),
                                                                  )),
                                                            ),
                                                          ],
                                                        ),
                                                );
                                              }),
                                        );
                                      },
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink()
                  : Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16,
                          16 + MediaQuery.of(context).padding.bottom),
                      child: Text(
                        initialState.inboxDetails.blockedByMe == 0
                            ? S.of(context).youHaveBeenBlocked
                            : S.of(context).youBlockedThisUser,
                        textAlign: TextAlign.center,
                      ),
                    ),
          body: Consumer<GroupChatProvider>(builder: (context, value, child) {
            return Column(
              children: [
                if ((value.inboxDetails.chatCategory ?? "").isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    color: AppColor.lightGray,
                    padding: const EdgeInsets.all(12),
                    child: Center(
                        child: Text(
                      value.inboxDetails.chatCategory ?? "",
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 14),
                    )),
                  ),
                ],
                if (value.isSearchEnable)
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 16.0, left: 16, right: 16, top: 20),
                    child: TextField(
                      controller:
                          context.watch<GroupChatProvider>().searchController,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        context
                            .read<GroupChatProvider>()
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
                Expanded(
                  child: ChatMessagesListView(
                    scrollController: groupChatProvider.scrollController,
                    isGroupChat: true,
                    listMessages: context.watch<GroupChatProvider>().isSearch
                        ? context.watch<GroupChatProvider>().searchListMessages
                        : context.watch<GroupChatProvider>().listMessages,
                    onScrollAtEnd:
                        context.read<GroupChatProvider>().onScrollToEnd,
                    isSearch: context.watch<GroupChatProvider>().isSearchEnable,
                    onRightSwap: (Message element) {
                      //* Right swip to replay
                      context.read<GroupChatProvider>().onRightSwipe(element);
                    },
                    pagination:  context.read<GroupChatProvider>().addDataToLocalPagination,
                    isShowPaginationLoader: context.read<GroupChatProvider>().isInProgress,
                  ),
                ),
              ],
            );
          }),
        );
      }),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class RecordButton extends StatefulWidget {
  const RecordButton({Key? key, required this.controller}) : super(key: key);

  final AnimationController controller;

  @override
  State<RecordButton> createState() => _RecordButtonState();
}

class _RecordButtonState extends State<RecordButton> {
  late GroupChatProvider groupChatProvider;
  @override
  void initState() {
    groupChatProvider = context.read<GroupChatProvider>();
    super.initState();
    context.read<GroupChatProvider>().buttonScaleAnimation =
        Tween<double>(begin: 1, end: 2).animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticInOut),
      ),
    );
    widget.controller.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<GroupChatProvider>().timerWidth =
        MediaQuery.of(context).size.width - 2 * Globals.defaultPadding - 4;

    context.read<GroupChatProvider>().timerAnimation = Tween<double>(
            begin: context.read<GroupChatProvider>().timerWidth, end: 0)
        .animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.2, 1, curve: Curves.easeIn),
      ),
    );
    context.read<GroupChatProvider>().lockerAnimation = Tween<double>(
            begin: context.read<GroupChatProvider>().lockerHeight +
                Globals.defaultPadding,
            end: 0)
        .animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.2, 1, curve: Curves.easeIn),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        lockSlider(),
        cancelSlider(),
        audioButton(),
        if (context.read<GroupChatProvider>().isLocked) timerLocked(),
      ],
    );
  }

  // @override
  // void dispose() {
  //   context.watch<GroupChatProvider>().record.stop();
  //   context.watch<GroupChatProvider>().timer?.cancel();
  //   context.watch<GroupChatProvider>().timer = null;
  //   context.watch<GroupChatProvider>().isRecording = false;
  //   super.dispose();
  // }
  @override
  void dispose() {
    groupChatProvider.record.stop();
    groupChatProvider.timer?.cancel();
    groupChatProvider.timer = null;
    groupChatProvider.isRecording = false;
    widget.controller.removeListener(() {});
    super.dispose();
  }

  Widget lockSlider() {
    return context.read<GroupChatProvider>().isRecording == true
        ? Positioned(
            bottom: -context.read<GroupChatProvider>().lockerAnimation.value,
            child: Container(
              height: context.read<GroupChatProvider>().lockerHeight,
              width: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<GroupChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  context.read<GroupChatProvider>().isRecording == true
                      ? const Icon(Icons.lock)
                      : const SizedBox.shrink(),
                  const SizedBox(height: 8),
                  FlowShader(
                    duration: const Duration(seconds: 3),
                    direction: Axis.vertical,
                    child: const Column(
                      children: [
                        Icon(Icons.keyboard_arrow_up),
                        Icon(Icons.keyboard_arrow_up),
                        Icon(Icons.keyboard_arrow_up),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  Widget cancelSlider() {
    return context.read<GroupChatProvider>().isRecording == true
        ? Positioned(
            right: -context.read<GroupChatProvider>().timerAnimation.value,
            child: Container(
              height: 55,
              width: context.read<GroupChatProvider>().timerWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<GroupChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    context.read<GroupChatProvider>().showLottie
                        ? const LottieAnimation()
                        : Text(
                            context.watch<GroupChatProvider>().recordDuration),
                    const SizedBox(width: 55),
                    FlowShader(
                      duration: const Duration(seconds: 3),
                      direction: Axis.horizontal,
                      child: Row(
                        children: [
                          const Icon(Icons.keyboard_arrow_left),
                          Text(S.of(context).slideToCancel)
                        ],
                      ),
                    ),
                    const SizedBox(width: 55),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  Widget timerLocked() {
    return Positioned(
      right: 0,
      child: Container(
        height: 55,
        width: context.watch<GroupChatProvider>().timerWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Globals.borderRadius),
          color: context.colorScheme.surface,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 25),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              debugPrint(
                  "filePathhhhhhhyuyqweuy3wfruy23freuy23fruy23fr2uy23uyf32°--------------------------------");
              var duration = context.read<GroupChatProvider>().recordDuration;
              widget.controller.reverse();

              context.read<GroupChatProvider>().timer?.cancel();
              context.read<GroupChatProvider>().timer = null;
              context.read<GroupChatProvider>().startTime = null;
              context.read<GroupChatProvider>().recordDuration = "00:00";
              context.read<GroupChatProvider>().isRecording = false;
              // var filePath = RecordAudio.routeName;
              var filePath =
                  await context.read<GroupChatProvider>().record.stop();
              // debugPrint("filePath------------------------------ :: $filePath");
              //  debugPrint(
              //      "Stop------------------------------------------------------------- $filePath");
              AudioState.files.add(filePath!);
              Globals.audioListKey.currentState
                  ?.insertItem(AudioState.files.length - 1);
              // context
              //     .read<GroupChatProvider>()
              //     .onTapButtonRecord(filePath, duration);
              context.read<GroupChatProvider>().audioFilePath.value = filePath;
              context.read<GroupChatProvider>().audioFileDuration.value =
                  duration;
              context.read<GroupChatProvider>().isConfirmation.value = true;
              // var duration = context.read<GroupChatProvider>().recordDuration;
              // context.read<GroupChatProvider>().record.dispose();
              // context.read<GroupChatProvider>().timer?.cancel();
              // context.read<GroupChatProvider>().timer = null;
              // context.read<GroupChatProvider>().startTime = null;
              // context.read<GroupChatProvider>().recordDuration = "00:00";

              // // var filePath = await AudioRecorder().stop();
              // var filePath =
              //     await context.read<GroupChatProvider>().record.stop();
              // AudioState.files.add(filePath!);
              // Globals.audioListKey.currentState
              //     ?.insertItem(AudioState.files.length);
              // //   debugPrint("filePath ::  $filePath");
              // context
              //     .read<GroupChatProvider>()
              //     .onTapButtonRecord(filePath, duration);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(context.watch<GroupChatProvider>().recordDuration),
                FlowShader(
                  duration: const Duration(seconds: 3),
                  flowColors: [
                    context.colorScheme.surface,
                    context.colorScheme.primary
                  ],
                  child: Text(S.of(context).tapLockToStop),
                ),
                const Center(
                  child: Icon(Icons.lock),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget audioButton() {
    return GestureDetector(
      child: Transform.scale(
        scale: context.read<GroupChatProvider>().buttonScaleAnimation.value,
        child: Container(
          height: 55,
          width: 55,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).primaryColor,
          ),
          child: AppImage.asset(
            AppImages.chatAudio,
            color: context.colorScheme.surface,
            width: 30,
            height: 30,
          ),
        ),
      ),
      onLongPressDown: (_) {
        //     debugPrint("onLongPressDown");
        widget.controller.forward();
      },
      onLongPressEnd: (details) async {
        //    debugPrint("onLongPressEndkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk");

        if (isCancelled(details.localPosition, context)) {
          context.read<GroupChatProvider>().timer?.cancel();
          context.read<GroupChatProvider>().timer = null;
          context.read<GroupChatProvider>().startTime = null;
          context.read<GroupChatProvider>().recordDuration = "00:00";
          setState(() {
            context.read<GroupChatProvider>().showLottie = true;
            context.read<GroupChatProvider>().isRecording = false;
          });

          Timer(const Duration(milliseconds: 1440), () async {
            widget.controller.reverse();
            //     debugPrint("Cancelled recording");
            var filePath =
                await context.read<GroupChatProvider>().record.stop();
            //  debugPrint("filePath :: $filePath");
            File(filePath ?? "").delete();

            //    debugPrint("Deleted $filePath");
            setState(() {
              context.read<GroupChatProvider>().showLottie = false;
            });

            //context.read<GroupChatProvider>().onTapButtonRecord(filePath ?? "");
          });
        } else if (checkIsLocked(details.localPosition)) {
          widget.controller.reverse();

          //  debugPrint("Locked recording");
          //   debugPrint(details.localPosition.dy.toString());
          setState(() {
            context.read<GroupChatProvider>().isLocked = true;
            context.read<GroupChatProvider>().isRecording = false;
          });
        } else {
          widget.controller.reverse();
          var duration = context.read<GroupChatProvider>().recordDuration;
          context.read<GroupChatProvider>().timer?.cancel();
          context.read<GroupChatProvider>().timer = null;
          context.read<GroupChatProvider>().startTime = null;
          context.read<GroupChatProvider>().recordDuration = "00:00";
          context.read<GroupChatProvider>().isRecording = false;
          // var filePath = await AudioRecorder().stop();
          // AudioState.files.add(filePath!);

          var filePath = await context.read<GroupChatProvider>().record.stop();
          //    debugPrint("filePath------------------------------ :: $filePath");
          //  debugPrint(
          //      "Stop------------------------------------------------------------- $filePath");
          AudioState.files.add(filePath!);
          Globals.audioListKey.currentState
              ?.insertItem(AudioState.files.length - 1);
          //     debugPrint("Stop $filePath");
          // context
          //     .read<GroupChatProvider>()
          //     .onTapButtonRecord(filePath, duration);
          context.read<GroupChatProvider>().audioFilePath.value = filePath;
          context.read<GroupChatProvider>().audioFileDuration.value = duration;
          context.read<GroupChatProvider>().isConfirmation.value = true;
        }
      },
      onLongPressCancel: () {
        debugPrint("onLongPressCancel");
        widget.controller.reverse();
        context.read<GroupChatProvider>().isRecording = false;
      },
      onLongPress: () {
        context.read<GroupChatProvider>().onTapLongPress();
      },
    );
  }

  bool checkIsLocked(Offset offset) {
    return (offset.dy < -35);
  }

  bool isCancelled(Offset offset, BuildContext context) {
    return (offset.dx < -(MediaQuery.of(context).size.width * 0.2));
  }
}

class AudioState {
  AudioState._();

  static List<String> files = [];
}
