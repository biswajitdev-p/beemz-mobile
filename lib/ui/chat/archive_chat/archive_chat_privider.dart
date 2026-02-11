part of 'archive_chat.dart';

class ArchiveChatProvider extends BaseProvider {
  List<InboxDetails> chatList = <InboxDetails>[];
  final List<StreamSubscription> listStreamSubscription = [];
  List<String> archiveSelectList = [];

  ArchiveChatProvider(super.context) {
     Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
  }

  @override
  void onCreate() {
    getArchiveInboxDetails();
    super.onCreate();
  }

  Future<void> getArchiveInboxDetails() async {
    List<InboxDetails> list = await Singletons.I.database.getInboxDetails(pref.userData!.id!);
    List<InboxDetails> listBusiness = await Singletons.I.database.getBusinessInboxDetails(pref.userData!.id!);
    List<InboxDetails> listGroups = await Singletons.I.database.getGroupInboxDetails(pref.userData!.id!);

    chatList = List.from(list.where((element) => element.archive == 1))
      ..addAll(listBusiness.where((element) => element.archive == 1))
      ..addAll(listGroups.where((element) => element.archive == 1))
      ..sort((a, b) => a.createdAt?.millisecond.compareTo(b.createdAt?.millisecond ?? 0) ?? 0);

    if (chatList.isEmpty) {
      Navigator.pop(context,true);
    }

    var unReadChatCount = chatList.where((element) => element.unreadCount > 0);
    eventBus.fire("chatUnReadCount", unReadChatCount.length);

    // socket.emit("onlineStatuses", {"chats": chatIds});
    notifyListeners();
  }

  void _onBusEvent(BusEvent event) {
    switch (event.tag) {
      case "updateProfile":
        var user = event.data as ChatUser;

        var listChats = List<InboxDetails>.from(chatList);
        var index =
        listChats.indexWhere((element) => element.receiverId == user.id);

        if (index != -1) {
          var chat = listChats[index].copyWith(user: user);

          listChats
            ..removeAt(index)
            ..insert(0, chat);

          chatList = listChats;
          chatList = List.from(chatList);
          notifyListeners();
        }
        break;
      case "message":
        var message = event.data as Message;
        var listChats = List<InboxDetails>.from(chatList);
        var index = message.convType == ConvType.user.index + 1
            ? listChats
            .indexWhere((element) => element.receiverId == message.senderId)
            : listChats
            .indexWhere((element) => element.chatId == message.chatId);
     //   print("object : $index");
        if (index != -1) {
          var chat = listChats[index];

          if (message.msgType == MessageType.groupAction.index + 1) {
            AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));
            // Log.debug(
            //     "addRemoveMemberDataFromEditInfo: ${addRemoveMemberData.toJson()}");
            if (addRemoveMemberData.type == GroupAction.updateGroupInfo.value) {
              AddEditGroupData addEditGroupData = AddEditGroupData.fromJson(
                  jsonDecode(addRemoveMemberData.message ?? ""));
              // Log.debug(
              //     "addEditGroupDataFromEditInfo: ${addEditGroupData.toJson()}");
              var currentChat = listChats[index];
              chat = listChats[index].copyWith(
                message: message.message,
                messageDate: message.createdDate,
                msgType: message.msgType,
                readStatus: message.readStatus,
                messageSenderId: message.senderId,
                mId: message.id,
                unreadCount: message.senderId == pref.userData?.id ? 0 : 1,
                group: Group(
                  id: currentChat.groupData?.id ?? "",
                  name: addEditGroupData.title,
                  userId: currentChat.groupData?.userId,
                  image: addEditGroupData.image,
                  description: addEditGroupData.description,
                  geoTag: addEditGroupData.geoTag,
                  private: addEditGroupData.isPrivate,
                ),
              );
            } else {
              chat = getChatData(listChats[index], message);
            }
          } else {
            chat = getChatData(listChats[index], message);
          }

          listChats
            ..removeAt(index)
            ..insert(0, chat);

        //  print("chat ->$chat");

          chatList = listChats;

          notifyListeners();
        } else {
          getArchiveInboxDetails();
        }
        break;
      case "online":
        var userId = event.data["from"];
        var status = event.data["status"];

        var listChats = List<InboxDetails>.from(chatList);
        var index =
        listChats.indexWhere((element) => element.receiverId == userId);

        if (index != -1) {
          var chat = listChats[index].copyWith(online: status == 1);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;


          notifyListeners();
        }

        break;
      case "deleteMessage":
        var message = event.data as Message;
        updateDeleteMessage(message: message);
        break;
      case "typing":
        var userId = event.data["from"];
        var status = event.data["status"];
        var type = event.data["type"] ?? ConvType.user.index + 1;
        var chatId = event.data["to"];
        var typingBy = event.data["userName"] ?? "";

        var listChats = List<InboxDetails>.from(chatList);
        var index = listChats.indexWhere((element) =>
        type == ConvType.user.index + 1
            ? element.receiverId == userId
            : element.chatId == chatId);

        if (index != -1) {
          // && listChats[index].typing != (status == 1)
          var chat = listChats[index]
              .copyWith(typing: status == 1, typingBy: typingBy);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;
          chatList = listChats;

          notifyListeners();
        }
        break;
      case "readMessage":
        var mId = event.data["mId"];

        var listChats = List<InboxDetails>.from(chatList);
        var index = listChats.indexWhere((element) => element.mId == mId);

        if (index != -1) {
          var chat = listChats[index].copyWith(readStatus: 3);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;


          notifyListeners();
        }

        break;
      case "delivered":
        var mId = event.data["mId"];

        var listChats = List<InboxDetails>.from(chatList);
        var index = listChats.indexWhere(
                (element) => element.mId == mId && element.readStatus! < 2);

        if (index != -1) {
          var chat = listChats[index].copyWith(readStatus: 2);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;


          notifyListeners();
        }
        break;
      case "readAllMessages":
        var from = event.data["from"];
        var type = event.data["type"];

        if (type == ConvType.business.index + 1 ||
            type == ConvType.group.index + 1) {
          var chatId = event.data["chatId"];

          var listChats = List<InboxDetails>.from(chatList);
          var index =
          listChats.indexWhere((element) => element.chatId != chatId);

          if (index != -1) {
            var chat = listChats[index].copyWith(readStatus: 3);

            listChats
              ..removeAt(index)
              ..insert(index, chat);

            chatList = listChats;


            notifyListeners();
          }
        } else {
          var listChats = List<InboxDetails>.from(chatList);
          var index = listChats
              .indexWhere((element) => element.messageSenderId != from);

          if (index != -1) {
            var chat = listChats[index].copyWith(readStatus: 3);

            listChats
              ..removeAt(index)
              ..insert(index, chat);

            chatList = listChats;


            notifyListeners();
          }
        }

        break;
      case "onlineStatuses":
        var chats = event.data as List<dynamic> /*["chats"] as List<dynamic>*/;

        var listChats = List<InboxDetails>.from(chatList);

        listChats = listChats.map((e) {
          var chat = chats.firstWhere(
                  (element) => element["senderId"] == e.receiverId,
              orElse: () => null);
          if (chat != null) {
            e = e.copyWith(online: chat["status"] == 1);
          }
          return e;
        }).toList();

        chatList = listChats;

        notifyListeners();

        break;
      case "blockUnblock":
      case "closeConversation":
      case "openConversation":
        getArchiveInboxDetails();
        break;
      case AppConstants.actionMessage:
        getArchiveInboxDetails();
        break;
      case AppConstants.refreshInboxChat:
        getArchiveInboxDetails();
        break;
    }
  }
  
  Future<void> onChatTap({required InboxDetails inboxDetails}) async {
    context.hideKeyboard();
    if (inboxDetails.type == ConvType.user.index + 1) {
      await Navigator.of(context)
          .pushNamed(
        ChatView.routeName,
        arguments: inboxDetails,
      )
          .then((value) {
        if (inboxDetails.unreadCount > 0) {
          pref.unReadChatCount = pref.unReadChatCount - 1;
        }
      });
    } else if (inboxDetails.type == ConvType.group.index + 1) {
      await Navigator.of(context).pushNamed(
        GroupChatView.routeName,
        arguments: inboxDetails,
      );
    } else {
      await Navigator.of(context).pushNamed(
        BusinessChatView.routeName,
        arguments: inboxDetails,
      );
    }

    getArchiveInboxDetails();
  }

  String getName(InboxDetails inboxDetails) {
    if (inboxDetails.type == ConvType.user.index + 1) {
      return inboxDetails.user?.name ?? "";
    } else if (inboxDetails.type == ConvType.group.index + 1) {
      return inboxDetails.groupData?.name ?? "";
    } else if (inboxDetails.type == ConvType.business.index + 1) {
      if (inboxDetails.receiverId != null) {
        return inboxDetails.receiverId == pref.userData?.id
            ? "${inboxDetails.user?.name}@${inboxDetails.business?.name}"
            : "${inboxDetails.employee?.first.name}@${inboxDetails.business?.name}";
      } else {
        return (Singletons.I.pref.userData?.id == inboxDetails.user?.id
            ? "${inboxDetails.business?.name}"
            : "${inboxDetails.user?.name}@${inboxDetails.business?.name}");
      }
    }
    return "";
  }

  String getLastMessageTime(DateTime messageDate) {
    DateTime currentTime = DateTime.now();
    var lastLocalTime = messageDate;
    final difference = currentTime.difference(lastLocalTime);
    if (difference.inHours < 24) {
      if (messageDate.day > currentTime.day) {
        return messageDate.toLocalString("MM/dd/yy");
      } else if (messageDate.day < currentTime.day) {
        return "yesterday";
      } else {
        return messageDate.toLocalString("hh:mm a");
      }
    } else if (difference.inHours >= 24 && difference.inHours < 48) {
      // Log.debug("LastMessageFromTodayToYesterday: ${difference.inHours} ago");
      return "yesterday";
    } else {
      return messageDate.toLocalString("MM/dd/yy");
    }
  }

  void archiveSelection({required int index, required InboxDetails inboxDetails}) {
    // Log.debug("INDEX :$index");

    chatList[index].isArchiveSelected = !chatList[index].isArchiveSelected;
  //  Log.success("chatList[index].isArchiveSelected :${chatList[index].isArchiveSelected}");
    if (chatList[index].isArchiveSelected) {
      archiveSelectList.add(inboxDetails.id ?? "");
    } else if (!chatList[index].isArchiveSelected) {
      archiveSelectList.removeWhere((element) => element == chatList[index].id);
    }
    notifyListeners();
  }

  Future<void> removeArchiveChat() async {
    archiveSelectList.forEach((element) {
     // Log.debug("REM : " + element);
    });

    await database.removeArchive(archiveSelectList).then((value) {
      archiveSelectList.clear();
      getArchiveInboxDetails();
      eventBus.fire("archive_remove",true);
      context.read<NotificationCountProvider>().refreshArchive();
      context.read<NotificationCountProvider>().refresh();
    });
  }

  InboxDetails getChatData(InboxDetails listChat, Message message) {
    return listChat.copyWith(
      message: message.message,
      messageDate: message.createdDate,
      msgType: message.msgType,
      readStatus: message.readStatus,
      messageSenderId: message.senderId,
      mId: message.id,
      unreadCount: message.senderId == pref.userData?.id ? 0 : 1,
    );
  }

  void updateDeleteMessage({
    required Message message,
  }) {
    //Log.debug("DeleteMessageJsonFromUpdate: ${message.toJson()}");
    var messageIndex = chatList.indexWhere((element) {
    //  Log.debug("GetMessageId: ${element.mId}");
      return element.mId == message.id;
    });
    if (messageIndex != -1) {
      chatList[messageIndex] = chatList[messageIndex]
          .copyWith(deletedStatus: DeleteStatus.deleteForEveryOne.index);
      database.updateMessage(message);
      notifyListeners();
    }
  }
}
