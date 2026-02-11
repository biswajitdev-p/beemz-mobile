part of 'share_message_view.dart';

class ShareMessageProvider extends BaseProvider {
  List<InboxDetails> inboxList = [];
  List<InboxDetails> inboxSearchList = [];
  List<InboxDetails> forwardInboxList = [];

  List<Message> listMessages;
  TextEditingController searchController = TextEditingController();

  ShareMessageProvider(super.context, {required this.listMessages}) {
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
        print(" Remove From List-----------------------");
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(element.message ?? ""));
        // Log.debug("GetSimpleTextDataFromChat: ${groupTextMessageData.toJson()}");
        if (groupTextMessageData.type == GroupAction.exitFromGroup.value) {
          // Log.debug("You left from ${element.groupData?.name} group");
        }
      }
    });

    // Log.success("GetInboxList: ${listGroups.map((e) => e.toJson())}");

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

  void forwardMessage() {
    print('=============== >> > > IsForward');
    if (forwardInboxList.isNotEmpty) {
      handleLoader(true);
      forwardInboxList.forEachIndexed((inboxData, inboxIndex) {
        listMessages.forEachIndexed((messageData, messageIndex) {
          final uniqueId = const Uuid().v4();
          // Log.debug("CheckIsForwarded: ${(messageData.isForwarded ?? false) ? true : messageData.senderId != pref.userData?.id}");
          if (inboxData.type == ConvType.user.index + 1) {
            var message = Message(
              id: uniqueId,
              mId: uniqueId,
              message: messageData.convType == ConvType.group.index + 1
                  ? getMessageFromJson(messageData.message ?? "")
                  : messageData.message,
              msgType: messageData.msgType,
              // convType: messageData.convType,
              convType: ConvType.user.index + 1,
              readStatus: ReadStatus.pending.index,
              deletedStatus: 0,
              isForwarded: true,
              senderId: pref.userData?.id,
              // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
              geoTag: getGeoTagLocation(),
              receiverId: inboxData.user?.id,
              createdDate: DateTime.now(),
              updatedDate: DateTime.now(),
              userName: pref.userData?.fullName,
              userPhoto: pref.userData?.profilePic,
            );
            sendUserMessage(
                messageData: message,
                inboxIndex: inboxIndex,
                messageIndex: messageIndex);
          } else if (inboxData.type == ConvType.group.index + 1) {
            // Log.debug("GetMessageConvType: ${messageData.convType}");
            var message = Message(
                id: uniqueId,
                mId: uniqueId,
                message: messageData.convType == ConvType.group.index + 1
                    ? messageData.message
                    : getMessageToJson(messageData.message ?? ""),
                msgType: messageData.msgType,
                groupId: inboxData.groupData?.id,
                convType: ConvType.group.index + 1,
                chatId: inboxData.chatId,
                readStatus: ReadStatus.pending.index,
                deletedStatus: 0,
                senderId: pref.userData?.id,
                // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
                geoTag: getGeoTagLocationForGroupChat(
                    inboxData.groupData?.private ?? false),
                isForwarded: true,
                receiverId: inboxData.groupData?.id,
                createdDate: DateTime.now(),
                updatedDate: DateTime.now(),
                userName: pref.userData?.fullName,
                userPhoto: pref.userData?.profilePic);
            sendGroupMessage(
                message: message,
                inboxIndex: inboxIndex,
                messageIndex: messageIndex);
          } else if (inboxData.type == ConvType.business.index + 1) {
            var message = Message(
                id: uniqueId,
                mId: uniqueId,
                message: messageData.convType == ConvType.group.index + 1
                    ? getMessageFromJson(messageData.message ?? "")
                    : messageData.message,
                msgType: messageData.msgType,
                businessId: inboxData.business?.id,
                businessUserId: inboxData.businessUserId,
                convType: ConvType.business.index + 1,
                chatId: inboxData.chatId,
                readStatus: ReadStatus.pending.index,
                deletedStatus: 0,
                senderId: pref.userData?.id,
                // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
                geoTag: getGeoTagLocationForBusinessChat(),
                receiverId: inboxData.business?.id,
                isForwarded: true,
                createdDate: DateTime.now(),
                updatedDate: DateTime.now(),
                userName: pref.userData?.fullName,
                userPhoto: pref.userData?.profilePic);
            sendBusinessMessage(
                message: message,
                inboxIndex: inboxIndex,
                messageIndex: messageIndex);
          }
        });
      });
    }
  }

  void sendUserMessage(
      {required Message messageData,
      required int inboxIndex,
      required int messageIndex}) {
    // Log.debug("ForwardListLength: ${forwardInboxList.length}");
    socket.emitWithAck("message", data: messageData.toJson(),
        handler: (data) async {
      messageData =
          messageData.copyWith(readStatus: dr.Value(ReadStatus.sent.index));
      await database.insertMessage(messageData).then((value) {
        if (forwardInboxList.length == 1) {
          //   Log.success("Push and Replace From User");
          handleLoader(false);
          eventBus.fire(AppConstants.actionMessage);
          Navigator.of(context).pushNamedAndRemoveUntil(
              ChatView.routeName, ModalRoute.withName(MainView.routeName),
              arguments: forwardInboxList.first);
        } else {
          //     Log.success("Pop From User $inboxIndex ${(forwardInboxList.length - 1)}");
          if (inboxIndex == (forwardInboxList.length - 1) &&
              messageIndex == (listMessages.length - 1)) {
            handleLoader(false);
            //    Log.success("Pop From User");
            Navigator.of(context).pop(true);
          }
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
          // Log.success("Push and Replace From Group");
          eventBus.fire(AppConstants.actionMessage);
          Navigator.of(context).pushNamedAndRemoveUntil(
              GroupChatView.routeName, ModalRoute.withName(MainView.routeName),
              arguments: forwardInboxList.first);
        } else {
          // Log.success("Pop From Group $inboxIndex ${(forwardInboxList.length - 1)}");
          if (inboxIndex == (forwardInboxList.length - 1) &&
              messageIndex == (listMessages.length - 1)) {
            handleLoader(false);
            Navigator.of(context).pop(true);
          }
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
          Navigator.of(context).pushNamedAndRemoveUntil(
              BusinessChatView.routeName,
              ModalRoute.withName(MainView.routeName),
              arguments: forwardInboxList.first);
        } else {
          //  Log.success("Pop From Business $inboxIndex ${(forwardInboxList.length - 1)}");
          if (inboxIndex == (forwardInboxList.length - 1) &&
              messageIndex == (listMessages.length - 1)) {
            handleLoader(false);
            Navigator.of(context).pop(true);
          }
        }
      });
    });
  }

  String getMessageToJson(String editMessageString) {
    return jsonEncode(
      GroupTextMessageData(
        message: editMessageString,
        type: GroupAction.normalMessage.value,
      ),
    );
  }

  String getMessageFromJson(String msgString) {
    // Log.debug("GetMsgString: $msgString");
    GroupTextMessageData groupTextMessageData =
        GroupTextMessageData.fromJson(jsonDecode(msgString));

    return groupTextMessageData.message ?? "";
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
}
