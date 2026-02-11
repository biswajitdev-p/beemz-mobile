part of 'new_chat_view.dart';

class NewChatProvider extends BaseProvider {
  late TabController tabController;

  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];

  List<FollowData> followerListData = [];
  List<FollowData> followerListSearchData = [];

  TextEditingController searchController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  Country country =
      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

  ///Phone Contacts
  TextEditingController phoneContactSearchController = TextEditingController();
  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];

  NewChatProvider(super.context) {
    getLinkedUser();
    getFollowers();
  }

  void onNext(BuildContext context) {
    Navigator.of(context).pushNamed(SelectMembersView.routeName);
  }

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 3, vsync: vsync);
    tabController.addListener(() {
      searchController.text = "";
      if (tabController.index == 0) {
        searchUser("");
      } else if (tabController.index == 1) {
        searchFollowerUser('');
      }
    });
  }

  void searchUser(String value) {
    if (tabController.index.round() == 0) {
      if (value.isNullOrEmpty) {
        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
      } else {
        linkedListSearchData.clear();
        var list = linkedListData
            .where((e) =>
                (e.name ?? "").toLowerCase().contains(value.toLowerCase()) ||
                (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
            .toList();
        linkedListSearchData = list;
      }
    }

    notifyListeners();
  }

  void searchFollowerUser(String value) {
    if (tabController.index.round() == 1) {
      if (value.isNullOrEmpty) {
        followerListSearchData = List<FollowData>.from(followerListData);
      } else {
        followerListSearchData.clear();
        var list = followerListData
            .where((e) =>
                (e.fullName ?? "")
                    .toLowerCase()
                    .contains(value.toLowerCase()) ||
                (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
            .toList();
        followerListSearchData = list;
      }
    }

    notifyListeners();
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  getLinkedUser() {
    // var id = "/${pref.businessData?.id ?? "0"}/${AppConstants.myLinkedListType}";
    var id =
        "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        // linkedListData = List<LinkedListResponse>.from(data);

        linkedListData = List<LinkedListResponse>.from(data
            .where((element) =>
                element.friendStatus != 1 &&
                element.friendStatus != 2 &&
                (element.businessName ?? "").isEmpty)
            .toList());
        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);

        getContacts();
        notifyListeners();
        getContacts();
      },
    );
  }

  void getFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getFollowersList(userId: pref.userData!.id!),
      onSuccess: (data) {
        followerListData = List<FollowData>.from(data);
        followerListSearchData = List<FollowData>.from(followerListData);
        notifyListeners();
      },
    );
  }

  Future<void> onTapOpenChat(String id) async {
   // Log.success("Chat Id ::- $id");

    var hasConversation = await database
        .getConversation(pref.userData?.id, id, 1)
        .getSingleOrNull();

    if (hasConversation == null) {
      socket.emitWithAck("createConversation",
          data: {"to": id, "from": pref.userData?.id, "type": 1},
          handler: (data) async {
      //  print("MainProvider.createConversation: $data");
        data["user"] = ChatUser.fromJson(data["user"]);

        if (data["createdDate"] == 0) {
          data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (data["updatedDate"] == 0) {
          data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        data["employee"] = null;
        data["admins"] = null;
        data["members"] = null;

        Conversation conversation = Conversation.fromJson(data);
        await database.insertConversation(conversation);
        socket.join([conversation.receiverId ?? ""]);

        var inbox = await database.getInboxData(pref.userData!.id!, id);

        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getInboxData(pref.userData!.id!, id);

      Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
    }
  }

  ///Phone contacts start

  Future getContacts() async {
    if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty &&
        (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
        apiContactList: pref.phoneContactData?.apiContactList ?? [],
        phoneContactList: pref.phoneContactData?.phoneContactList
                .distinctBy((u) => u.mobile)
                .toList() ??
            [],
        emailList: pref.phoneContactData?.emailList
                .distinctBy((u) => u.email)
                .toList() ??
            [],
        duplicateContactList: getDuplicateContactList(
            pref.phoneContactData?.phoneContactList ?? []),
        duplicateEmailList:
            getDuplicateEmailList(pref.phoneContactData?.emailList ?? []),
      );
    } else {
      getContactAndCallApi();
    }
  }

  void getContactAndCallApi() async {
    //Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];
    var checkPermission =
        await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      var contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: true, withThumbnail: true);

      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
        String? email;
        if (element.emails.isNotEmpty) {
          //Log.debug("GetEmail: ${element.emails.first.address}");
          email = element.emails.first.address;
          // , email: (email ?? "").isEmpty ? null : email)
          if (!(email.isNullOrEmpty)) {
            emailList.add(PostContact(
                name: element.displayName.isNullOrEmpty
                    ? email
                    : element.displayName,
                email: (email ?? "").isEmpty ? null : email));
          }
        }

        if (element.phones.isNotEmpty) {
          if (element.phones.first.number.isNotEmpty) {
            var number = element.phones.first.number;
            //Log.debug("CheckNumberInIos: ${element.displayName} $number");

            number = number.replaceAll(RegExp('[^0-9+]'), '');
            number = checkMobileNumber(number);

            //Log.debug("CheckNumberInIos: $number");

            if (!number.startsWith("+")) {
              number = "${details.dialCode ?? "+27"}$number";
            }

            //Log.debug("CheckNumberInIos: $number");

            // contactList.add(PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName, email: (email ?? "").isEmpty ? null : email));
            contactList.add(PostContact(
                mobile: number.replaceAll(" ", ""),
                name: element.displayName.isNullOrEmpty
                    ? number.replaceAll(" ", "")
                    : element.displayName));
          }
        }
      }
      //Log.debug("EmailListLength: ${emailList.length}");
      //Log.debug("ContactListLength: ${contactList.length}");
      callSyncContactAPI(
          contactList: contactList, emailList: emailList, showLoading: false);
      notifyListeners();
    }
  }

  void callSyncContactAPI(
      {required List<PostContact> contactList,
      required List<PostContact> emailList,
      bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(
        _linkListRepository.syncContacts(
          contactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
        ),
        showLoading: showLoading, onSuccess: (data) {
      // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
      pref.phoneContactData = PhoneContactData(
          apiContactList: data,
          phoneContactList: contactList,
          emailList: emailList);
      successSyncContact(
        apiContactList: data.distinctBy((u) => u.userId).toList(),
        phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
        emailList: emailList.distinctBy((u) => u.email).toList(),
        duplicateContactList:
            getDuplicateContactList(List<PostContact>.from(contactList)),
        duplicateEmailList:
            getDuplicateEmailList(List<PostContact>.from(emailList)),
      );
    }, onFailure: (message) {
      notifyListeners();
    });
  }

  List<PostContact> getDuplicateContactList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    //Log.debug("DuplicateListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.mobile).toList().forEach((element) {
      duplicateList.remove(element);
    });

    //Log.debug("DuplicateListLength: ${duplicateList.length}");
    return duplicateList;
  }

  List<PostContact> getDuplicateEmailList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    //Log.debug("DuplicateEmailListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.email).toList().forEach((element) {
      duplicateList.remove(element);
    });

    //Log.debug("DuplicateEmailListLength: ${duplicateList.length}");
    return duplicateList;
  }

  void successSyncContact({
    required List<SyncContactDataResponse> apiContactList,
    required List<PostContact> phoneContactList,
    required List<PostContact> emailList,
    required List<PostContact> duplicateContactList,
    required List<PostContact> duplicateEmailList,
  }) {
    beemzUserList.clear();

    //Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList
          .where((apiElement) => apiElement.mobile == element.mobile)
          .toList();
      if (apiList.isEmpty) {
        beemzUserList.add(SyncContactDataResponse(
            mobile: element.mobile ?? "",
            name: element.name ?? "",
            isInviteUser: true));
      } else {
        beemzUserList.add(apiList.first);
      }
    }

    for (var element in emailList) {
      var apiList = apiContactList
          .where((apiElement) => (apiElement.email == element.email))
          .toList();
      if (apiList.isEmpty) {
        var inviteIndex = beemzUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(SyncContactDataResponse(
              mobile: element.mobile ?? "",
              name: element.name ?? "",
              email: element.email ?? "",
              isInviteUser: true));
        }
      } else {
        var inviteIndex = beemzUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(apiList.first);
        }
      }
    }

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();

    for (var beemzUserElement in beemzUserList) {
      for (var trackHistoryElement in linkedListSearchData) {
        //Log.debug(
        // "LinkedUserId: ${trackHistoryElement.id}, LinkUserName: ${trackHistoryElement.name}, BeemzUserID: ${beemzUserElement.userId}, BeemzUserName: ${beemzUserElement.name}");
        if (beemzUserElement.userId == trackHistoryElement.id) {
          //Log.debug("MatchedUserStatus: ${trackHistoryElement.friendStatus},${trackHistoryElement.name}");
          beemzUserElement.friendStatus = trackHistoryElement.friendStatus ?? 0;
          beemzUserElement.requestId = trackHistoryElement.requestId;
        }
      }
    }

    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateContactList.isNotEmpty) {
      for (var duplicateElement in duplicateContactList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.mobile == beemzUserElement.mobile &&
              duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: beemzUserElement.email,
              isProfileComplete: beemzUserElement.isProfileComplete,
              permissions: beemzUserElement.permissions,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }

    if (duplicateEmailList.isNotEmpty) {
      for (var duplicateElement in duplicateEmailList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.email == beemzUserElement.email &&
              duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: beemzUserElement.mobile ?? "",
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: duplicateElement.email ?? "",
              isProfileComplete: beemzUserElement.isProfileComplete,
              permissions: beemzUserElement.permissions,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)
      ..addAll(newBeemzUserList);

    beemzUserList
        .removeWhere((element) => element.mobile == pref.userData?.mobile);

    //Log.debug("BeemzUserList : ${beemzUserList.length}");

    beemzUserList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    notifyListeners();
  }

  void searchPhoneContact(String value) {
    if (value.isNullOrEmpty) {
      beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    } else {
      beemzSearchList.clear();
      var list = beemzUserList
          .where((e) =>
              e.name.toLowerCase().contains(value.toLowerCase()) ||
              e.mobile.contains(value) ||
              e.email.contains(value))
          .toList();
      beemzSearchList = list;
    }
    notifyListeners();
  }

  Future<void> addContact() async {
    var permission = await PermissionHelper.contact(context).checkPermission();
    if (permission) {
      if (formKey.currentState!.validate()) {
        var name = nameController.text;
        var mobileNumber = "";
        if (mobileController.text.trim().isNotEmpty) {
          mobileNumber =
              "+${country.phoneCode}${checkMobileNumber(mobileController.text)}";
        }
        await FlutterContacts.insertContact(
          Contact(
            displayName: name,
            name: Name(first: name),
            emails: [
              Email(contactEmailController.text.trim().toString()),
            ],
            phones: [
              Phone(
                mobileNumber,
              ),
            ],
          ),
        ).then((value) {
          // //Log.debug("CheckAddedContact: ${value.toJson()}");
          getContactAndCallApi();
          notifyListeners();
        });
      }
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  ///Phone contacts end
}

class ChatModel {
  String? profileImage;
  String userName;
  String subtitle;
  String time;
  bool isActive;

  ChatModel({
    this.profileImage,
    required this.userName,
    required this.subtitle,
    required this.time,
    this.isActive = false,
  });
}
