// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

// import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/generated/intl/messages_en.dart';
import 'package:beemz/main.dart';
import 'package:beemz/ui/chat/model/media_file_model.dart';
import 'package:beemz/ui/chat/normal/asset_audio_player_widget.dart';
import 'package:beemz/ui/chat/normal/widget/individual_flutter_mentions_widget.dart';
import 'package:beemz/ui/chat/widgets/selected_attachment_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/normal/chat_contact/send_chat_contact_view.dart';
import 'package:beemz/ui/chat/normal/share_message/share_message_view.dart';
import 'package:beemz/ui/chat/reply_new_message.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/delete_messgae_dialog.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart' as ext;
import 'package:data/data.dart';
import 'package:drift/drift.dart' as drift;
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:provider/provider.dart';
// import 'package:record/record.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:background_downloader/background_downloader.dart'
    as background_downloader;

import '../chat_lib.dart';

part 'chat_provider.dart';

class ChatView extends StatefulWidget {
  const ChatView({Key? key}) : super(key: key);

  static const String routeName = "chatView";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as InboxDetails;

    return ChangeNotifierProvider(
      create: (context) => ChatProvider(context, argument),
      child: const ChatView(),
    );
  }

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    print('========_++_+_++++ > Settt');
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    context.read<ChatProvider>().setUserData();
  }

  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<ChatProvider>(context);

    // var placeholder = CircleAvatar(
    //   radius: 24,
    //   child: AppImage.squareAsset(
    //     AppImages.userPlaceholder,
    //     size: 32,
    //     fit: BoxFit.cover,
    //     color: context.colorScheme.surfaceVariant,
    //   ),
    // );

    return WillPopScope(
      onWillPop: () async {
        if (context.read<ChatProvider>().isLongPress) {
          context.read<ChatProvider>().onLongPress(isMessage: false);
          return false;
        } else {
          context.read<ChatProvider>().setEmpty();
          Navigator.of(context).pop(true);
          //Navigator.of(context).pushReplacementNamed(MainView.routeName,arguments: DeepLinkData(deeplinkType: 3));
          return true;
        }
      },
      child: Consumer<ChatProvider>(builder: (context, chatProvider, _) {
        return Scaffold(
          backgroundColor: AppColor.chatBackGround,
          // backgroundColor: Colors.blue,
          appBar: context.read<ChatProvider>().isLongPress
              ? AppBar(
                  leading: const BackIcon(),
                  title: Text(
                    "${context.read<ChatProvider>().selectedCount} selected",
                    style: context.textTheme.displayMedium?.copyWith(
                        color: context.colorScheme.onPrimary, fontSize: 18),
                    maxLines: 2,
                  ),
                  actions: [
                    if (context.read<ChatProvider>().isEdit) ...[
                      InkWell(
                        onTap: () {
                          context.read<ChatProvider>().onTapEditIcon();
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
                    // if(context.read<ChatProvider>().isDeleteForThem)...[
                    InkWell(
                      onTap: () {
                        context.read<ChatProvider>().onTapDeleteIcon();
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
                    if (context.read<ChatProvider>().isOnlyMessageCopy) ...[
                      InkWell(
                        onTap: () {
                          context.read<ChatProvider>().copyToClipBoard();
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
                    if (context.read<ChatProvider>().isForward) ...[
                      InkWell(
                        onTap: () {
                          context.read<ChatProvider>().getInboxList();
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
                    onPressed: () async {
                      debugPrint('Helolo');
                      // Navigator.of(context).pushReplacementNamed(InboxListView.routeName);
                      context.read<ChatProvider>().setEmpty();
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
                                      .watch<ChatProvider>()
                                      .chatUser
                                      .image
                                      .isNullOrEmpty
                                  ? const AppImage.circleAsset(
                                      AppImages.userPlaceholder,
                                      size: 40,
                                      fit: BoxFit.cover,
                                    )
                                  : AppImage.circleNetwork(
                                      Singletons.I.environment.config.imageUrl +
                                          context
                                              .watch<ChatProvider>()
                                              .chatUser
                                              .image!,
                                      size: 40,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            if (context.watch<ChatProvider>().isOnline)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Transform.translate(
                                  offset: const Offset(3, 4),
                                  child: Container(
                                    height: 15,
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
                      const Gap(5),
                      InkWell(
                        onTap: context.read<ChatProvider>().onViewProfile,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              8, 16, 32, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                context
                                    .watch<ChatProvider>()
                                    .chatUser
                                    .name
                                    .toString(),
                                style: context.textTheme.displayMedium
                                    ?.copyWith(
                                        color: context.colorScheme.onPrimary),
                              ),
                              Text(
                                context.watch<ChatProvider>().isOnline
                                    ? S.of(context).online
                                    : S.of(context).offline,
                                style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.colorScheme.onPrimary),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Selector<ChatProvider, bool>(
                        selector: (p0, p1) => p1.isSearchEnable,
                        builder: (cntx, value, child) {
                          return InkWell(
                            onTap: () {
                              context.read<ChatProvider>().searchEnable();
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
                          if (index == 1) {
                            context.read<ChatProvider>().blockUnBlockUser();
                          } else if (index == 2) {
                            context.read<ChatProvider>().onTapMuteChat();
                          } else if (index == 3) {
                            //TODO : Confirm chat id
                            context.read<ChatProvider>().openRepostAnIssue(
                                context.read<ChatProvider>().chatUser.id);
                          } else if (index == 4) {
                            context.read<ChatProvider>().onTapClearChat();
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 1,
                            child: Row(
                              children: [
                                Icon(Icons.block,
                                    color: context.colorScheme.onSurfaceVariant,
                                    size: 15),
                                const Gap(
                                  10,
                                ),
                                Text(
                                  (context
                                              .read<ChatProvider>()
                                              .inboxDetails
                                              .blockedByMe ==
                                          1)
                                      ? S.of(context).unblock
                                      : S.of(context).block,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      fontSize: 14,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600),
                                )
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 2,
                            child: Row(
                              children: [
                                Icon(Icons.volume_off,
                                    color: context.colorScheme.onSurfaceVariant,
                                    size: 15),
                                const Gap(
                                  10,
                                ),
                                Text(
                                  (context
                                              .read<ChatProvider>()
                                              .inboxDetails
                                              .mute ??
                                          false)
                                      ? S.of(context).unmute
                                      : S.of(context).mute,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      fontSize: 14,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600),
                                )
                              ],
                            ),
                          ),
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
                          PopupMenuItem(
                            value: 4,
                            child: Row(
                              children: [
                                Icon(Icons.clear,
                                    color: context.colorScheme.onSurfaceVariant,
                                    size: 15),
                                const Gap(
                                  10,
                                ),
                                Text(
                                  S.of(context).clearChat,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      fontSize: 14,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600),
                                )
                              ],
                            ),
                          ),
                        ],
                        offset: const Offset(0, 50),
                        color: context.colorScheme.background,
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
              ? BottomAppBar(
                  elevation: 0,
                  child: AnimatedPadding(
                    duration: const Duration(milliseconds: 100),
                    padding:
                        EdgeInsets.fromLTRB(16, 8, 16, 8 + context.bottomInset),
                    child: Material(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                      color: chatProvider.isReply
                          ? AppColor.white
                          : AppColor.chatBackGround,
                      child: ValueListenableBuilder(
                          valueListenable: chatProvider.isConfirmation,
                          builder: (context, isConfirm, _) {
                            return Padding(
                              padding:
                                  EdgeInsets.all(chatProvider.isReply ? 16 : 0),
                              child: (chatProvider.isConfirmation.value)
                                  ? ValueListenableBuilder(
                                      valueListenable:
                                          chatProvider.audioFilePath,
                                      builder: (context, audioPath, _) {
                                        return ValueListenableBuilder(
                                            valueListenable:
                                                chatProvider.audioFileDuration,
                                            builder:
                                                (context, audioDuration, _) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 15,
                                                ),
                                                width: chatProvider.timerWidth,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: context
                                                      .colorScheme.surface,
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    if (chatProvider.isReply ==
                                                        true) ...[
                                                      ReplyNewMessageWidget(
                                                          message: chatProvider
                                                              .replyMessage!,
                                                          isReceived: chatProvider
                                                                  .replyMessage
                                                                  ?.senderId !=
                                                              Singletons.I.pref
                                                                  .userData?.id,
                                                          onCancelReply: () {
                                                            chatProvider
                                                                .closeReplyMode();
                                                          }),
                                                    ],
                                                    //* Audio file view before sending
                                                    AssetAudioPlayerWidget(
                                                        audioFilePath:
                                                            chatProvider
                                                                    .audioFilePath
                                                                    .value ??
                                                                '',
                                                        onAudioCancelTap: () {
                                                          chatProvider
                                                              .onAudioCancel();
                                                        }),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          flex: 5,
                                                          child:
                                                              IndividualFlutterMentionsWidget(
                                                            chatProvider:
                                                                chatProvider,
                                                            flutterMentionsKey:
                                                                chatProvider
                                                                    .textFormFieldKey,
                                                            mentioneUserData:
                                                                chatProvider
                                                                    .allAdminAndMemberData,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        CircleAvatar(
                                                          child: IconButton(
                                                            onPressed:
                                                                () async {
                                                              if (chatProvider
                                                                  .audioFilePath
                                                                  .value
                                                                  .isEmptyOrNull) {
                                                                chatProvider
                                                                    .onSendMessageButtonTap();
                                                              } else {
                                                                chatProvider.onTapButtonRecord(
                                                                    chatProvider
                                                                            .audioFilePath
                                                                            .value ??
                                                                        '',
                                                                    chatProvider
                                                                            .audioFileDuration
                                                                            .value ??
                                                                        '',
                                                                    chatProvider
                                                                            .textFormFieldKey
                                                                            .currentState
                                                                            ?.controller
                                                                            ?.text ??
                                                                        ''.trim());
                                                              }
                                                            },
                                                            icon: const Icon(
                                                              Icons.send,
                                                            ),
                                                            color: Colors.white,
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
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (chatProvider.isReply == true) ...[
                                          ReplyNewMessageWidget(
                                              message:
                                                  chatProvider.replyMessage!,
                                              isReceived: chatProvider
                                                      .replyMessage?.senderId !=
                                                  Singletons
                                                      .I.pref.userData?.id,
                                              onCancelReply: () {
                                                context
                                                    .read<ChatProvider>()
                                                    .closeReplyMode();
                                              }),
                                        ],
                                        const Gap(8),
                                        context
                                                .read<ChatProvider>()
                                                .selectedMediaFileModel
                                                .selectedLocalFiles
                                                .isNotEmpty
                                            ? SelectedAttachmentView(
                                                selectedMediaFileModel: context
                                                    .read<ChatProvider>()
                                                    .selectedMediaFileModel,
                                                callback: () {
                                                  context
                                                      .read<ChatProvider>()
                                                      .notifyListeners();
                                                },
                                              )
                                            : const SizedBox.shrink(),
                                        if (!context
                                            .watch<ChatProvider>()
                                            .emojiShowing) ...[
                                          Row(
                                            children: [
                                              Expanded(
                                                flex: 5,
                                                child:
                                                    IndividualFlutterMentionsWidget(
                                                  chatProvider: chatProvider,
                                                  flutterMentionsKey:
                                                      chatProvider
                                                          .textFormFieldKey,
                                                  mentioneUserData: chatProvider
                                                      .allAdminAndMemberData,
                                                ),
                                              ),
                                              const Gap(6),
                                              Expanded(
                                                flex: 1,
                                                child: Consumer<ChatProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                    return value.isSelfTyping ||
                                                            value
                                                                .selectedMediaFileModel
                                                                .selectedLocalFiles
                                                                .isNotEmpty /*|| !value.isRecording*/
                                                        ? InkWell(
                                                            onTap: context
                                                                .watch<
                                                                    ChatProvider>()
                                                                .onSendMessageButtonTap,
                                                            child: CircleAvatar(
                                                              maxRadius: 25,
                                                              backgroundColor:
                                                                  context
                                                                      .colorScheme
                                                                      .primary,
                                                              child:
                                                                  AnimatedBuilder(
                                                                animation:
                                                                    Listenable
                                                                        .merge([
                                                                  context
                                                                      .read<
                                                                          ChatProvider>()
                                                                      .messageFocus,
                                                                  context
                                                                      .read<
                                                                          ChatProvider>()
                                                                      .textFormFieldKey
                                                                      .currentState
                                                                      ?.controller
                                                                ]),
                                                                builder:
                                                                    (context,
                                                                        _) {
                                                                  return const AppImage
                                                                      .squareAsset(
                                                                    AppImages
                                                                        .chatSend,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    color: AppColor
                                                                        .white,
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
                                            .watch<ChatProvider>()
                                            .emojiShowing) ...[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                "select message reaction",
                                                style: context
                                                    .textTheme.labelMedium
                                                    ?.copyWith(fontSize: 14),
                                              )),
                                              const Gap(8),
                                              InkWell(
                                                onTap: () => context
                                                    .read<ChatProvider>()
                                                    .closeEmojiKeyboard(null),
                                                child: CircleAvatar(
                                                  maxRadius: 12,
                                                  backgroundColor: context
                                                      .colorScheme.primary,
                                                  child: const AppImage
                                                      .squareAsset(
                                                    AppImages.btnCloseRed,
                                                    fit: BoxFit.cover,
                                                    color: AppColor.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                        const Gap(8),
                                        Offstage(
                                          offstage: !context
                                              .watch<ChatProvider>()
                                              .emojiShowing,
                                          child: SizedBox(
                                              height: 250,
                                              child: EmojiPicker(
                                                onEmojiSelected:
                                                    (category, emoji) {
                                                  // Log.debug("OnEmojiSelected: $emoji");
                                                  context
                                                      .read<ChatProvider>()
                                                      .closeEmojiKeyboard(
                                                          emoji);
                                                },
                                                config: Config(
                                                  height: 256,
                                                  checkPlatformCompatibility:
                                                      true,
                                                  emojiViewConfig:
                                                      EmojiViewConfig(
                                                    columns: 7,
                                                    emojiSizeMax: 24 *
                                                        (!foundation.kIsWeb &&
                                                                Platform.isIOS
                                                            ? 1.30
                                                            : 1.30),
                                                    verticalSpacing: 0,
                                                    horizontalSpacing: 0,
                                                    gridPadding:
                                                        EdgeInsets.zero,

                                                    // showRecentsTab: true,
                                                    recentsLimit: 28,
                                                    replaceEmojiOnLimitExceed:
                                                        false,
                                                    noRecents: const Text(
                                                      'No Recents',
                                                      style: TextStyle(
                                                          fontSize: 20,
                                                          color:
                                                              Colors.black26),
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
                                                    indicatorColor: Colors.grey,
                                                    enabled: true,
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
                                                    indicatorColor:
                                                        Colors.green.shade600,
                                                    iconColor: Colors.grey,
                                                    iconColorSelected:
                                                        Colors.grey,
                                                    backspaceColor:
                                                        Colors.green.shade600,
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
                    ),
                  ),
                )
              //* If you have been blocked or have blocked someone, display the following text
              : Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
                  child: Text(
                    initialState.inboxDetails.blockedByMe == 0
                        ? S.of(context).youHaveBeenBlocked
                        : S.of(context).youBlockedThisUser,
                    textAlign: TextAlign.center,
                  ),
                ),
          body: Consumer<ChatProvider>(builder: (context, value, child) {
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
                          context.watch<ChatProvider>().searchController,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        context.read<ChatProvider>().onSearchMessages(value);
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
                  child: Builder(builder: (context) {
                    return ChatMessagesListView(
                      scrollController: chatProvider.scrollController,
                      isPersonalChat: true,
                      listMessages: value.isSearch
                          ? value.searchListMessages
                          : value.listMessages,
                      onScrollAtEnd: context.read<ChatProvider>().onScrollToEnd,
                      isTyping: value.isTyping,
                      isSearch: value.isSearchEnable,
                      onRightSwap: (Message element) {
                        //* Right swip to replay
                        context.read<ChatProvider>().onRightSwipe(element);
                      },
                      pagination:
                          context.read<ChatProvider>().addDataToLocalPagination,
                      isShowPaginationLoader:
                          context.read<ChatProvider>().isInProgress,
                    );
                  }),
                )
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
