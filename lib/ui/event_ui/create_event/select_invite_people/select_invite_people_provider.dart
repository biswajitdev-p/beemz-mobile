part of 'select_invite_people_view.dart';

class SelectInvitePeopleProvider extends BaseProvider {
  bool isInvited = false;

  // List<String> userIdList;
  SelectInvitePeopleArguments selectInvitePeopleArguments;
  List<String> selectedUserList = [];
  TabController? tabController;
  List<FollowData> followList = [];
  List<FollowData> followSearchData = [];
  TextEditingController searchController = TextEditingController();
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];
  List<SyncContactDataResponse> inviteUserList = [];
  List<SyncContactDataResponse> inviteUserSearchList = [];
  FollowersData? followersData;
  final SocialsRepository _socialsRepository = Singletons.I<SocialsRepository>();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  bool selectAllLinkList = false;
  bool selectAllFollowList = false;

  SelectInvitePeopleProvider(super.context, {required this.selectInvitePeopleArguments});

  @override
  void onCreate() {
   // Log.success(selectedUserList.length);
    selectedUserList = List.from(selectInvitePeopleArguments.userIdList);

    if (selectInvitePeopleArguments.isBusiness) {
      getBusinessFollowers();
    } else {
      getLinkedUser();
      getUserFollowers();
    }

    if (selectInvitePeopleArguments.isFromUpdate) {
      getContacts();
    }
    super.onCreate();
  }

  Future getContacts() async {
    if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty && (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
        apiContactList: pref.phoneContactData?.apiContactList ?? [],
        phoneContactList: pref.phoneContactData?.phoneContactList.distinctBy((u) => u.mobile).toList() ?? [],
        emailList: pref.phoneContactData?.emailList.distinctBy((u) => u.email).toList() ?? [],
        duplicateContactList: getDuplicateContactList(pref.phoneContactData?.phoneContactList ?? []),
        duplicateEmailList: getDuplicateEmailList(pref.phoneContactData?.emailList ?? []),
      );
    } else {
      showSyncContactDialog();
      //getContactAndCallApi();
    }
  }

  showSyncContactDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).descLoadingContacts)),
    );
    getContactAndCallApi();

    searchController.text = "";

    notifyListeners();
  }

  void getContactAndCallApi() async {
    // Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];
    var checkPermission = await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      var contacts = await FlutterContacts.getContacts(withProperties: true, withPhoto: true, withThumbnail: true);

      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
        String? email;
        if (element.emails.isNotEmpty) {
          // Log.debug("GetEmail: ${element.emails.first.address}");
          email = element.emails.first.address;
          // , email: (email ?? "").isEmpty ? null : email)
          if (!(email.isNullOrEmpty)) {
            emailList.add(PostContact(name: element.displayName.isNullOrEmpty ? email : element.displayName, email: (email ?? "").isEmpty ? null : email));
          }
        }

        if (element.phones.isNotEmpty) {
          if (element.phones.first.number.isNotEmpty) {
            var number = element.phones.first.number;
            // Log.debug("CheckNumberInIos: ${element.displayName} $number");

            number = number.replaceAll(RegExp('[^0-9+]'), '');
            number = checkMobileNumber(number);

            // Log.debug("CheckNumberInIos: $number");

            if (!number.startsWith("+")) {
              number = "${details.dialCode ?? "+27"}$number";
            }

            // Log.debug("CheckNumberInIos: $number");

            // contactList.add(PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName, email: (email ?? "").isEmpty ? null : email));
            contactList.add(
                PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName.isNullOrEmpty ? number.replaceAll(" ", "") : element.displayName));
          }
        }
      }
      // Log.debug("EmailListLength: ${emailList.length}");
      // Log.debug("ContactListLength: ${contactList.length}");
      callSyncContactAPI(contactList: contactList, emailList: emailList, showLoading: false);
      notifyListeners();
    }
  }

  void callSyncContactAPI({required List<PostContact> contactList, required List<PostContact> emailList, bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(
      _linkListRepository.syncContacts(
        contactList: contactList.distinctBy((u) => u.mobile).toList(),
        emailList: emailList.distinctBy((u) => u.email).toList(),
      ),
      showLoading: showLoading,
      onSuccess: (data) {
        // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
        pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList, emailList: emailList);
        successSyncContact(
          apiContactList: data.distinctBy((u) => u.userId).toList(),
          phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
          duplicateContactList: getDuplicateContactList(List<PostContact>.from(contactList)),
          duplicateEmailList: getDuplicateEmailList(List<PostContact>.from(emailList)),
        );
      },
    );
  }

  List<PostContact> getDuplicateContactList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    // Log.debug("DuplicateListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.mobile).toList().forEach((element) {
      duplicateList.remove(element);
    });

    // Log.debug("DuplicateListLength: ${duplicateList.length}");
    return duplicateList;
  }

  List<PostContact> getDuplicateEmailList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    // Log.debug("DuplicateEmailListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.email).toList().forEach((element) {
      duplicateList.remove(element);
    });

    // Log.debug("DuplicateEmailListLength: ${duplicateList.length}");
    return duplicateList;
  }

  void successSyncContact({
    required List<SyncContactDataResponse> apiContactList,
    required List<PostContact> phoneContactList,
    required List<PostContact> emailList,
    required List<PostContact> duplicateContactList,
    required List<PostContact> duplicateEmailList,
  }) {
    inviteUserList.clear();

    // Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList.where((apiElement) => (apiElement.mobile == element.mobile)).toList();
      if (apiList.isEmpty) {
        inviteUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? ""));
      }
    }

    for (var element in emailList) {
      var apiList = apiContactList.where((apiElement) => (apiElement.email == element.email)).toList();
      if (apiList.isEmpty) {
        var inviteIndex = inviteUserList.indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          inviteUserList[inviteIndex].email = element.email ?? "";
        } else {
          inviteUserList.add(SyncContactDataResponse(name: element.name ?? "", email: element.email ?? ""));
        }
      }
    }

    inviteUserList = inviteUserList.distinctBy((u) => u.name).toList();

    List<SyncContactDataResponse> newInviteList = [];
    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateContactList.isNotEmpty) {
      for (var duplicateElement in duplicateContactList) {
        for (var inviteElement in inviteUserList) {
          if ((duplicateElement.mobile == inviteElement.mobile && duplicateElement.name != inviteElement.name)) {
            newInviteList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              email: duplicateElement.email ?? "",
            ));
          }
        }
      }
    }

    if (duplicateEmailList.isNotEmpty) {
      for (var duplicateElement in duplicateEmailList) {
        for (var inviteElement in inviteUserList) {
          if ((duplicateElement.email == inviteElement.email && duplicateElement.name != inviteElement.name)) {
            newInviteList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              email: duplicateElement.email ?? "",
            ));
          }
        }
      }
    }

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();
    newInviteList = newInviteList.distinctBy((u) => u.name).toList();

    inviteUserList = List<SyncContactDataResponse>.from(inviteUserList)..addAll(newInviteList);

    inviteUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    // Log.debug("InviteUserList : ${inviteUserList.length}");

    inviteUserList.sort((a, b) {
      return a.name.compareTo(b.name);
    });

    inviteUserSearchList = List<SyncContactDataResponse>.from(inviteUserList);

    notifyListeners();
  }

  initTab(TickerProvider tickerProvider) {
    tabController = selectInvitePeopleArguments.isFromUpdate
        ? TabController(length: selectInvitePeopleArguments.isBusiness ? 2 : 3, vsync: tickerProvider)
        : TabController(length: selectInvitePeopleArguments.isBusiness ? 1 : 2, vsync: tickerProvider);
    tabController?.addListener(() {
      checkAllSelectedList();
    });
  }

  void searchInvitePeople(String value) {
    if (value.trim().isEmpty) {
      linkedListSearchData = List<LinkedListResponse>.from(linkedListData);

      followSearchData = List<FollowData>.from(followList);
      inviteUserSearchList = List<SyncContactDataResponse>.from(inviteUserList);
      checkAllSelectedList();
    } else {
      /// Link list search
      linkedListSearchData.clear();
      var searchLinkList = linkedListData
          .where((element) =>
              (element.name ?? "").trim().toLowerCase().contains(value.trim().toLowerCase()) ||
              (element.id).trim().toLowerCase().contains(value.trim().toLowerCase()))
          .toList();
      linkedListSearchData = List<LinkedListResponse>.from(searchLinkList);

      /// Follow list search
      followSearchData.clear();
      var searchFollowList = followList
          .where((element) =>
              (element.fullName ?? "").trim().toLowerCase().contains(value.trim().toLowerCase()) ||
              (element.id ?? "").trim().toLowerCase().contains(value.trim().toLowerCase()))
          .toList();
      followSearchData = List<FollowData>.from(searchFollowList);

      /// Contact list search
      inviteUserSearchList.clear();
      var searchInviteList = inviteUserList.where((element) => (element.name ?? "").trim().toLowerCase().contains(value.trim().toLowerCase())).toList();
      inviteUserSearchList = List<SyncContactDataResponse>.from(searchInviteList);
      notifyListeners();
    }
    /*if (value.trim().isEmpty) {
      followSearchData = List<FollowData>.from(followList);
      checkAllSelectedList();
    } else {
      followSearchData.clear();
      var searchList = followList
          .where((element) =>
              (element.fullName ?? "").trim().toLowerCase().contains(value.trim().toLowerCase()) ||
              (element.id ?? "").trim().toLowerCase().contains(value.trim().toLowerCase()))
          .toList();
      followSearchData = List<FollowData>.from(searchList);
      notifyListeners();
    }*/
  }

  void onFinish() {
    Navigator.of(context).pop(selectedUserList);
  }

  void searchData(String value) {
    // Log.debug("businessFollowersList :: $value");
    if (value.isNullOrEmpty) {
      followSearchData = List<FollowData>.from(followList);
    } else {
      followSearchData.clear();
      var list = followList
          .where((e) => (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()) || (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      followSearchData = list;
      // Log.debug("businessFollowersList :: $followSearchData");
    }
    notifyListeners();
  }

  void getUserFollowers() {
    processData<List<FollowData>>(
      // _socialsRepository.getFollowersList(userId: pref.userData?.id ?? ""),
      _socialsRepository.getFollowingList(userId: pref.userData?.id ?? ""),
      onSuccess: (data) {
        data.removeWhere((element) => element.toUser == pref.userData?.id);
        followList = List<FollowData>.from(data);
        followSearchData = List<FollowData>.from(data);
        checkAllSelectedList();
        notifyListeners();
      },
    );
  }

  void getBusinessFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getBusinessFollowersList(userId: pref.userData?.businessId ?? ""),
      onSuccess: (data) {
        data.removeWhere((element) => element.fromUser == pref.userData?.id);
        followList = List<FollowData>.from(data);
        followSearchData = List<FollowData>.from(data);
        checkAllSelectedList();
        notifyListeners();
      },
    );
  }

  getLinkedUser() {
    var id = "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        linkedListData = List<LinkedListResponse>.from(data);
        linkedListSearchData = List<LinkedListResponse>.from(data);
        checkAllSelectedList();
        notifyListeners();
      },
    );
  }

  selectUserList(bool value, String id) {
    if (value) {
      selectedUserList.add(id);
      checkAllSelectedList();
    } else {
      selectedUserList.remove(id);
      if (selectAllLinkList) {
        selectAllLinkList = false;
      }
      if (selectAllFollowList) {
        selectAllFollowList = false;
      }
    }
    notifyListeners();
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "selectAllLinkList") {
      selectAllLinkList = value;
      for (var element in linkedListSearchData) {
        if (value) {
          if (!selectedUserList.contains(element.id)) {
            selectedUserList.add(element.id);
          }
        } else {
          selectedUserList.remove(element.id);
        }
      }
    } else if (key == "selectAllFollowList") {
      selectAllFollowList = value;
      for (var element in followSearchData) {
        if (value) {
          if (!selectedUserList.contains(selectInvitePeopleArguments.isBusiness ? element.fromUser ?? "" : element.toUser ?? "")) {
            selectedUserList.add(getFollowerUserId(element));
          }
        } else {
          selectedUserList.remove(getFollowerUserId(element));
        }
      }
    }
    notifyListeners();
  }

  void checkAllSelectedList() {
    var followIndex = -1;
    for (var element in followSearchData) {
      if (followIndex == -1) {
        if (selectedUserList.contains(getFollowerUserId(element))) {
          selectAllFollowList = true;
        } else {
          selectAllFollowList = false;
          followIndex = 0;
        }
      }
    }

    var linkIndex = -1;
    for (var element in linkedListSearchData) {
      if (linkIndex == -1) {
        if (selectedUserList.contains(element.id)) {
          selectAllLinkList = true;
        } else {
          selectAllLinkList = false;
          linkIndex = 0;
        }
      }
    }
    notifyListeners();
  }

  String getFollowerUserId(FollowData data) {
    if (selectInvitePeopleArguments.isBusiness) {
      return data.fromUser ?? "";
    } else {
      return data.toUser ?? "";
    }
  }

  getSms() {
    // (user name) would like to share an event with you. (event name) (event link)
    return "${pref.userData?.userName ?? pref.userData?.fullName} would like to share an event with you. ${selectInvitePeopleArguments.eventModel?.title}\nhttps://api.beemxyz.com/user/events/${selectInvitePeopleArguments.eventModel?.eId}";
  }
}

class SelectInvitePeopleArguments {
  List<String> userIdList;
  List<String> alreadySelectedList;
  bool isBusiness;
  bool isFromUpdate;
  EventModel? eventModel;

  SelectInvitePeopleArguments({
    required this.userIdList,
    required this.alreadySelectedList,
    this.isBusiness = false,
    this.isFromUpdate = false,
    this.eventModel,
  });
}
