import 'dart:convert';
import 'dart:io';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class ReplyMessageWidget extends StatelessWidget {
  final Message message;
  final VoidCallback? onCancelReply;
  final bool isReceived;

  const ReplyMessageWidget({
    required this.message,
    required this.onCancelReply,
    this.isReceived = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: const BorderRadiusDirectional.all(Radius.circular(12)),
            color: isReceived ? AppColor.black.withOpacity(0.1) : AppColor.enable.withOpacity(0.2),
          ),
          child: Row(
            children: [
              Container(
                color: isReceived ? AppColor.black : context.colorScheme.primary,
                width: 4,
              ),
              const SizedBox(width: 8),
              Expanded(child: buildReplyMessage(context)),
            ],
          ),
        ),
      );

  Widget buildReplyMessage(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /*Row(
                children: [
                  Expanded(
                    child: Text(
                      message.senderId != Singletons.I.pref.userData?.id  ?  message.userName ?? "" :"you",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (onCancelReply != null)
                    InkWell(
                      onTap: onCancelReply,
                      child: Icon(Icons.close, size: 16,color: isReceived ? AppColor.black : context.colorScheme.primary,),
                    )
                ],
              ),
              const SizedBox(height: 8),*/
              if (message.msgType == MessageType.text.index + 1) ...[
                getUserName(),
                Builder(builder: (context) {
                  return Text(message.message ?? "", style: const TextStyle(color: Colors.black54));
                }),
              ] else if (message.msgType == MessageType.image.index + 1) ...[
                commonMsgView(
                  context,
                  child: Builder(
                    builder: (context) {
                      ImageData imageData = ImageData.fromJson(jsonDecode(message.message ?? ""));
                      return Singletons.I.pref.userData!.id == message.senderId
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(imageData.imageLocalPath),
                                fit: BoxFit.cover,
                                height: 40,
                                width: 40,
                              ),
                            )
                          : AppImage.squareNetwork(
                              "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageData.imageServerPath}",
                              // size: context.width * 2 / 4,
                              size: 40,
                              fit: BoxFit.cover,
                              radius: 8,
                              placeHolder: AppImages.galleryPlaceholder,
                            );
                    },
                  ),
                ),
              ] else if (message.msgType == MessageType.contact.index + 1) ...[
                commonMsgView(
                  context,
                  child: const SizedBox.shrink(),
                ),
              ] else if (message.msgType == MessageType.audio.index + 1) ...[
                commonMsgView(
                  context,
                  child: const SizedBox.shrink(),
                ),
              ] else if (message.msgType == MessageType.voice.index + 1)
                ...[
                  commonMsgView(
                    context,
                    child: const SizedBox.shrink(),
                  ),
                ]
              else if (message.msgType == MessageType.location.index + 1) ...[
                commonMsgView(
                  context,
                  child: Builder(
                    builder: (context) {
                      GeoTag locationData = GeoTag.fromJson(jsonDecode(message.message ?? ""));
                      return SizedBox(
                        height: 40,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            'https://maps.googleapis.com/maps/api/staticmap?center=${locationData.coordinates.last},${locationData.coordinates.first}&&markers=color:red%7C${locationData.coordinates.last},${locationData.coordinates.first}&zoom=16&key=${AppConstants.googleApiKey}&size=200x200',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else if (message.msgType == MessageType.video.index + 1) ...[
                commonMsgView(
                  context,
                  child: Stack(
                    children: [
                      Builder(
                        builder: (context) {
                          VideoData videoData = VideoData.fromJson(jsonDecode(message.message ?? ""));
                          return Singletons.I.pref.userData!.id == message.senderId
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: videoData.videoLocalThumbnail.isEmpty
                                      ? const AppImage.asset(
                                          AppImages.videoPlaceholder,
                                          fit: BoxFit.cover,
                                          height: 40,
                                        )
                                      : Image.file(
                                          File(videoData.videoLocalThumbnail),
                                          fit: BoxFit.cover,
                                          height: 40,
                                          width: 40,
                                          // color: isReceived ? context.colorScheme.onBackground : AppColor.white,
                                        ),
                                )
                              : AppImage.squareNetwork(
                                  "${Singletons.I.environment.config.chatAttachmentUrl}video/${videoData.videoResponse?.thumbnail}",
                                  // size: context.width * 2 / 4,
                                  size: 40,
                                  fit: BoxFit.cover,
                                  radius: 8,
                                  placeHolder: AppImages.galleryPlaceholder,
                                );
                        },
                      ),
                      Positioned(
                        right: 10,
                        left: 10,
                        top: 10,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
                          height: 4,
                          width: 4,
                          child: const AppImage.asset(
                            AppImages.playIcon,
                            color: AppColor.white,
                            height: 12,
                            width: 12,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ] else if (message.msgType == MessageType.document.index + 1) ...[
                commonMsgView(
                  context,
                  child: const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
        if (onCancelReply != null) ...[
          const Gap(8),
          InkWell(
            onTap: onCancelReply,
            child: Icon(
              Icons.close,
              size: 16,
              color: isReceived ? AppColor.black : context.colorScheme.primary,
            ),
          )
        ],
      ],
    );
  }

  commonMsgView(BuildContext context, {required Widget child}) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getUserName(),
            const Gap(4),
            if (message.msgType == MessageType.image.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.gallery,
              ),
            ] else if (message.msgType == MessageType.contact.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.myContacts,
              ),
            ] else if (message.msgType == MessageType.audio.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.music,
              ),
            ] else if (message.msgType == MessageType.voice.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.chatAudio,
              ),
            ] else if (message.msgType == MessageType.document.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.document,
              ),
            ] else if (message.msgType == MessageType.location.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.locationIcon,
              ),
            ] else if (message.msgType == MessageType.video.index + 1) ...[
              getMsgTypeView(
                context,
                imageType: AppImages.video,
              ),
            ],
          ],
        ),
        const Spacer(),
        child,
      ],
    );
  }

  getUserName() {
    return Text(
      message.senderId != Singletons.I.pref.userData?.id ? message.userName ?? "" : "you",
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }

  getMsgTypeView(
    BuildContext context, {
    required String imageType,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppImage.asset(imageType, height: 10, color: isReceived ? AppColor.textPrimary : AppColor.primaryDark),
        const Gap(4),
        Text(
          getAttachmentName(),
          maxLines: 1,
          style: context.textTheme.bodyMedium?.copyWith(color: isReceived ? AppColor.textPrimary : AppColor.primaryDark),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  String getAttachmentName() {
    if (message.msgType == MessageType.image.index + 1) {
      return "photo";
    } else if (message.msgType == MessageType.contact.index + 1) {
      SyncContactDataResponse contactDataResponse = SyncContactDataResponse.fromJson(jsonDecode(message.message ?? ""));
      return "contact : ${contactDataResponse.name}";
    } else if (message.msgType == MessageType.audio.index + 1) {
      AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
      return "audio : ${audioData.audioName}";
    } else if (message.msgType == MessageType.voice.index + 1) {
      return "voice message";
    } else if (message.msgType == MessageType.document.index + 1) {
      DocumentData documentData = DocumentData.fromJson(jsonDecode(message.message ?? ""));
      return "document : ${documentData.docsName}";
    } else if (message.msgType == MessageType.location.index + 1) {
      // GeoTag locationData = GeoTag.fromJson(jsonDecode(message.message ?? ""));
      return "location";
    } else if (message.msgType == MessageType.video.index + 1) {
      return "video";
    } else {
      return "";
    }
  }
}
