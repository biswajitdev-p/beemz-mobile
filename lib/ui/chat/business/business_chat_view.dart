import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/main.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/widget/business_flutter_mentions_widget.dart';
import 'package:beemz/ui/chat/flow_shadder.dart';
import 'package:beemz/ui/chat/global.dart';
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
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/delete_messgae_dialog.dart';
import 'package:beemz/widgets/lottie.dart';
import 'package:beemz/widgets/widgets.dart' as wi;
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart' as ext;
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' as dr;
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:flutter/foundation.dart' as foundation;
import 'package:provider/provider.dart';
// import 'package:record/record.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:background_downloader/background_downloader.dart'
    as background_downloader;

import '../chat_lib.dart';

part 'business_chat_provider.dart';

class BusinessChatView extends StatefulWidget {
  const BusinessChatView({super.key});

  static const String routeName = "businessChatView";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as InboxDetails;

    return ChangeNotifierProvider(
      create: (context) => BusinessChatProvider(context, argument),
      child: const BusinessChatView(),
    );
  }

  @override
  State<BusinessChatView> createState() => _BusinessChatViewState();
}

class _BusinessChatViewState extends State<BusinessChatView>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    context.read<BusinessChatProvider>().getAdminAndEmployee();
    // //* Registering a callback and configure notifications
    // background_downloader.FileDownloader()
    //     .registerCallbacks(
    //       taskNotificationTapCallback: (task, notificationType) =>
    //           myNotificationTapCallback(task, notificationType),
    //     )
    //     .configureNotificationForGroup(
    //         background_downloader.FileDownloader.defaultGroup,
    //         //* For the main download button
    //         //* which uses 'enqueue' and a default group
    //         running: const background_downloader.TaskNotification(
    //             'Download {filename}',
    //             'File: {filename} - {progress} - speed {networkSpeed} and {timeRemaining} remaining'),
    //         complete: const background_downloader.TaskNotification(
    //             '{displayName} download {filename}', 'Download complete'),
    //         error: const background_downloader.TaskNotification(
    //             'Download {filename}', 'Download failed'),
    //         paused: const background_downloader.TaskNotification(
    //             'Download {filename}', 'Paused with metadata {metadata}'),
    //         progressBar: true)
    //     .configureNotification(
    //         running: const background_downloader.TaskNotification(
    //             '{numFinished} out of {numTotal}', 'Progress = {progress}'),
    //         error: const background_downloader.TaskNotification(
    //             'Error', '{numFailed}/{numTotal} failed'),
    //         // for the 'Download & Open' dog picture
    //         // which uses 'download' which is not the .defaultGroup
    //         // but the .await group so won't use the above config
    //         complete: const background_downloader.TaskNotification(
    //             'Download {filename}', 'Download complete'),
    //         tapOpensFile: false,
    //         progressBar: true);
 
  }

  // // /// Process the user tapping on a notification by printing a message
  // void myNotificationTapCallback(background_downloader.Task task,
  //     background_downloader.NotificationType notificationType) {
  //   debugPrint(
  //       'Tapped notification $notificationType for taskId ${task.taskId}');
  // }

  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<BusinessChatProvider>(context);

    var placeholder = CircleAvatar(
      radius: 24,
      child: AppImage.squareAsset(
        AppImages.userPlaceholder,
        size: 32,
        fit: BoxFit.cover,
        color: context.colorScheme.surfaceVariant,
      ),
    );

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        if (context.read<BusinessChatProvider>().isLongPress) {
          context.read<BusinessChatProvider>().onLongPress(isMessage: false);
          return false;
        } else {
          context.read<BusinessChatProvider>().setEmpty();
          Navigator.of(context).pop(true);
          return true;
        }
      },
      child: Consumer<BusinessChatProvider>(
          builder: (context, businessChatProvider, _) {
        return Scaffold(
          backgroundColor: AppColor.chatBackGround,
          // backgroundColor: Colors.red,
          appBar: context.read<BusinessChatProvider>().isLongPress
              ? AppBar(
                  leading: const BackIcon(),
                  title: Text(
                    "${context.read<BusinessChatProvider>().selectedCount} selected",
                    style: context.textTheme.displayMedium?.copyWith(
                        color: context.colorScheme.onPrimary, fontSize: 18),
                  ),
                  actions: [
                    if (context.read<BusinessChatProvider>().isEdit &&
                        context
                                .read<BusinessChatProvider>()
                                .inboxDetails
                                .business
                                ?.isAllowEditMsg ==
                            1) ...[
                      InkWell(
                        onTap: () {
                          context.read<BusinessChatProvider>().onTapEditIcon();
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
                    if (context
                            .read<BusinessChatProvider>()
                            .inboxDetails
                            .business
                            ?.isAllowDeleteMsg ==
                        1) ...[
                      InkWell(
                        onTap: () {
                          context
                              .read<BusinessChatProvider>()
                              .onTapDeleteIcon();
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
                    ],
                    if (context
                        .read<BusinessChatProvider>()
                        .isOnlyMessageCopy) ...[
                      InkWell(
                        onTap: () {
                          context
                              .read<BusinessChatProvider>()
                              .copyToClipBoard();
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
                    if (context.read<BusinessChatProvider>().isForward) ...[
                      InkWell(
                        onTap: () {
                          context.read<BusinessChatProvider>().getInboxList();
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
                  leading: const BackIcon(),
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
                                      .watch<BusinessChatProvider>()
                                      .business
                                      .image
                                      .isNullOrEmpty
                                  ? const AppImage.circleAsset(
                                      AppImages.userPlaceholder,
                                      size: 46,
                                      fit: BoxFit.cover,
                                    )
                                  : AppImage.circleNetwork(
                                      getBusinessUserImage(context
                                          .watch<BusinessChatProvider>()
                                          .inboxDetails),
                                      // Singletons.I.environment.config.imageUrl + context.watch<BusinessChatProvider>().business.image!,
                                      size: 46,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            if (context
                                    .watch<BusinessChatProvider>()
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
                          onTap: context
                              .read<BusinessChatProvider>()
                              .onViewProfile,
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                8, 16, 32, 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  context
                                      .watch<BusinessChatProvider>()
                                      .getChatName(),
                                  maxLines: 1,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color: context.colorScheme.onPrimary,
                                          overflow: TextOverflow.ellipsis),
                                ),
                                Text(
                                  context.watch<BusinessChatProvider>().isTyping
                                      ? "${context.watch<BusinessChatProvider>().typingBy} is typing"
                                      : context
                                                  .read<BusinessChatProvider>()
                                                  .inboxDetails
                                                  .user
                                                  ?.id ==
                                              Singletons.I.pref.userData?.id
                                          ? S.of(context).customer
                                          : "@${context.read<BusinessChatProvider>().inboxDetails.business?.name}",
                                  style: context.textTheme.bodyMedium?.copyWith(
                                      color: context.colorScheme.onPrimary),
                                ),
                                if (context
                                        .watch<BusinessChatProvider>()
                                        .business
                                        .businessLocationName !=
                                    null)
                                  Text(
                                    context
                                        .watch<BusinessChatProvider>()
                                        .business
                                        .businessLocationName
                                        .toString(),
                                    maxLines: 1,
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.onPrimary,
                                            overflow: TextOverflow.ellipsis),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    // if (context.read<BusinessChatProvider>().inboxDetails.receiverId == null &&
                    //     context.read<BusinessChatProvider>().inboxDetails.businessUserId == Singletons.I.pref.userData?.id) ...[
                    Selector<BusinessChatProvider, bool>(
                        selector: (p0, p1) => p1.isSearchEnable,
                        builder: (cntx, value, child) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<BusinessChatProvider>()
                                  .searchEnable();
                            },
                            child: AppImage.asset(
                              value ? AppImages.btnClose : AppImages.search,
                              width: 30,
                              height: 30,
                              color: AppColor.white,
                            ),
                          );
                        }),
                    if (context
                            .read<BusinessChatProvider>()
                            .inboxDetails
                            .user
                            ?.id !=
                        Singletons.I.pref.userData?.id) ...[
                      InkWell(
                          onTap: context
                                          .read<BusinessChatProvider>()
                                          .inboxDetails
                                          .active ==
                                      true ||
                                  context
                                          .read<BusinessChatProvider>()
                                          .inboxDetails !=
                                      null
                              ? context
                                  .read<BusinessChatProvider>()
                                  .assignEmployee
                              : null,
                          child: const AppImage.asset(
                            AppImages.beemzContacts,
                            color: AppColor.white,
                          )),
                    ],
                    Theme(
                      data: ThemeData.from(
                          useMaterial3: false,
                          colorScheme: context.colorScheme),
                      child: PopupMenuButton<int>(
                        onSelected: (index) {
                          if (index == 2) {
                            context
                                .read<BusinessChatProvider>()
                                .onTapMuteChat();
                          } else if (index == 3) {
                            //TODO : confirm this business id
                            context
                                .read<BusinessChatProvider>()
                                .openRepostAnIssue();
                          } else if (index == 4) {
                            context
                                .read<BusinessChatProvider>()
                                .onOpenCloseTap();
                          } else if (index == 5) {
                            context
                                .read<BusinessChatProvider>()
                                .onTapClearChat();
                          }
                        },
                        itemBuilder: (context) => [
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
                                              .read<BusinessChatProvider>()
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
                          if ((context
                                          .read<BusinessChatProvider>()
                                          .inboxDetails
                                          .receiverId ==
                                      Singletons.I.pref.userData?.id ||
                                  context
                                          .read<BusinessChatProvider>()
                                          .inboxDetails
                                          .businessUserId ==
                                      Singletons.I.pref.userData?.id ||
                                  context
                                      .read<BusinessChatProvider>()
                                      .isMyBusiness()) &&
                              (context
                                      .read<BusinessChatProvider>()
                                      .inboxDetails
                                      .active ??
                                  true))
                            PopupMenuItem(
                              value: 4,
                              child: Row(
                                children: [
                                  Icon(
                                      (context
                                                  .read<BusinessChatProvider>()
                                                  .inboxDetails
                                                  .active ??
                                              true)
                                          ? Icons.cancel
                                          : Icons.restart_alt_outlined,
                                      color:
                                          context.colorScheme.onSurfaceVariant,
                                      size: 15),
                                  const Gap(
                                    10,
                                  ),
                                  Text(
                                    (context
                                                .read<BusinessChatProvider>()
                                                .inboxDetails
                                                .active ??
                                            true)
                                        ? S.of(context).close
                                        : S.of(context).open,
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
                          PopupMenuItem(
                            value: 5,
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

          bottomNavigationBar: Consumer<BusinessChatProvider>(
            builder: (context, value, child) {
              inspect(context.watch<BusinessChatProvider>().business);
              print("Businesssss----------------");
              return value.inboxDetails.blockedByMe == 0 &&
                      value.inboxDetails.blockedByThem == 0
                  ? ((value.inboxDetails.active ?? true)
                      ? BottomAppBar(
                          elevation: 0,
                          child: AnimatedPadding(
                            duration: const Duration(milliseconds: 100),
                            padding: EdgeInsets.fromLTRB(
                                16, 8, 16, 8 + context.bottomInset),
                            child: Consumer<BusinessChatProvider>(
                              builder: (context, value, child) {
                                return Material(
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24)),
                                  color: value.isReply
                                      ? AppColor.white
                                      : AppColor.chatBackGround,
                                  child: ValueListenableBuilder(
                                      valueListenable:
                                          businessChatProvider.isConfirmation,
                                      builder: (context, isConfirmation, _) {
                                        return Padding(
                                          padding: EdgeInsets.all(
                                              value.isReply ? 16 : 0),
                                          child:
                                              (businessChatProvider
                                                      .isConfirmation.value)
                                                  ? ValueListenableBuilder(
                                                      valueListenable:
                                                          businessChatProvider
                                                              .audioFilePath,
                                                      builder: (context,
                                                          audioPath, _) {
                                                        return ValueListenableBuilder(
                                                            valueListenable:
                                                                businessChatProvider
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
                                                                width: businessChatProvider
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
                                                                    if (businessChatProvider
                                                                            .isReply ==
                                                                        true) ...[
                                                                      ReplyNewMessageWidget(
                                                                          message: businessChatProvider
                                                                              .replyMessage!,
                                                                          isReceived: businessChatProvider.replyMessage?.senderId !=
                                                                              Singletons
                                                                                  .I.pref.userData?.id,
                                                                          onCancelReply:
                                                                              () {
                                                                            businessChatProvider.closeReplyMode();
                                                                          }),
                                                                    ],
                                                                    //* Audio file view before sending
                                                                    AssetAudioPlayerWidget(
                                                                        audioFilePath:
                                                                            businessChatProvider.audioFilePath.value ??
                                                                                '',
                                                                        onAudioCancelTap:
                                                                            () {
                                                                          businessChatProvider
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
                                                                              BusinessFlutterMentionsWidget(
                                                                            flutterMentionsKey:
                                                                                businessChatProvider.textFormFieldKey,
                                                                            mentioneUserData:
                                                                                businessChatProvider.allAdminAndMemberData,
                                                                            businessChatProvider:
                                                                                businessChatProvider,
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
                                                                              if (businessChatProvider.audioFilePath.value.isEmptyOrNull) {
                                                                                businessChatProvider.onSendMessageButtonTap();
                                                                              } else {
                                                                                businessChatProvider.onTapButtonRecord(businessChatProvider.audioFilePath.value ?? '', businessChatProvider.audioFileDuration.value ?? '', (businessChatProvider.textFormFieldKey.currentState?.controller?.text ?? '').trim());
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
                                                                        BusinessChatProvider>()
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
                                                        if (!context
                                                            .watch<
                                                                BusinessChatProvider>()
                                                            .emojiShowing) ...[
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                flex: 5,
                                                                child:
                                                                    BusinessFlutterMentionsWidget(
                                                                  flutterMentionsKey:
                                                                      businessChatProvider
                                                                          .textFormFieldKey,
                                                                  mentioneUserData:
                                                                      businessChatProvider
                                                                          .allAdminAndMemberData,
                                                                  businessChatProvider:
                                                                      businessChatProvider,
                                                                ),
                                                              ),
                                                              const Gap(6),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Consumer<
                                                                    BusinessChatProvider>(
                                                                  builder:
                                                                      (context,
                                                                          value,
                                                                          child) {
                                                                    debugPrint(
                                                                        'selftyping----------!!!!!!!->>>>>> ${value.isSelfTyping}');
                                                                    return value.isSelfTyping ||
                                                                            value
                                                                                .selectedMediaFileModel.selectedLocalFiles.isNotEmpty /*|| !value.isRecording*/
                                                                        ? InkWell(
                                                                            onTap:
                                                                                context.watch<BusinessChatProvider>().onSendMessageButtonTap,
                                                                            child:
                                                                                CircleAvatar(
                                                                              maxRadius: 25,
                                                                              backgroundColor: context.colorScheme.primary,
                                                                              child: AnimatedBuilder(
                                                                                animation: Listenable.merge([
                                                                                  context.read<BusinessChatProvider>().messageFocus,
                                                                                  context.read<BusinessChatProvider>().textFormFieldKey.currentState?.controller
                                                                                  // context.read<BusinessChatProvider>().messageController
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
                                                                BusinessChatProvider>()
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
                                                                        BusinessChatProvider>()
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
                                                                  BusinessChatProvider>()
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
                                                                          BusinessChatProvider>()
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
                                                                    verticalSpacing:
                                                                        0,
                                                                    horizontalSpacing:
                                                                        0,
                                                                    gridPadding:
                                                                        EdgeInsets
                                                                            .zero,

                                                                    // showRecentsTab: true,
                                                                    recentsLimit:
                                                                        28,
                                                                    replaceEmojiOnLimitExceed:
                                                                        false,
                                                                    noRecents:
                                                                        const Text(
                                                                      'No Recents',
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              20,
                                                                          color:
                                                                              Colors.black26),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                    ),
                                                                    loadingIndicator:
                                                                        const SizedBox
                                                                            .shrink(),

                                                                    buttonMode:
                                                                        ButtonMode
                                                                            .MATERIAL,
                                                                  ),
                                                                  swapCategoryAndBottomBar:
                                                                      false,
                                                                  skinToneConfig:
                                                                      const SkinToneConfig(
                                                                    dialogBackgroundColor:
                                                                        Colors
                                                                            .white,
                                                                    indicatorColor:
                                                                        Colors
                                                                            .grey,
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
                                                                        Category
                                                                            .SMILEYS,
                                                                    backgroundColor:
                                                                        const Color(
                                                                            0xFFF2F2F2),
                                                                    indicatorColor:
                                                                        Colors
                                                                            .green
                                                                            .shade600,
                                                                    iconColor:
                                                                        Colors
                                                                            .grey,
                                                                    iconColorSelected:
                                                                        Colors
                                                                            .grey,
                                                                    backspaceColor:
                                                                        Colors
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
                      : Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16,
                              16 + MediaQuery.of(context).padding.bottom),
                          child: Text(
                            S.of(context).conversationHasBeenClosed,
                            textAlign: TextAlign.center,
                          ),
                        ))
                  : Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16,
                          16 + MediaQuery.of(context).padding.bottom),
                      child: Text(
                        value.inboxDetails.blockedByMe == 0
                            ? S.of(context).youHaveBeenBlocked
                            : S.of(context).youHaveBlockedThisUser,
                        textAlign: TextAlign.center,
                      ),
                    );
            },
          ),
          body:
              Consumer<BusinessChatProvider>(builder: (context, value, child) {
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
                      controller: context
                          .watch<BusinessChatProvider>()
                          .searchController,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        context
                            .read<BusinessChatProvider>()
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
                    scrollController: businessChatProvider.scrollController,
                    isBusinessChat: true,
                    listMessages: context.watch<BusinessChatProvider>().isSearch
                        ? context
                            .watch<BusinessChatProvider>()
                            .searchListMessages
                        : context.watch<BusinessChatProvider>().listMessages,
                    onScrollAtEnd:
                        context.read<BusinessChatProvider>().onScrollToEnd,
                    isSearch:
                        context.watch<BusinessChatProvider>().isSearchEnable,
                    onRightSwap: (Message element) {
                      //* Right swip to replay
                      context
                          .read<BusinessChatProvider>()
                          .onRightSwipe(element);
                    },
                    pagination:   context.read<BusinessChatProvider>().addDataToLocalPagination,
                    isShowPaginationLoader: context.read<BusinessChatProvider>().isInProgress,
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
  late BusinessChatProvider businessChatProvider;
  @override
  void initState() {
    businessChatProvider = context.read<BusinessChatProvider>();
    print("initState--------------------------");
    super.initState();

    context.read<BusinessChatProvider>().buttonScaleAnimation =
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
    context.read<BusinessChatProvider>().timerWidth =
        MediaQuery.of(context).size.width - 2 * Globals.defaultPadding - 4;

    context.read<BusinessChatProvider>().timerAnimation = Tween<double>(
            begin: context.read<BusinessChatProvider>().timerWidth, end: 0)
        .animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.2, 1, curve: Curves.easeIn),
      ),
    );
    context.read<BusinessChatProvider>().lockerAnimation = Tween<double>(
            begin: context.read<BusinessChatProvider>().lockerHeight +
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
        if (context.read<BusinessChatProvider>().isLocked) timerLocked(),
      ],
    );
  }

  @override
  void dispose() {
    businessChatProvider.record.dispose();
    businessChatProvider.timer?.cancel();
    businessChatProvider.timer = null;
    businessChatProvider.isRecording = false;
    super.dispose();
  }

  Widget lockSlider() {
    return context.read<BusinessChatProvider>().isRecording == true
        ? Positioned(
            bottom: -context.read<BusinessChatProvider>().lockerAnimation.value,
            child: Container(
              height: context.read<BusinessChatProvider>().lockerHeight,
              width: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<BusinessChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  context.read<BusinessChatProvider>().isRecording == true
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
    return context.read<BusinessChatProvider>().isRecording == true
        ? Positioned(
            right: -context.read<BusinessChatProvider>().timerAnimation.value,
            child: Container(
              height: 55,
              width: context.read<BusinessChatProvider>().timerWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<BusinessChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    context.read<BusinessChatProvider>().showLottie
                        ? const LottieAnimation()
                        : Text(context
                            .watch<BusinessChatProvider>()
                            .recordDuration),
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
        width: context.watch<BusinessChatProvider>().timerWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Globals.borderRadius),
          color: context.colorScheme.surface,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 25),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              var duration =
                  context.read<BusinessChatProvider>().recordDuration;

              //context.read<BusinessChatProvider>().record.dispose();
              context.read<BusinessChatProvider>().timer?.cancel();
              context.read<BusinessChatProvider>().timer = null;
              context.read<BusinessChatProvider>().startTime = null;
              context.read<BusinessChatProvider>().recordDuration = "00:00";
              context.read<BusinessChatProvider>().isRecording = false;

              var filePath =
                  await context.read<BusinessChatProvider>().record.stop();
              // debugPrint("filePath------------------------------ :: $filePath");
              debugPrint(
                  "Stop------------------------------------------------------------- $filePath");
              AudioState.files.add(filePath!);
              Globals.audioListKey.currentState
                  ?.insertItem(AudioState.files.length - 1);
              // context
              //     .read<BusinessChatProvider>()
              //     .onTapButtonRecord(filePath, duration);
              context.read<BusinessChatProvider>().audioFilePath.value =
                  filePath;
              context.read<BusinessChatProvider>().audioFileDuration.value =
                  duration;
              context.read<BusinessChatProvider>().isConfirmation.value = true;
              // // var filePath = await AudioRecorder().stop();
              // var filePath =
              //     await context.read<BusinessChatProvider>().record.stop();
              // AudioState.files.add(filePath!);
              // Globals.audioListKey.currentState
              //     ?.insertItem(AudioState.files.length);
              // //   debugPrint("filePath ::  $filePath");
              // context
              //     .read<BusinessChatProvider>()
              //     .onTapButtonRecord(filePath, duration);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(context.watch<BusinessChatProvider>().recordDuration),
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
        scale: context.read<BusinessChatProvider>().buttonScaleAnimation.value,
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
        //   debugPrint("onLongPressDown");
        widget.controller.forward();
      },
      onLongPressEnd: (details) async {
        //    debugPrint("onLongPressEndoooooooooooooooooooooooooooooooooooo");

        if (isCancelled(details.localPosition, context)) {
          context.read<BusinessChatProvider>().timer?.cancel();
          context.read<BusinessChatProvider>().timer = null;
          context.read<BusinessChatProvider>().startTime = null;
          context.read<BusinessChatProvider>().recordDuration = "00:00";
          setState(() {
            context.read<BusinessChatProvider>().showLottie = true;
            context.read<BusinessChatProvider>().isRecording = false;
          });

          Timer(const Duration(milliseconds: 1440), () async {
            widget.controller.reverse();
            //    debugPrint("Cancelled recording");
            var filePath =
                await context.read<BusinessChatProvider>().record.stop();
            //    debugPrint("filePath :: $filePath");
            File(filePath ?? "").delete();

            //  debugPrint("Deleted $filePath");
            setState(() {
              context.read<BusinessChatProvider>().showLottie = false;
            });

            //context.read<BusinessChatProvider>().onTapButtonRecord(filePath ?? "");
          });
        } else if (checkIsLocked(details.localPosition)) {
          widget.controller.reverse();

          // debugPrint("Locked recording");
          //  debugPrint(details.localPosition.dy.toString());
          setState(() {
            context.read<BusinessChatProvider>().isLocked = true;
            context.read<BusinessChatProvider>().isRecording = false;
          });
        } else {
          widget.controller.reverse();
          var duration = context.read<BusinessChatProvider>().recordDuration;
          context.read<BusinessChatProvider>().timer?.cancel();
          context.read<BusinessChatProvider>().timer = null;
          context.read<BusinessChatProvider>().startTime = null;
          context.read<BusinessChatProvider>().recordDuration = "00:00";
          context.read<BusinessChatProvider>().isRecording = false;
          // var filePath = await AudioRecorder().stop();
          // AudioState.files.add(filePath!);
          var filePath =
              await context.read<BusinessChatProvider>().record.stop();
          //   debugPrint(
          //    "Stop------------------------------------------------------------- $filePath");
          AudioState.files.add(filePath!);
          Globals.audioListKey.currentState
              ?.insertItem(AudioState.files.length - 1);
          //  debugPrint("Stop $filePath");
          // context
          //     .read<BusinessChatProvider>()
          //     .onTapButtonRecord(filePath, duration);
          context.read<BusinessChatProvider>().audioFilePath.value = filePath;
          context.read<BusinessChatProvider>().audioFileDuration.value =
              duration;
          context.read<BusinessChatProvider>().isConfirmation.value = true;
        }
      },
      onLongPressCancel: () {
        //   debugPrint("onLongPressCancel");
        widget.controller.reverse();
        context.read<BusinessChatProvider>().isRecording = false;
      },
      onLongPress: () {
        context.read<BusinessChatProvider>().onTapLongPress();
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
