part of 'send_local_share_view.dart';

class SendLocalShareProvider extends BaseProvider {
  // List<LocalShareMediaData> localShareMediaList = [];
  LocalShareArguments localShareArguments;

  List<InboxDetails> inboxList = [];
  List<InboxDetails> inboxSearchList = [];
  List<InboxDetails> forwardInboxList = [];

  TextEditingController searchController = TextEditingController();
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();

  SendLocalShareProvider(super.context, {required this.localShareArguments}) {
    getInboxList();
  }

  getInboxList() async {
    List<InboxDetails> list =
        await Singletons.I.database.getInboxDetails(pref.userData!.id!);
    List<InboxDetails> listBusiness =
        await Singletons.I.database.getBusinessInboxDetails(pref.userData!.id!);
    List<InboxDetails> listGroups =
        await Singletons.I.database.getGroupInboxDetails(pref.userData!.id!);

    listGroups.forEachIndexed((element, index) {
      listGroups.removeWhere(
          (element) => (element.msgType == MessageType.groupAction.index));
      if (element.msgType == MessageType.groupAction.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(element.message ?? ""));
        // Log.debug("GetSimpleTextDataFromChat: ${groupTextMessageData.toJson()}");
        if (groupTextMessageData.type == GroupAction.exitFromGroup.value) {
          // Log.debug("You left from ${element.groupData?.name} group");
        }
      }
    });

    //  Log.success("GetInboxList: ${listGroups.map((e) => e.toJson())}");

    inboxList = List.from(list)
      ..addAll(listBusiness)
      ..addAll(listGroups)
      ..sort((a, b) =>
          a.createdAt?.millisecond.compareTo(b.createdAt?.millisecond ?? 0) ??
          0);

    inboxSearchList = List<InboxDetails>.from(inboxList);

    notifyListeners();
  }

  void searchData(String value) {
    if (value.isNullOrEmpty) {
      inboxSearchList = List<InboxDetails>.from(inboxList);
    } else {
      inboxSearchList.clear();
      var list = inboxList
          .where((e) =>
              (e.user?.name ?? "")
                  .toLowerCase()
                  .contains(value.toLowerCase()) ||
              (e.business?.name ?? "")
                  .toLowerCase()
                  .contains(value.toLowerCase()) ||
              (e.groupData?.name ?? "")
                  .toLowerCase()
                  .contains(value.toLowerCase()))
          .toList();
      inboxSearchList = list;
    }
    notifyListeners();
  }

  void onTap(int index) {
    inboxSearchList[index].isSelect =
        inboxSearchList[index].isSelect == 1 ? 0 : 1;
    forwardInboxList.clear();
    forwardInboxList = List.from(
        inboxSearchList.where((element) => element.isSelect == 1).toList());
    notifyListeners();
  }

  void sendMessage() {
    if (forwardInboxList.isNotEmpty) {
      handleLoader(true);
      if (localShareArguments.localShareMediaList.isNotEmpty) {
        forwardInboxList.forEachIndexed((inboxData, inboxIndex) {
          (localShareArguments.localShareMediaList)
              .forEachIndexed((localSharedMedia, messageIndex) {
            if (inboxData.type == ConvType.user.index + 1) {
              // Log.debug("SendPersonalMessage");
              sendUserMessage(
                  messageData:
                      getPersonalImageVideoMessage(localSharedMedia, inboxData),
                  inboxIndex: inboxIndex,
                  messageIndex: messageIndex);
            } else if (inboxData.type == ConvType.group.index + 1) {
              // Log.debug("SendGroupMessage");
              sendGroupMessage(
                  message:
                      getGroupImageVideoMessage(localSharedMedia, inboxData),
                  inboxIndex: inboxIndex,
                  messageIndex: messageIndex);
            } else if (inboxData.type == ConvType.business.index + 1) {
              // Log.debug("SendBusinessMessage");
              sendBusinessMessage(
                  message:
                      getBusinessImageVideoMessage(localSharedMedia, inboxData),
                  inboxIndex: inboxIndex,
                  messageIndex: messageIndex);
            }
          });
        });
      } else {
        forwardInboxList.forEachIndexed((inboxData, inboxIndex) {
          if (inboxData.type == ConvType.user.index + 1) {
            // Log.debug("SendPersonalTextMessage");
            sendUserMessage(
                messageData: getPersonalTextMessage(
                    inboxData, localShareArguments.shareText ?? ""),
                inboxIndex: inboxIndex,
                messageIndex: 0);
          } else if (inboxData.type == ConvType.group.index + 1) {
            //  Log.debug("SendGroupTextMessage");
            sendGroupMessage(
                message: getGroupTextMessage(
                    inboxData, localShareArguments.shareText ?? ""),
                inboxIndex: inboxIndex,
                messageIndex: 0);
          } else if (inboxData.type == ConvType.business.index + 1) {
            //  Log.debug("SendBusinessTextMessage");
            sendBusinessMessage(
                message: getBusinessTextMessage(
                    inboxData, localShareArguments.shareText ?? ""),
                inboxIndex: inboxIndex,
                messageIndex: 0);
          }
        });
      }
    }
  }

  // void uploadImageOrVideo(int index) {
  //   var imageVideoData = localShareArguments.localShareMediaList[index];
  //   if (imageVideoData.sharedReceivedMediaType == SharedMediaType.image.index) {
  //     processData<dynamic>(
  //       _chatRepository.uploadImage(imagePath: imageVideoData.localPath),
  //       showLoading: true,
  //       onSuccess: (data) {
  //         Log.error("UPLOAD_IMAGE: ${data["image"]}");
  //         localShareArguments.localShareMediaList[index] = imageVideoData.copyWith(serverPath: data["image"]);
  //         if ((localShareArguments.localShareMediaList).length == index + 1) {
  //           sendMessage();
  //         } else {
  //           uploadImageOrVideo(index + 1);
  //         }
  //       },
  //     );
  //   } else if (imageVideoData.sharedReceivedMediaType == SharedMediaType.video.index) {
  //     processData<VideoResponse>(
  //       _chatRepository.uploadVideo(videoPath: imageVideoData.localPath),
  //       showLoading: true,
  //       onSuccess: (data) {
  //         Log.error("UPLOAD_VIDEO_DATA: ${data.toJson()}");
  //         localShareArguments.localShareMediaList[index] = imageVideoData.copyWith(videoResponse: data);
  //         if ((localShareArguments.localShareMediaList).length == index + 1) {
  //           sendMessage();
  //         } else {
  //           uploadImageOrVideo(index + 1);
  //         }
  //       },
  //     );
  //   }
  // }
  void uploadImageOrVideo(int index) {
    var imageVideoData = localShareArguments.localShareMediaList[index];
    if (imageVideoData.sharedReceivedMediaType == SharedMediaType.image.index) {
      processData<dynamic>(
        _chatRepository
            .uploadMultipleImage(imagePaths: [imageVideoData.localPath]),
        showLoading: true,
        onSuccess: (data) {
          List<String> images = List<String>.from(data["images"]);
          for (String image in images) {
            Log.error("UPLOAD_IMAGE: $image");
            localShareArguments.localShareMediaList[index] =
                imageVideoData.copyWith(serverPath: image);

            if ((localShareArguments.localShareMediaList).length == index + 1) {
              sendMessage();
            } else {
              uploadImageOrVideo(index + 1);
            }
          }
        },
      );
    } else if (imageVideoData.sharedReceivedMediaType ==
        SharedMediaType.video.index) {
      processData<List<VideoResponse>>(
        _chatRepository
            .uploadMultipleVideos(videoPaths: [imageVideoData.localPath]),
        showLoading: true,
        onSuccess: (data) {
          for (VideoResponse i in data) {
            Log.error("UPLOAD_VIDEO_DATA: ${i.toJson()}");
            localShareArguments.localShareMediaList[index] =
                imageVideoData.copyWith(videoResponse: i);
            if ((localShareArguments.localShareMediaList).length == index + 1) {
              sendMessage();
            } else {
              uploadImageOrVideo(index + 1);
            }
          }
        },
      );
    }
  }

  Message getPersonalImageVideoMessage(
      LocalShareMediaData localSharedMedia, InboxDetails inboxData) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: localSharedMedia.sharedReceivedMediaType ==
                SharedMediaType.image.index
            ? jsonEncode(
                ImageData(
                  imageLocalPath: localSharedMedia.localPath.trim(),
                  imageServerPath: localSharedMedia.serverPath?.trim(),
                ),
              )
            : jsonEncode(
                VideoData(
                  videoLocalPath: localSharedMedia.localPath.trim(),
                  videoLocalThumbnail: localSharedMedia.thumbnail ?? "",
                  videoResponse: localSharedMedia.videoResponse,
                ),
              ),
        chatId: inboxData.chatId,
        msgType: localSharedMedia.sharedReceivedMediaType ==
                SharedMediaType.image.index
            ? MessageType.image.index + 1
            : MessageType.video.index + 1,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.user.index + 1,
        deletedStatus: 0,
        geoTag: getGeoTagLocation(),
        senderId: pref.userData?.id,
        receiverId: inboxData.receiverId,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  void sendUserMessage(
      {required Message messageData,
      required int inboxIndex,
      required int messageIndex}) {
    // Log.debug("ForwardListLength: ${forwardInboxList.length}");
    socket.emitWithAck("message", data: messageData.toJson(),
        handler: (data) async {
      print(
          "${messageData},==================================================================================================mesagedataa");
//Log.debug("SendMessageFromSendLocalShare");
      messageData =
          messageData.copyWith(readStatus: dr.Value(ReadStatus.sent.index));
      await database.insertMessage(messageData).then((value) {
        if (forwardInboxList.length == 1) {
          //    Log.success("Push and Replace From User");
          handleLoader(false);
          // eventBus.fire(AppConstants.actionMessage);
          Navigator.of(context).pushReplacementNamed(ChatView.routeName,
              arguments: forwardInboxList.first);
        } else {
          //   Log.success("Pop From User $inboxIndex ${(forwardInboxList.length - 1)}");
          popFromSendMessage(
              messageIndex: messageIndex, inboxIndex: inboxIndex);
        }
      });
    });
  }

  void sendGroupMessage(
      {required Message message,
      required int inboxIndex,
      required int messageIndex}) {
    socket.emitWithAck("groupMessage", data: message.toJson(),
        handler: (data) async {
      message = message.copyWith(readStatus: dr.Value(ReadStatus.sent.index));
      await database.insertMessage(message).then((value) {
        if (forwardInboxList.length == 1) {
          handleLoader(false);
          //  Log.success("Push and Replace From Group");
          eventBus.fire(AppConstants.actionMessage);
          Navigator.of(context).pushReplacementNamed(GroupChatView.routeName,
              arguments: forwardInboxList.first);
        } else {
          //    Log.success("Pop From Group $inboxIndex ${(forwardInboxList.length - 1)}");
          popFromSendMessage(
              messageIndex: messageIndex, inboxIndex: inboxIndex);
        }
      });
    });
  }

  void sendBusinessMessage(
      {required Message message,
      required int inboxIndex,
      required int messageIndex}) {
    socket.emitWithAck("businessMessage", data: message.toJson(),
        handler: (data) async {
      message = message.copyWith(readStatus: dr.Value(ReadStatus.sent.index));
      await database.insertMessage(message).then((value) {
        if (forwardInboxList.length == 1) {
          handleLoader(false);
          // Log.success("Push and Replace From Business");
          eventBus.fire(AppConstants.actionMessage);
          Navigator.of(context).pushReplacementNamed(BusinessChatView.routeName,
              arguments: forwardInboxList.first);
        } else {
          //   Log.success("Pop From Business $inboxIndex ${(forwardInboxList.length - 1)}");
          popFromSendMessage(
              messageIndex: messageIndex, inboxIndex: inboxIndex);
        }
      });
    });
  }

  GeoTag? getGeoTagLocationForGroupChat(bool privateGroup) {
    // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
    if (((pref.userData?.permissions?.location.withPublic ?? false)) &&
        !privateGroup) {
      return pref.geoTag;
    } else {
      return null;
    }
  }

  GeoTag? getGeoTagLocation() {
    if ((pref.userData?.permissions?.location.notShared ?? false) ||
        (pref.userData?.permissions?.location.whileUsingApp ?? false)) {
      return null;
    } else {
      return pref.geoTag;
    }
  }

  GeoTag? getGeoTagLocationForBusinessChat() {
    if (((pref.userData?.permissions?.location.withPublic ?? false))) {
      return pref.geoTag;
    } else {
      return null;
    }
  }

  Message getPersonalTextMessage(InboxDetails inboxData, String shareText) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: shareText,
        chatId: inboxData.chatId,
        msgType: MessageType.text.index + 1,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.user.index + 1,
        deletedStatus: 0,
        geoTag: getGeoTagLocation(),
        senderId: pref.userData?.id,
        receiverId: inboxData.receiverId,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  Message getGroupTextMessage(InboxDetails inboxData, String shareText) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: jsonEncode(
          GroupTextMessageData(
            message: shareText,
            type: GroupAction.normalMessage.value,
          ),
        ),
        chatId: inboxData.chatId,
        msgType: MessageType.text.index + 1,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.group.index + 1,
        groupId: inboxData.groupData?.id,
        deletedStatus: 0,
        geoTag: getGeoTagLocationForGroupChat(
            inboxData.groupData?.private ?? false),
        senderId: pref.userData?.id,
        receiverId: inboxData.groupData?.id,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  Message getBusinessTextMessage(InboxDetails inboxData, String shareText) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: shareText,
        chatId: inboxData.chatId,
        msgType: MessageType.text.index + 1,
        businessId: inboxData.business?.id,
        businessUserId: inboxData.businessUserId,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.business.index + 1,
        deletedStatus: 0,
        geoTag: getGeoTagLocationForBusinessChat(),
        senderId: pref.userData?.id,
        receiverId: inboxData.business?.id,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  Message getGroupImageVideoMessage(
      LocalShareMediaData localSharedMedia, InboxDetails inboxData) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: jsonEncode(
          GroupTextMessageData(
            message: localSharedMedia.sharedReceivedMediaType ==
                    SharedMediaType.image.index
                ? jsonEncode(
                    ImageData(
                      imageLocalPath: localSharedMedia.localPath.trim(),
                      imageServerPath: localSharedMedia.serverPath?.trim(),
                    ),
                  )
                : jsonEncode(
                    VideoData(
                      videoLocalPath: localSharedMedia.localPath.trim(),
                      videoLocalThumbnail: localSharedMedia.thumbnail ?? "",
                      videoResponse: localSharedMedia.videoResponse,
                    ),
                  ),
            type: GroupAction.normalMessage.value,
          ),
        ),
        chatId: inboxData.chatId,
        msgType: localSharedMedia.sharedReceivedMediaType ==
                SharedMediaType.image.index
            ? MessageType.image.index + 1
            : MessageType.video.index + 1,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.group.index + 1,
        groupId: inboxData.groupData?.id,
        deletedStatus: 0,
        geoTag: getGeoTagLocationForGroupChat(
            inboxData.groupData?.private ?? false),
        senderId: pref.userData?.id,
        receiverId: inboxData.groupData?.id,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;

    /* var message = Message(
        id: const Uuid().v4(),
        message: messageData.convType == ConvType.group.index + 1 ? messageData.message : getMessageToJson(messageData.message ?? ""),
        msgType: messageData.msgType,
        groupId: inboxData.groupData?.id,
        convType: ConvType.group.index + 1,
        chatId: inboxData.chatId,
        readStatus: ReadStatus.pending.index,
        deletedStatus: 0,
        senderId: pref.userData?.id,
        // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
        geoTag: getGeoTagLocationForGroupChat(inboxData.groupData?.private ?? false),
        isForwarded: (messageData.isForwarded ?? false) ? true : messageData.senderId != pref.userData?.id,
        receiverId: inboxData.groupData?.id,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);*/
  }

  Message getBusinessImageVideoMessage(
      LocalShareMediaData localSharedMedia, InboxDetails inboxData) {
    Message message;
    final uniqueId = const Uuid().v4();
    message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: localSharedMedia.sharedReceivedMediaType ==
                SharedMediaType.image.index
            ? jsonEncode(
                ImageData(
                  imageLocalPath: localSharedMedia.localPath.trim(),
                  imageServerPath: localSharedMedia.serverPath?.trim(),
                ),
              )
            : jsonEncode(
                VideoData(
                  videoLocalPath: localSharedMedia.localPath.trim(),
                  videoLocalThumbnail: localSharedMedia.thumbnail ?? "",
                  videoResponse: localSharedMedia.videoResponse,
                ),
              ),
        chatId: inboxData.chatId,
        msgType: localSharedMedia.sharedReceivedMediaType ==
                SharedMediaType.image.index
            ? MessageType.image.index + 1
            : MessageType.video.index + 1,
        businessId: inboxData.business?.id,
        businessUserId: inboxData.businessUserId,
        readStatus: ReadStatus.pending.index,
        convType: ConvType.business.index + 1,
        deletedStatus: 0,
        geoTag: getGeoTagLocationForBusinessChat(),
        senderId: pref.userData?.id,
        receiverId: inboxData.business?.id,
        replyMessage: null,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  void popFromSendMessage({
    required int inboxIndex,
    required int messageIndex,
  }) {
    if (inboxIndex == (forwardInboxList.length - 1)) {
      if (localShareArguments.localShareMediaList.isNotEmpty) {
        if (messageIndex ==
            ((localShareArguments.localShareMediaList).length - 1)) {
          //  Log.debug("POP From image/video");
          handleLoader(false);
          Navigator.of(context).pop();
        }
      } else {
        //  Log.debug("POP From text");
        handleLoader(false);
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    Singletons.I.eventBus.fire(AppConstants.refreshInboxChat, true);
    super.dispose();
  }
}

class LocalShareArguments {
  final List<LocalShareMediaData> localShareMediaList;
  final String? shareText;

  const LocalShareArguments({
    this.localShareMediaList = const [],
    this.shareText,
  });
}
