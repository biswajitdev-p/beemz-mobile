part of 'group_chat_details_view.dart';

class GroupChatDetailsProvider extends BaseProvider {
  GroupMember groupMember = GroupMember();

  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  Members member = Members();
  int index = 0;
  InboxDetails inboxDetails;
  List<AdminList> adminList = [];
  String? adminId;
  String? memberId;

  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  List<LinkedListResponse> linkedListData = [];

  GroupChatDetailsProvider(super.context, this.inboxDetails);

  void getGroupMember([isLoad]) async {
    if (!inboxDetails.isDeletedGroup) {
      await processData<GroupMember>(
          _chatRepository.getGroup(id: inboxDetails.groupId),
          showLoading: isLoad, onSuccess: (data) {
        groupMember = data;
        // Log.debug("GetGroupMember: ${groupMember.isEvent}");
        for (var element in groupMember.admins!) {
          if (Singletons.I.pref.userData!.id == element.userId) {
            adminId = element.userId;
          }
        }
        for (var elements in groupMember.members!) {
          if (Singletons.I.pref.userData!.id == elements.userId) {
            memberId = elements.userId;
          }
        }
        // Log.debug("Login Id ::- ${Singletons.I.pref.userData!.id} and Admin ID ::- $adminId");
        // Log.debug("Login Id ::- ${Singletons.I.pref.userData!.id} and Member ID ::- $memberId");
        notifyListeners();
      });
    } else {
      groupMember.isEvent = true;
      notifyListeners();
    }
  }

  getLinkedUser() {
    var id =
        "/${pref.businessData?.id ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        // linkedListData = List<LinkedListResponse>.from(data);
        linkedListData = List<LinkedListResponse>.from(data
            .where((element) =>
                element.friendStatus != 1 && element.friendStatus != 2)
            .toList());
        notifyListeners();
      },
    );
  }

  openLink(LinkableElement link) async {
    if (await url_launch.canLaunchUrl(Uri.parse(link.url))) {
      url_launch.launchUrl(Uri.parse(link.url));
    } else {
      throw 'Could not launch $link';
    }
  }

  onTapRemoveMember(String? id, String? name) async {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).removeMember,
        subTitle: "are you sure you want to remove $name?",
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).yes,
            onPressed: () async {
              await processData(
                  _chatRepository.removeGroupMember(
                      groupId: inboxDetails.groupId ?? "",
                      userId: id ?? ""), onSuccess: (data) {
                getGroupMember(false);
                Navigator.pop(context);
                notifyListeners();
              });
            }),
      ),
    );
  }

  onTapRemoveAdmin(String? id, String? name) async {
    if ((groupMember.admins ?? [])
        .where((element) => element.userId == pref.userData?.id)
        .toList()
        .isNotEmpty) {
      showDialog(
        context: context,
        builder: (ctx) => AppDialog(
          title: S.of(context).confirmation,
          subTitle: "are you sure you want to remove $name from admin?",
          positiveButton: AppDialogButton(
              label: S.of(context).btnCancel,
              onPressed: () {
                Navigator.pop(context);
                notifyListeners();
              }),
          negativeButton: AppDialogButton(
              label: S.of(context).yes,
              onPressed: () async {
                await processData(
                    _chatRepository.removeAdmin(
                        groupId: inboxDetails.groupId ?? "", userId: id ?? ""),
                    showLoading: true, onSuccess: (data) {
                  getGroupMember(false);
                  Navigator.pop(context);
                  notifyListeners();
                });
              }),
        ),
      );
    }
  }

  onTapMakeAdmin(String? id, String? name) async {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).confirmation,
        subTitle: "are you sure you want to make $name an admin?",
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).yes,
            onPressed: () async {
              await processData(
                  _chatRepository.makeAdmin(
                      groupId: inboxDetails.groupId ?? "", userId: id ?? ""),
                  showLoading: true, onSuccess: (data) {
                getGroupMember(false);
                Navigator.pop(context);
                notifyListeners();
              });
            }),
      ),
    );
  }

  onTapAddMember(String? id) async {
    await processData(
        _chatRepository.addGroupMember(
            groupId: inboxDetails.groupId ?? "",
            userId: id ?? ""), onSuccess: (data) {
      getGroupMember(true);
      Navigator.pop(context);
      notifyListeners();
    });
  }

  openAddNewMember() async {
    var result = await showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) => Container(
        padding: MediaQuery.of(context).viewInsets,
        height: context.width * 1.5,
        child: AddGroupMember.builder(
            context, inboxDetails.groupId, getGroupMemberList()),
      ),
    );

    if (result != null) {
      getGroupMember(true);
    }
    notifyListeners();
  }

  void addMember(String? index, String? id) async {
    Log.error("Id Are :- $index");
    await processData(
        _chatRepository.addGroupMember(groupId: index ?? "", userId: id ?? ""),
        onSuccess: (data) {
      Navigator.pop(context, "success");
    });
  }

  Future<void> confirmExitDeleteGroup({bool isFromDeleteGroup = false}) async {
    if (isFromDeleteGroup) {
      await processData<dynamic>(
          _chatRepository.deleteGroup(id: inboxDetails.groupId ?? ""),
          onSuccess: (data) async {
        exitDeleteGroup(isFromDeleteGroup);
      });
    } else {
      await processData<dynamic>(
          _chatRepository.exitGroup(id: inboxDetails.groupId ?? ""),
          onSuccess: (data) async {
        exitDeleteGroup(isFromDeleteGroup);
      });
    }
  }

  exitDeleteGroup(bool isFromDeleteGroup) async {
    if (isFromDeleteGroup) {
      print("i am in group chat delete function");
      print("${inboxDetails.chatId},i am in group chat delete function");
      await database.deleteConversation(inboxDetails.chatId);
      Navigator.of(context).popUntil(ModalRoute.withName(MainView.routeName));
    } else {
      List<ChatUser>? membersList =
          List<ChatUser>.from(inboxDetails.members ?? []);
      membersList.removeWhere((element) => element.id == pref.userData?.id);

      var conversationData = await database
          .getGroupConversation(pref.userData?.id, inboxDetails.groupId)
          .getSingleOrNull();
      conversationData = conversationData?.copyWith(
          members: dr.Value(membersList), active: const dr.Value(false));

      final uniqueId = const Uuid().v4();
      var message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: jsonEncode(
          AddRemoveMemberData(
            actionUserId: pref.userData?.id ?? "",
            actionUserDetail: pref.userData?.userName ?? "",
            affectedUserId: "",
            affectedUserDetail: "",
            type: GroupAction.exitFromGroup.value,
          ),
        ),
        msgType: MessageType.groupAction.index + 1,
        groupId: inboxDetails.groupId,
        convType: ConvType.group.index + 1,
        chatId: inboxDetails.chatId,
        readStatus: 1,
        deletedStatus: 0,
        senderId: pref.userData?.id,
        geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false)
            ? null
            : pref.geoTag,
        receiverId: inboxDetails.groupId,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic,
        readDetails: generateEmptyDetails(),
        deliveryDetails: generateEmptyDetails(),
      );

      await database.insertMessage(message);

      if (conversationData != null) {
        await database.insertConversation(conversationData).then((value) {
          Navigator.of(context).pop(message);
        });
      }
    }
  }

  generateEmptyDetails() {
    Map<String, dynamic> readDetails = <String, dynamic>{};

    List<ChatUser> list = [...?inboxDetails.members, ...?inboxDetails.admins];

    for (var e in list) {
      if (e.id != pref.userData!.id!) {
        readDetails[e.id] = null;
      }
    }

    return readDetails;
  }

  void onTapExitUser() {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).confirmation,
        subTitle: S.of(context).areYouSureWantToExitGroup,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
          label: S.of(context).yes,
          onPressed: () async {
            confirmExitDeleteGroup();
            Navigator.of(context).pop(true);
            notifyListeners();
          },
        ),
      ),
    );
  }

  void onTapDeleteGroup() {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).confirmation,
        subTitle:
            "are you sure you want to delete group. once you will delete group, group will close for all member.",
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
          label: S.of(context).yes,
          onPressed: () async {
            confirmExitDeleteGroup(isFromDeleteGroup: true);
            Navigator.of(context).pop(true);
            notifyListeners();
          },
        ),
      ),
    );
  }

  Future<void> onTapGroupEdit(int value) async {
    //   Log.success("Argument are ::- ${inboxDetails.groupData?.geoTag?.address}");
    await Navigator.of(context).pushNamed(
      GroupDetailsView.routeName,
      arguments: GroupArgument(
        name: Groups.Update.name,
        inboxDetails: inboxDetails,
      ),
    );

    inboxDetails = await database.getGroupInboxData(
            pref.userData!.id!, inboxDetails.groupId) ??
        inboxDetails;
    notifyListeners();
  }

  void openLocationView() {
    var details = inboxDetails;
    if (groupMember.isEvent) {
      getEventDetails();
    } else {
      Navigator.of(context).pushNamed(MyLocationMapView.routeName,
          arguments: LocationMapArgument(
              myData: [],
              type: 'fromChat',
              name: details.groupData?.name,
              userImage: details.groupData?.image ?? "",
              userId: details.groupId,
              geoTag: details.groupData?.geoTag));
    }
  }

  void getEventDetails() async {
    await processData<EventModel>(
        _eventListRepository.eventDetails(id: inboxDetails.groupId),
        onSuccess: (data) {
      // Log.debug("EventDetailsData: ${data.toJson()}");
      var event = data;
      MyActivity myActivity = MyActivity(
        id: event.eId,
        formattedDate:
            (DateTime.parse(event.startDateTime)).toLocalString("dd/MM/yyyy"),
        formattedTime:
            (DateTime.parse(event.startDateTime)).toLocalString("hh:mm a"),
        locations: ActivityLocation(
          type: "",
          address: event.addresses.first.physicalAddress,
          location: Location(
            coordinates: [
              event.addresses.first.location?.coordinates.first ?? 0,
              event.addresses.first.location?.coordinates.last ?? 0,
            ],
          ),
        ),
      );

      // Log.debug("GetPostLocation: ${myActivity.locations?.toJson()}");

      Navigator.of(context).pushNamed(
        MyLocationMapView.routeName,
        arguments: LocationMapArgument(
          myData: [myActivity],
          type: 'fromEvent',
          name: event.title,
          event: event,
          userImage: "",
          userId: event.eId,
        ),
      );
    });
  }

  List<Members> getGroupMemberList() {
    return List<Members>.from(groupMember.admins ?? [])
      ..addAll((groupMember.members ?? []));
  }
}

class AdminList {
  final String id;

  AdminList({required this.id});
}
