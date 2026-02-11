part of 'inbox_list_view.dart';

class InboxListProvider extends BaseProvider {
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  bool isFromMenu = false;
  bool isArchiveEnable = false;
  bool isSearchEnable = false;
  bool isBackUpAvailable = false;
  double longitude = 0;
  double latitude = 0;
  int notificationCount = 0;
  Timer? _timer;

  List<PopupMenuData> popUpMenu = [
    PopupMenuData(
      id: 1,
      name: S.current.chatBackup,
      image: AppImages.backup,
    ),
    PopupMenuData(
      id: 2,
      name: S.current.restoreChatBackup,
      image: AppImages.emptyBackupIcon,
    ),
  ];

  InboxListProvider(super.context, this.isFromMenu) {
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
    print("Hiiiiiiiiiii");
    getInboxDetails();
    //* chat sync listern to refresh the chat data
    context.read<AppProvider>().isChatSyncing.addListener(progressListener);
    // getInboxMessages();
    checkBackUpAvailable();
    submitLocation();
    unReadNotificationCount();
  }

  void progressListener() {
    if (!context.read<AppProvider>().isChatSyncing.value) {
      getInboxDetails();
    }
  }

  TextEditingController searchController = TextEditingController();
  final scaffoldKey = GlobalKey<ScaffoldState>();

  List<InboxDetails> chatList = <InboxDetails>[];
  List<InboxDetails> chatListArchive = <InboxDetails>[];

  List<InboxDetails> searchChatList = <InboxDetails>[];

  List<InboxDetails> userChatList = <InboxDetails>[];
  final List<StreamSubscription> listStreamSubscription = [];
  List<InboxDetails> selectedConversation = [];

  List<Message> listOfMessages = [];

  // Future<void> getInboxMessages() async {
  //   var messages = await database.getAllMessages(pref.userData?.id ?? "");
  //   // inspect(messages);
  //   print("getInboxMessages---------------");
  //   // Log.success("MESSAGES LENGTH :${messages.length}");
  // }

  Future<void> getInboxDetails() async {
    print("Get In Box Detail--------------- ::${pref.userData!.id!}");
    List<InboxDetails> list =
        await Singletons.I.database.getInboxDetails(pref.userData!.id!);
    List<InboxDetails> listBusiness =
        await Singletons.I.database.getBusinessInboxDetails(pref.userData!.id!);
    List<InboxDetails> listGroups =
        await Singletons.I.database.getGroupInboxDetails(pref.userData!.id!);
    // inspect(listGroups);
    print("List Grouppp=-============");
    print("chat data ========== ${jsonEncode(listGroups)}");

    var chatIds = await database.getConversationReceivers();
    // var groupList = listGroups.where((element) => (element.message ?? "").isNotEmpty)..toList();
    // var businessList = listBusiness.where((element) => (element.message ?? "").isNotEmpty)..toList();

    Log.success("chatList DATA ::: ${jsonEncode(list)}");
    Log.success("listBusiness DATA ::: ${jsonEncode(listBusiness)}");
    Log.success("listGroups DATA ::: ${jsonEncode(listGroups)}");
    // Log.success("listGroupsFilter DATA ::: ${groupList.length}");
    // Log.success("listBusinessFilter DATA ::: ${businessList.length}");

    chatList = List.from(list.where((element) => element.archive == 0))
      ..addAll(listBusiness.where((element) => element.archive == 0))
      // ..addAll(businessList.where((element) => element.archive == 0))
      ..addAll(listGroups.where((element) => element.archive == 0))
      // ..addAll(groupList.where((element) => element.archive == 0))
      ..sort((a, b) => a.messageDate == null
          ? 1
          : (b.messageDate)?.compareTo(a.messageDate!) ?? -1);

    searchChatList = chatList;
    print("${searchChatList.length}List Grouppp=-============");
    //  inspect(searchChatList);

    chatListArchive = List.from(list.where((element) => element.archive == 1))
      ..addAll(listBusiness.where((element) => element.archive == 1))
      // ..addAll(businessList.where((element) => element.archive == 1))
      ..addAll(listGroups.where((element) => element.archive == 1))
      // ..addAll(groupList.where((element) => element.archive == 1))
      ..sort((a, b) => a.messageDate == null
          ? 1
          : (b.messageDate)?.compareTo(a.messageDate!) ?? -1);

    socket.emit("onlineStatuses", {"chats": chatIds});
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    scaffoldKey.currentState?.dispose();
    _timer?.cancel();
    context.read<AppProvider>().isChatSyncing.removeListener(progressListener);
    for (var subscription in listStreamSubscription) {
      subscription.cancel();
    }
    super.dispose();
  }

  void onPressed() async {
    var getOtpReq = GetOtpReq(
      username: {
        UserNameType.email.index.toString(): pref.userData?.email,
      },
      device: Platform.isAndroid ? 1 : 2,
      reason: ResendOtpType.forForgotPassword.name,
    );
    processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
      var mobileData = MobileData(
          email: pref.userData?.email,
          loginOrSignUp: LoginSignUpVerify.email,
          userComeFrom: UserComeFrom.signup,
          isMobile: false);
      Navigator.of(context)
          .pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
    });
  }

  Future<void> onChatTap({required InboxDetails inboxDetails}) async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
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
              getMessageUnread();
            });
          } else if (inboxDetails.type == ConvType.group.index + 1) {
            await Navigator.of(context).pushNamed(
              GroupChatView.routeName,
              arguments: inboxDetails,
            ).then((value) {
              if (inboxDetails.unreadCount > 0) {
                pref.unReadChatCount = pref.unReadChatCount - 1;
              }
              getMessageUnread();
            });
          } else {
            await Navigator.of(context).pushNamed(
              BusinessChatView.routeName,
              arguments: inboxDetails,
            )
                .then((value) {
              if (inboxDetails.unreadCount > 0) {
                pref.unReadChatCount = pref.unReadChatCount - 1;
              }
              getMessageUnread();
            });
            print(
                '====+++++++ ++ + ++==== > Business : ${inboxDetails.business?.businessLocationName}');
          }
          getInboxDetails();
        }
      } else {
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
            getMessageUnread();
          });
        } else if (inboxDetails.type == ConvType.group.index + 1) {
          await Navigator.of(context).pushNamed(
            GroupChatView.routeName,
            arguments: inboxDetails,
          )
              .then((value) {
            if (inboxDetails.unreadCount > 0) {
              pref.unReadChatCount = pref.unReadChatCount - 1;
            }
            getMessageUnread();
          });
          ;
        } else {
          await Navigator.of(context).pushNamed(
            BusinessChatView.routeName,
            arguments: inboxDetails,
          )
              .then((value) {
            if (inboxDetails.unreadCount > 0) {
              pref.unReadChatCount = pref.unReadChatCount - 1;
            }
            getMessageUnread();
          });
          print(
              '====+++++++ ++ + ++==== > Business : ${inboxDetails.business?.businessLocationName}');
        }
      }
    }
  }


  // Future<void> onChatTap({required InboxDetails inboxDetails}) async {
  //   if (!pref.isVerifyShow) {
  //     ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
  //     return;
  //   }
  //   if (pref.isBusinessSelect && !pref.isBusinessVerify) {
  //     ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
  //     return;
  //   }
  //   context.hideKeyboard();
  //   Future<void> navigateAndHandleUnreadCount(
  //       String routeName, InboxDetails details) async {
  //     await Navigator.of(context)
  //         .pushNamed(routeName, arguments: details)
  //         .then((value) {
  //       if (details.unreadCount > 0) {
  //         pref.unReadChatCount -= 1;
  //         print("Unread chat count: ${pref.unReadChatCount}");
  //       }
  //       getMessageUnread();
  //     });
  //   }
  //   if (inboxDetails.type == ConvType.user.index + 1) {
  //     await navigateAndHandleUnreadCount(ChatView.routeName, inboxDetails);
  //   } else if (inboxDetails.type == ConvType.group.index + 1) {
  //     await navigateAndHandleUnreadCount(GroupChatView.routeName, inboxDetails);
  //   } else {
  //     await navigateAndHandleUnreadCount(
  //         BusinessChatView.routeName, inboxDetails);
  //     if (inboxDetails.business != null) {
  //       print('Business: ${inboxDetails.business?.businessLocationName}');
  //     }
  //   }

  //   // Get updated inbox details after navigation
  //   getInboxDetails();
  // }


  void _onBusEvent(BusEvent event) {
    switch (event.tag) {
      case "updateProfile":
        var user = event.data as ChatUser;

        var listChats = List<InboxDetails>.from(searchChatList);
        var index =
            listChats.indexWhere((element) => element.receiverId == user.id);

        if (index != -1) {
          var chat = listChats[index].copyWith(user: user);

          listChats
            ..removeAt(index)
            ..insert(0, chat);

          chatList = listChats;
          searchChatList = List.from(chatList);
          notifyListeners();
        }
        break;
      case "message":
        var message = event.data as Message;
        var listChats = List<InboxDetails>.from(searchChatList);
        var index = message.convType == ConvType.user.index + 1
            ? listChats
                .indexWhere((element) => element.receiverId == message.senderId)
            : listChats
                .indexWhere((element) => element.chatId == message.chatId);
        // print("object : $index");
        if (index != -1) {
          print("message Case-----------");
          var chat = listChats[index];

          if (message.msgType == MessageType.groupAction.index + 1) {
            AddRemoveMemberData addRemoveMemberData =
                AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));
            // Log.debug(
            //   "addRemoveMemberDataFromEditInfo: ${addRemoveMemberData.toJson()}");
            if (addRemoveMemberData.type == GroupAction.updateGroupInfo.value) {
              print("message Case 111-----------");
              AddEditGroupData addEditGroupData = AddEditGroupData.fromJson(
                  jsonDecode(addRemoveMemberData.message ?? ""));
              //Log.debug(
              //   "addEditGroupDataFromEditInfo: ${addEditGroupData.toJson()}");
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
          searchChatList = chatList;
          notifyListeners();
        } else {
          getInboxDetails();
        }
        break;
      case "online":
        var userId = event.data["from"];
        var status = event.data["status"];

        var listChats = List<InboxDetails>.from(searchChatList);
        var index =
            listChats.indexWhere((element) => element.receiverId == userId);

        if (index != -1) {
          var chat = listChats[index].copyWith(online: status == 1);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;
          searchChatList = chatList;

          notifyListeners();
        }

        break;
      case "deleteMessage":
        var message = event.data as Message;
        updateDeleteMessage(message: message);
        break;
      case "app_in_foreground":
        submitLocation();
        break;
      case "typing":
        print("$event.data['from'] event.data----------------------------");
        var userId = event.data["from"];
        var status = event.data["status"];
        var type = event.data["type"] ?? ConvType.user.index + 1;
        var chatId = event.data["to"];
        var typingBy = event.data["userName"] ?? "";

        var listChats = List<InboxDetails>.from(searchChatList);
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
          searchChatList = listChats;

          notifyListeners();
        }
        break;
      case "readMessage":
        var mId = event.data["mId"];

        var listChats = List<InboxDetails>.from(searchChatList);
        var index = listChats.indexWhere((element) => element.mId == mId);

        if (index != -1) {
          var chat = listChats[index].copyWith(readStatus: 3);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;
          searchChatList = chatList;

          notifyListeners();
        }

        break;
      case "delivered":
        var mId = event.data["mId"];

        var listChats = List<InboxDetails>.from(searchChatList);
        var index = listChats.indexWhere((element) =>
            (element.id == mId || element.mId == mId) &&
            element.readStatus! < 2);

        if (index != -1) {
          var chat = listChats[index].copyWith(readStatus: 2);

          listChats
            ..removeAt(index)
            ..insert(index, chat);

          chatList = listChats;
          searchChatList = chatList;

          notifyListeners();
        }
        break;
      case "readAllMessages":
        var from = event.data["from"];
        var type = event.data["type"];

        if (type == ConvType.business.index + 1 ||
            type == ConvType.group.index + 1) {
          var chatId = event.data["chatId"];

          var listChats = List<InboxDetails>.from(searchChatList);
          var index =
              listChats.indexWhere((element) => element.chatId != chatId);

          if (index != -1) {
            var chat = listChats[index].copyWith(readStatus: 3);

            listChats
              ..removeAt(index)
              ..insert(index, chat);

            chatList = listChats;
            searchChatList = chatList;

            notifyListeners();
          }
        } else {
          var listChats = List<InboxDetails>.from(searchChatList);
          var index = listChats
              .indexWhere((element) => element.messageSenderId != from);

          if (index != -1) {
            var chat = listChats[index].copyWith(readStatus: 3);

            listChats
              ..removeAt(index)
              ..insert(index, chat);

            chatList = listChats;
            searchChatList = chatList;

            notifyListeners();
          }
        }

        break;
      case "onlineStatuses":
        var chats = event.data as List<dynamic> /*["chats"] as List<dynamic>*/;

        var listChats = List<InboxDetails>.from(searchChatList);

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
        searchChatList = chatList;

        notifyListeners();

        break;
      case "blockUnblock":
      case "closeConversation":
      case "openConversation":
      case "reactionMessage":
        getInboxDetails();
        break;
      case "archive_remove":
        getInboxDetails();
        break;
      case AppConstants.actionMessage:
      case AppConstants.refreshInboxChat:
        getInboxDetails();
        break;
      case "notificationCountUpdating":
        unReadNotificationCount();
        break;
    }
  }

  void blockUser({required String userId}) async {
    await processData((_chatRepository.getBlockUser()), showLoading: false,
        onSuccess: (value) {
      Navigator.pop(context);
    });
  }

  void blockUnBlockUser({required String userId, required int status}) async {
    await processData(
        (_chatRepository.blockUnBlockUser(userId: userId, status: status)),
        showLoading: false, onSuccess: (value) async {
      await database
          .updateBlockStatus({"receiverId": userId, "status": status});

      var listChats = List<InboxDetails>.from(chatList);
      var index =
          chatList.indexWhere((element) => element.receiverId == userId);

      if (index != -1) {
        var chat = chatList[index].copyWith(blockedByMe: status);

        listChats
          ..removeAt(index)
          ..insert(index, chat);

        chatList = listChats;

        notifyListeners();
      }

      Navigator.pop(context);
    });
  }

  void onSettingsTap() {}

  void openNewChat() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          navigateChatView();
        }
      } else {
        navigateChatView();
      }
    }
  }

  void navigateChatView() {
    Navigator.of(context)
        .pushNamed(NewChatView.routeName,
            arguments: LinkData(
                userId: pref.businessData?.id ?? "0",
                type: 3,
                isLoginUser: true))
        .then((value) {
      getInboxDetails();
    });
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

  void archiveEnable() {
    isArchiveEnable = true;
    notifyListeners();
  }

  void archiveSelection(
      {required int index, required InboxDetails inboxDetails}) {
    //Log.debug("INDEX :$index");
    chatList[index].isArchiveSelected = !chatList[index].isArchiveSelected;
    // Log.success(
    //   "chatList[index].isArchiveSelected :${chatList[index].isArchiveSelected}");
    if (chatList[index].isArchiveSelected) {
      selectedConversation.add(inboxDetails);
    } else if (!chatList[index].isArchiveSelected) {
      selectedConversation
          .removeWhere((element) => element.id == chatList[index].id);
    }
    notifyListeners();
  }

  Future<void> addArchiveChat() async {
    //  Log.success(selectedConversation);
    List<String> selectedIds =
        selectedConversation.map((e) => e.id ?? "").toList();
    database.addArchive(selectedIds).then((value) {
      selectedConversation.clear();
      getInboxDetails();
    });
    context.read<NotificationCountProvider>().refreshArchive();
    context.read<NotificationCountProvider>().refresh();
    notifyListeners();
  }

  navigateArchiveView() async {
    var result =
        await Navigator.pushNamed(context, ArchiveChatView.routeName) as bool?;
    if (result != null) {
      getInboxDetails();
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void onSearchMessages(String keyword) async {
    var inboxSearchLIst = await database.getInboxSearches(keyword);
    if (inboxSearchLIst is String) {
      print("Error: received a string instead of a list.");
    } else if (inboxSearchLIst is List) {
      List<InboxDetails> results = inboxSearchLIst.map((e) {
        if (e is Map<String, dynamic>) {
          return InboxDetails.fromJson(e as Map<String, dynamic>);
        } else if (e is InboxDetails) {
          return e;
        } else {
          throw Exception('Unexpected type in list');
        }
      }).toList();

      print("Found ${results.length} results");
    }

// Continue with the rest of your logic for handling search results
    List<InboxDetails> results = [];
    if (keyword.isEmpty) {
      results = List.from(chatList);
      getInboxDetails();
      notifyListeners();
    } else {
      results = List.from(inboxSearchLIst);
    }
    searchChatList = results;
    notifyListeners();
  }

  void searchEnable() {
    searchController.text = "";
    isSearchEnable = !isSearchEnable;
    notifyListeners();
  }

  Future<void> deleteConversation() async {
    //  Log.debug("SelectedConvLength: ${selectedConversation.length}");
    for (var element in selectedConversation) {
      if (element.type == ConvType.user.index + 1) {
        socket.emit('deleteConversation', {
          "userId": pref.userData?.id,
          "receiverIds": [element.user?.id ?? ''],
          "chatId": element.chatId,
          "isPersonalChat": true
        });
        database.deleteMessages(pref.userData!.id!, element.user?.id ?? "");
        await database.deleteConversation(element.chatId).then((value) {
          // Log.debug("DeletedUserConversation");
        });
      } else if (element.type == ConvType.business.index + 1) {
        socket.emit('deleteConversation', {
          "userId": pref.userData?.id,
          "receiverIds": [element.id],
          "chatId": element.chatId,
          "isPersonalChat": false
        });
        element.receiverId != null
            ? await database.deleteEmployeeBusinessMessages(element.chatId)
            : await database.deleteBusinessMessages(element.chatId);
        await database.deleteConversation(element.chatId).then((value) {
          // Log.debug("DeletedBusinessConversation");
        });
      } else if (element.type == ConvType.group.index + 1) {
        socket.emit('deleteConversation', {
          "userId": pref.userData?.id,
          "receiverIds": [element.groupData?.id],
          "chatId": element.chatId,
          "isPersonalChat": false
        });
        await database
            .deleteGroupMessages(element.groupData?.id ?? "")
            .then((value) {
          //  Log.debug("DeletedMessages");
        });
        await database.deleteConversation(element.chatId).then((value) {
          // Log.debug("DeletedGrpConversation");
        });
      }
      chatList.remove(element);
      // selectedConversation.clear();

      notifyListeners();
    }
    selectedConversation.clear();
    getInboxDetails();
  }

  void showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (ctx) => DeleteMessageConfirmationDialog(
        subtitle: S.of(context).areYouSureYouWantToDeleteTheChat,
        negativeButton: () {
          deleteConversation();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void checkBackUpAvailable() async {
    isBackUpAvailable = await Singletons.I.database
        .checkRestoreBackUp(Singletons.I.pref.userData?.id ?? "");
    notifyListeners();
  }

  commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  void chatBackUpRestore() async {
    bool dbFolder = await database.checkRestoreBackUp(pref.userData?.id ?? "");

    if (dbFolder) {
      String databasesPath = await database.chatBackUp();
      var dbPath = "$databasesPath/backup/beemz_${pref.userData?.id}.sqlite";
      if (dbPath.isNotEmpty && await File(dbPath).exists()) {
        File source = File("$databasesPath/app_database.sqlite");
        Uint8List bytes = await File(dbPath).readAsBytes();
        await source.writeAsBytes(bytes);

        getInboxDetails();
        notifyListeners();
        commonSnackBar(S.of(context).chatBackupRestoreSuccessfully);
      }
    } else {
      commonSnackBar(S.of(context).noBackupFound);
    }
  }

  void chatBackUp() async {
    if (chatList.isNotEmpty) {
      print(
          "Chat lsit function...................................................................");
      final dbFolder = await database.chatBackUp();

      File source1 = File('$dbFolder/app_database.sqlite');

      if (await source1.absolute.exists()) {
        String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";
        File fileNew = File(filePath);
        if (await fileNew.absolute.exists()) {
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        } else {
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        }

        if (Platform.isAndroid) {
          String androidBackupDirectory = '/storage/emulated/0/Download';
          // if(androidBackupDirectory.isNotEmpty){
          //   String filePath2 =
          //       "$androidBackupDirectory/Beemz/backup/beemz_${pref.userData?.id}.sqlite";
          //     File fileNew2 = File(filePath2);
          //   if (await fileNew2.absolute.exists()) {
          //     Uint8List bytes = await source1.readAsBytes();
          //     await fileNew2.writeAsBytes(bytes);
          //   } else {
          //     await fileNew2.create(recursive: true);
          //     Uint8List bytes = await source1.readAsBytes();
          //     await fileNew2.writeAsBytes(bytes);
          //   }
          // }
          if (androidBackupDirectory.isNotEmpty) {
            String filePath2 =
                "$androidBackupDirectory/Beemz/backup/beemz_${pref.userData?.id}.sqlite";
            File fileNew2 = File(filePath2);

            try {
              // Ensure the directory exists, if not create it
              await fileNew2.create(recursive: true);

              // Read the bytes from the source file
              Uint8List bytes = await source1.readAsBytes();

              // Write the bytes to the file, using FileMode.write to overwrite the file if it exists
              await fileNew2.writeAsBytes(bytes, mode: FileMode.write);

              print("File written successfully!");
            } catch (e) {
              // Handle any exceptions
              print("Error writing to file: $e");
              commonSnackBar(
                  'File exist!, Please delete the "Beemz" folder in your "Download" to back up latest chat data.');
            }
          }
        }

        commonSnackBar(
          S.current.chatBackupSuccessfully,
        );
      } else {
        commonSnackBar(S.current.somethingWentWrong);
      }
    } else {
      commonSnackBar(S.of(context).noChatForBackup);
    }
  }



// void chatBackUp() async {
//     if (chatList.isNotEmpty) {
//       print("Chat list function...");

//       // Get the database backup folder path
//       final dbFolder = await database.chatBackUp();
//       File source1 = File('$dbFolder/app_database.sqlite');

//       // Check if the source file exists
//       if (await source1.absolute.exists()) {
//         String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";
//         File fileNew = File(filePath);

//         // If the backup file exists, overwrite it, else create a new one
//         if (await fileNew.absolute.exists()) {
//           Uint8List bytes = await source1.readAsBytes();
//           await fileNew.writeAsBytes(bytes);
//         } else {
//           await fileNew.create(recursive: true);
//           Uint8List bytes = await source1.readAsBytes();
//           await fileNew.writeAsBytes(bytes);
//         }

//         // Handle Android-specific backup to external storage
//         if (Platform.isAndroid) {
//           String androidBackupDirectory = '/storage/emulated/0/Download';
//           if (androidBackupDirectory.isNotEmpty) {
//             String filePath2 =
//                 "$androidBackupDirectory/Beemz/backup/beemz_${pref.userData?.id}.sqlite";
//             File fileNew2 = File(filePath2);

//             try {
//               // Ensure the directory exists, if not create it
//               await fileNew2.create(recursive: true);

//               // Read the bytes from the source file
//               Uint8List bytes = await source1.readAsBytes();

//               // Write the bytes to the file, overwriting if it exists
//               await fileNew2.writeAsBytes(bytes, mode: FileMode.write);

//               print("File written successfully to Android backup location!");
//             } catch (e) {
//               // Handle any exceptions
//               print("Error writing to file: $e");
//               commonSnackBar(
//                   'File exists! Please delete the "Beemz" folder in your "Download" to back up latest chat data.');
//             }
//           }
//         }

//         // Handle iOS-specific backup to Documents directory
//         if (Platform.isIOS) {
//           // Get the application's documents directory path
//           final directory = await getApplicationDocumentsDirectory();
//           String iosBackupDirectory = '${directory.path}/backup';

//           // Ensure the directory exists
//           final backupDirectory = Directory(iosBackupDirectory);
//           if (!await backupDirectory.exists()) {
//             await backupDirectory.create(recursive: true);
//           }

//           String filePath2 =
//               "$iosBackupDirectory/beemz_${pref.userData?.id}.sqlite";
//           File fileNew2 = File(filePath2);

//           try {
//             // Read the bytes from the source file
//             Uint8List bytes = await source1.readAsBytes();

//             // Write the bytes to the file, overwriting if it exists
//             await fileNew2.writeAsBytes(bytes, mode: FileMode.write);

//             print("File written successfully to iOS backup location!");
//           } catch (e) {
//             // Handle any exceptions
//             print("Error writing to file: $e");
//             commonSnackBar(
//                 'Failed to write backup file. Please try again later.');
//           }
//         }

//         // Notify the user that the backup was successful
//         commonSnackBar(S.current.chatBackupSuccessfully);
//       } else {
//         commonSnackBar(S.current.somethingWentWrong);
//       }
//     } else {
//       commonSnackBar(S.of(context).noChatForBackup);
//     }
//   }

//* chat backup import helpers
  Future<bool> chatBackUpImportHelper(File source1) async {
    debugPrint(
        '========>>>>>BACKUP ::: ${path.basename(source1.path)} === beemz_${pref.userData?.id}.sqlite');
    if (path.basename(source1.path) == "beemz_${pref.userData?.id}.sqlite") {
      final dbFolder = await database.chatBackUp();

      if (await source1.absolute.exists()) {
        String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";
        File fileNew = File(filePath);
        if (await fileNew.absolute.exists()) {
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        } else {
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        }
        return true;
      } else {
        commonSnackBar(S.current.somethingWentWrong);
        return false;
      }
    } else {
      commonSnackBar('Backup data is mismatch with current user!');
      return false;
    }
  }

  /*void chatBackUp() async {
    if (chatList.isNotEmpty) {
      final dbFolder = await database.chatBackUp();

      File source1 = File('$dbFolder/app_database.sqlite');

      if (await source1.absolute.exists()) {
        String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";

        File fileNew = File(filePath);
        if (await fileNew.absolute.exists()) {
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        } else {
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                S.current.chatBackupSuccessfully,
                textAlign: TextAlign.center,
              )),
        );
      } else {
        source1.create(recursive: true);
        String filePath = "$dbFolder/backup/beemz_${pref.userData?.id}.sqlite";

        File fileNew = File(filePath);
        if (await fileNew.absolute.exists()) {
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        } else {
          await fileNew.create(recursive: true);
          Uint8List bytes = await source1.readAsBytes();
          await fileNew.writeAsBytes(bytes);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                S.current.chatBackupSuccessfully,
                textAlign: TextAlign.center,
              )),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(S.of(context).noChatForBackup)));
    }
  }*/

  void updateDeleteMessage({
    required Message message,
  }) {
    // Log.debug("DeleteMessageJsonFromUpdate: ${message.toJson()}");
    var messageIndex = chatList.indexWhere((element) {
      //Log.debug("GetMessageId: ${element.mId}");
      return element.mId == message.id;
    });
    if (messageIndex != -1) {
      chatList[messageIndex] = chatList[messageIndex]
          .copyWith(deletedStatus: DeleteStatus.deleteForEveryOne.index);
      database.updateMessage(message);
      notifyListeners();
    }
  }

  InboxDetails getChatData(InboxDetails listChat, Message message) {
    print("${message} get Chat Data-------------------");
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

  bool isMyGrp(int index) {
    var inboxDetail = searchChatList[index];
    return ((inboxDetail.admins
                    ?.where((element) => element.id == pref.userData?.id)
                    .toList() ??
                [])
            .isNotEmpty) ||
        ((inboxDetail.members
                    ?.where((element) => element.id == pref.userData?.id)
                    .toList() ??
                [])
            .isNotEmpty);
  }

  submitLocation() async {
    if (pref.lastLocationTime.isNotEmpty) {
      _timer ??=
          Timer.periodic(const Duration(minutes: 15), (Timer timer) async {
        checkLocationDifference();
      });
    } else {
      // Log.debug("LocationIntervalCalledFromChatElse");
      var isPermissionGranted =
          await PermissionHelper.location(context).checkPermissionGranted();
      if (isPermissionGranted) {
        Position position = await Geolocator.getCurrentPosition();
        longitude = position.longitude;
        latitude = position.latitude;
        // Log.debug("LocationIntervalCalledFromChatElse123456");
        locationInterval();
      }
    }
  }

  Future<void> checkLocationDifference() async {
    DateTime currentTime = DateTime.now();
    var lastLocalTime = pref.lastLocationTime.toDateTime();
    final difference = currentTime.difference(lastLocalTime ?? currentTime);
    // Log.debug("DifferenceTimeFromInbox: $difference");
    //Log.debug("DifferenceTimeFromInbox: ${DateTime.now()}");
    if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        pref.isForeground &&
        pref.isLogin /*&& !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
      var isPermissionGranted =
          await PermissionHelper.location(context).checkPermissionGranted();
      if (isPermissionGranted) {
        Position position = await Geolocator.getCurrentPosition();
        longitude = position.longitude;
        latitude = position.latitude;
        saveGeoTag();
        if (difference.inMinutes >= 30) {
          setCurrentTime();
          // foreground checking and sending location to server
          //  Log.debug("CalledLocationIntervalAPIFromLocalTimer");
          locationInterval(latitude: latitude, longitude: longitude);
        }
      }
    }
  }

  void setCurrentTime() {
    pref.lastLocationTime = DateTime.now().toString();
  }

  void locationInterval({double? latitude, double? longitude}) {
    if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        ((latitude ?? this.latitude) != 0 &&
            (longitude ?? this.longitude) != 0) /*&& Platform.isIOS*/) {
      var locationInterval = LocationIntervalRequest(
          location: LocationInterval(
              latitude: latitude ?? this.latitude,
              longitude: longitude ?? this.longitude),
          address: pref.geoTag?.name);
      processData(
        _authRepository.locationInterval(locationInterval),
        showLoading: false,
        showErrorMsg: false,
        onSuccess: (data) async {
          setCurrentTime();
          // submitLocation();
        },
      );
    }
  }

  Future<void> saveGeoTag() async {
    // Log.debug("GetFetchLatitude: $latitude, Longitude: $longitude");
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latitude, longitude);
    if (!placemarks.isEmptyOrNull) {
      if (!(pref.userData?.permissions?.location.notShared ??
          false) /*&& !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
        pref.geoTag = GeoTag(
            location: LocationData(
              type: "Point",
              coordinates: [longitude, latitude],
            ),
            name:
                "${placemarks.first.locality}, ${placemarks.first.administrativeArea}, ${placemarks.first.isoCountryCode}");
      } else {
        pref.removeGeoTag = true;
      }
    }
  }

  void myContacts() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context).pushNamed(MyContactView.routeName);
    }
  }

  void trackTraceView() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context).pushNamed(TrackHistoryView.routeName,
          arguments: TrackArgument(type: 'track-history'));
    }
  }

  Future<void> onTapNotification() async {
    var result = await Navigator.of(context)
            .pushNamed(NotificationView.routeName, arguments: notificationCount)
        as String?;
    if (result!.contains("other")) {
      //Log.debug("result onTapNotification :$result");
      var count = result.replaceAll("other", "");
      //  Log.debug("result onTapNotification :$count");
      notificationCount = count.toInt();
      notifyListeners();
    } else if (result.contains("all")) {
      notificationCount = 0;
      notifyListeners();
    }
  }

  unReadNotificationCount() {
    Map<String, dynamic> map = {'isRead': false};
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      //   Log.debug("GetNotificationListData: ${response.toJson()}");
      var unReadCount = getUnReadNotificationCount(notificationList: response);
      //  Log.debug("GetUnreadCount: $unReadCount");
      print(
          "${unReadCount}-------------------------------------------------GetUnreadCountGetUnreadCountGetUnreadCountGetUnreadCountGetUnreadCountGetUnreadCountGetUnreadCount");
      notificationCount = unReadCount;
      // notificationCount = response.count ?? 0;
      notifyListeners();
    }, showLoading: false);
  }

  String setNotificationCount(int count) {
    if (count > 99) {
      return "99+";
    } else {
      return count.toString().padLeft(2, '0');
    }
  }

  void openProfile() {
    if (isFromMenu) {
      Navigator.of(context).pop();
      return;
    }
    Navigator.of(context).pushNamed(ProfileView.routeName);
  }

  getLastMessage(InboxDetails inboxDetail) {
    if (inboxDetail.msgType == MessageType.image.index + 1) {
      return S.current.image;
    } else if (inboxDetail.msgType == MessageType.audio.index + 1) {
      return S.current.audio;
    } else if (inboxDetail.msgType == MessageType.video.index + 1) {
      return S.current.video;
    } else if (inboxDetail.msgType == MessageType.document.index + 1) {
      return S.current.document;
    } else if (inboxDetail.msgType == MessageType.location.index + 1) {
      return S.current.location;
    } else if (inboxDetail.msgType == MessageType.contact.index + 1) {
      return S.current.contact;
    } else if (inboxDetail.msgType == MessageType.voice.index + 1) {
      return S.current.voiceNote;
    } else {
      print(
          "${inboxDetail.message} get Last Message------------------------------------");
      if (inboxDetail.msgType == MessageType.text.index + 1 &&
          inboxDetail.convType == ConvType.group.index + 1) {
        print(
            "${inboxDetail.msgType}  In If------------------------------------");
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(
                jsonDecode(inboxDetail.message ?? ""));
        return groupTextMessageData.message;
      } else {
        print(
            "${inboxDetail.message}  In else------------------------------------");
        return inboxDetail.message;
      }
    }
  }
  
  void getMessageUnread() {
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
    print("Hiiiiiiiiiii");
    getInboxDetails();
    //* chat sync listern to refresh the chat data
    context.read<AppProvider>().isChatSyncing.addListener(progressListener);
    // getInboxMessages();
    checkBackUpAvailable();
    submitLocation();
    unReadNotificationCount();
  }
}
