part of 'select_members_view.dart';

class SelectMembersProvider extends BaseProvider {
  SelectMembersProvider(BuildContext context) : super(context) {
    getLinkedUser();
    getFollowersContact();
    getContacts();
  }

  late TabController tabController;

  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> searchLinkedListData = [];

  List<FollowData> followerListData = [];
  List<FollowData> followerListSearchData = [];

  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchUserList = [];

  List<String> selectedMemberList = [];
  TextEditingController searchController = TextEditingController();
  List<LinkedListResponse> membersList = [];
  List<FollowData> membersFollowerList = [];
  List<SyncContactDataResponse> membersBeemzUserList = [];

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

  getLinkedUser() {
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
        searchLinkedListData = List<LinkedListResponse>.from(linkedListData);
        notifyListeners();
      },
    );
  }

  void getFollowersContact() {
    processData<List<FollowData>>(
      _socialsRepository.getFollowersList(userId: pref.userData!.id!),
      onSuccess: (data) {
        followerListData = List<FollowData>.from(data);
        followerListSearchData = List<FollowData>.from(followerListData);
        notifyListeners();
      },
    );
  }

  void addList(LinkedListResponse linkedListResponse, int index) {
    //Log.debug("addList ::${jsonEncode(linkedListResponse)}");
    membersList.add(linkedListResponse);
    selectedMemberList.add(linkedListResponse.id);
   // Log.error("List Are ::- ${membersList.length}");

    var linkIndex = linkedListData
        .indexWhere((element) => element.id == linkedListResponse.id);
    if (linkIndex != -1) {
      linkedListData.removeAt(linkIndex);
    }

    var linkSearchIndex = searchLinkedListData
        .indexWhere((element) => element.id == linkedListResponse.id);
    if (linkSearchIndex != -1) {
      searchLinkedListData.removeAt(linkSearchIndex);
    }
    notifyListeners();
  }

  void addFollowerList(FollowData followedListData, int index) {
    //Log.debug("followedListData ::${jsonEncode(followedListData)}");

    membersFollowerList.add(followedListData);
    selectedMemberList.add(followedListData.fromUser!);
   // Log.error("List Are ::- ${membersList.length}");

    var followIndex = followerListData
        .indexWhere((element) => element.fromUser == followedListData.fromUser);
    if (followIndex != -1) {
      followerListData.removeAt(followIndex);
    }

    var followSearchIndex = followerListSearchData
        .indexWhere((element) => element.fromUser == followedListData.fromUser);
    if (followSearchIndex != -1) {
      followerListSearchData.removeAt(followSearchIndex);
    }

    notifyListeners();
  }

  void addBeemzContact(SyncContactDataResponse beemzContactData, int index) {
    membersBeemzUserList.add(beemzContactData);
    selectedMemberList.add(beemzContactData.userId ?? "");
   // Log.error("List Are ::- ${membersList.length}");

    var beemzIndex = beemzUserList
        .indexWhere((element) => element.userId == beemzContactData.userId);
    if (beemzIndex != -1) {
      beemzUserList.removeAt(beemzIndex);
    }

    var beemzSearchIndex = beemzSearchUserList
        .indexWhere((element) => element.userId == beemzContactData.userId);
    if (beemzSearchIndex != -1) {
      beemzSearchUserList.removeAt(beemzSearchIndex);
    }
    notifyListeners();
  }

  void removeFollowerMembers(int index, FollowData followData) {
    membersFollowerList.removeAt(index);
    selectedMemberList.removeAt(index);
    followerListData.add(followData);
    followerListSearchData.add(followData);
    notifyListeners();
  }

  void removeBeemzContactMembers(
      int index, SyncContactDataResponse followData) {
    membersBeemzUserList.removeAt(index);
    selectedMemberList.removeAt(index);
    beemzUserList.add(followData);
    beemzSearchUserList.add(followData);
    notifyListeners();
  }

  void removeLinkMembers(int index, LinkedListResponse linkedListResponse) {
    membersList.removeAt(index);
    selectedMemberList.removeAt(index);
    linkedListData.add(linkedListResponse);
    searchLinkedListData.add(linkedListResponse);
    notifyListeners();
  }

  void searchUser(String value) {
    if (value.isEmpty) {
      searchLinkedListData = List<LinkedListResponse>.from(linkedListData);
    } else {
      searchLinkedListData.clear();
      var list = linkedListData
          .where((element) =>
              (element.userName ?? "")
                  .toLowerCase()
                  .contains(value.toLowerCase()) ||
              (element.name ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      searchLinkedListData = list;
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

  void searchBeemzContactUser(String value) {
    if (tabController.index.round() == 2) {
      if (value.isNullOrEmpty) {
        beemzSearchUserList = List<SyncContactDataResponse>.from(beemzUserList);
      } else {
        beemzSearchUserList.clear();
        var list = beemzUserList
            .where((e) =>
                (e.name).toLowerCase().contains(value.toLowerCase()) ||
                (e.email).toLowerCase().contains(value.toLowerCase()) ||
                (e.mobile).toLowerCase().contains(value.toLowerCase()))
            .toList();
        beemzSearchUserList = list;
      }
    }

    notifyListeners();
  }

  void onNext(BuildContext context) {
    //Log.debug("selectedMemberList :${selectedMemberList.toSet().toList()}");

    Navigator.of(context).pushNamed(GroupDetailsView.routeName,
        arguments: GroupArgument(
            memberList: selectedMemberList.toSet().toList(),
            name: Groups.Create.name));
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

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

  void getContactAndCallApi({bool showLoading = false}) async {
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
          contactList: contactList,
          emailList: emailList,
          showLoading: showLoading);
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
        // inviteUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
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

    beemzUserList
        .removeWhere((element) => element.mobile == pref.userData?.mobile);

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();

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
              endorsed: beemzUserElement.endorsed,
              permissions: beemzUserElement.permissions,
              isProfileComplete: beemzUserElement.isProfileComplete,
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
              endorsed: beemzUserElement.endorsed,
              permissions: beemzUserElement.permissions,
              isProfileComplete: beemzUserElement.isProfileComplete,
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

    beemzSearchUserList = List<SyncContactDataResponse>.from(
        beemzUserList.where((element) => !element.isInviteUser).toList());
    notifyListeners();
  }
}

class SelectMemberModel {
  String? profileImage;
  String userName;
  String subtitle;
  String time;
  bool isSelected;
  bool isActive;

  SelectMemberModel({
    this.profileImage,
    required this.userName,
    required this.subtitle,
    required this.time,
    this.isSelected = false,
    this.isActive = false,
  });
}
