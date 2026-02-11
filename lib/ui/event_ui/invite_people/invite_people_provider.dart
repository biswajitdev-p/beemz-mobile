part of 'invite_people_view.dart';

class InvitePeopleProvider extends BaseProvider {
  bool isInvited = false;
  bool selectAllLinkList = false;
  bool selectAllFollowList = false;
  InvitePeopleModel? invitePeopleModel;
  TabController? tabController;
  List<EventLinkAndFollowData> followingList = [];
  List<EventLinkAndFollowData> followingSearchData = [];
  TextEditingController searchController = TextEditingController();
  List<EventLinkAndFollowData> linkedListData = [];
  List<EventLinkAndFollowData> linkedListSearchData = [];
  List<SyncContactDataResponse> inviteUserList = [];
  List<SyncContactDataResponse> inviteUserSearchList = [];
  FollowersData? followersData;
  final EventListRepository _eventListRepository = Singletons.I<EventListRepository>();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  List<String> selectedUserList = [];

  bool isLoading = false;

  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  Country country = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);


  InvitePeopleProvider(super.context, this.invitePeopleModel) {
  //  Log.success("Argument are ::- 1$invitePeopleModel");
  //  Log.success("Argument are ::- 1${invitePeopleModel?.eventId}");
 //   Log.success("Argument are ::- 1${invitePeopleModel?.businessId}");
    if (invitePeopleModel?.businessId == "") {
      getLinkedList();
      getFollowing();
    } else {
      getBusinessFollowing();
    }
    getContacts();
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  Future<void> addContact() async {
    var permission = await PermissionHelper.contact(context).checkPermission();
    if (permission) {
      if (formKey.currentState!.validate()) {
        var name = nameController.text;
        var mobileNumber = "";
        if(mobileController.text.trim().isNotEmpty){
          mobileNumber = "+${country.phoneCode}${checkMobileNumber(mobileController.text)}";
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
          // Log.debug("CheckAddedContact: ${value.toJson()}");
          isLoading = true;
          searchController.text = "";
          getContactAndCallApi();
          notifyListeners();
        });
      }
    }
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
    isLoading = true;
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
      onFailure: (exception) {
        isLoading = false;
        notifyListeners();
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
    isLoading = false;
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

  void getFollowing() {
    processData<List<EventLinkAndFollowData>>(
      _eventListRepository.getEventFollowingList(eventId: invitePeopleModel?.eventId ?? ""),
      onSuccess: (data) {
        data.removeWhere((element) => element.toUser == pref.userData?.id);
        setFollowersData(data);
      },
    );
  }

  void setFollowersData(List<EventLinkAndFollowData> data) {
    followingList = List<EventLinkAndFollowData>.from(data);
    followingSearchData = List<EventLinkAndFollowData>.from(followingList);
    // Log.debug("followingSearchData 1:: $followingSearchData");
    notifyListeners();
  }

  void getBusinessFollowing() {
    processData<List<EventLinkAndFollowData>>(
      _eventListRepository.getBusinessEventFollowingList(eventId: invitePeopleModel?.eventId ?? "", businessId: invitePeopleModel?.businessId ?? ""),
      onSuccess: (data) {
        //data.removeWhere((element) => element.fromUser == pref.userData?.id);
        setFollowersData(data);
      },
    );
  }

  void getLinkedList() {
    processData<List<EventLinkAndFollowData>>(
      _eventListRepository.getEventLinkList(eventId: invitePeopleModel?.eventId ?? ""),
      onSuccess: (data) {
        linkedListData = data;
        linkedListSearchData = List<EventLinkAndFollowData>.from(linkedListData);
        // Log.debug("linkedListSearchData 1:: $linkedListSearchData");
        //checkSelectedUserId();
        notifyListeners();
      },
    );
  }

  initTab(TickerProvider tickerProvider) {
    tabController = TabController(length: invitePeopleModel?.businessId == "" ? 3 : 2, vsync: tickerProvider);
    tabController?.addListener(() {
      searchController.text = "";
      searchInvitePeople("");
      checkAllSelectedList();
    });
  }

  void searchInvitePeople(String value) {
    if (value.isNullOrEmpty) {
      linkedListSearchData = List<EventLinkAndFollowData>.from(linkedListData);

      followingSearchData = List<EventLinkAndFollowData>.from(followingList);

      inviteUserSearchList = List<SyncContactDataResponse>.from(inviteUserList);
      checkAllSelectedList();
    } else {
      linkedListSearchData.clear();
      var searchList = linkedListData
          .where((element) =>
              (element.fullName ?? "").toLowerCase().startsWith(value.toLowerCase()) || (element.id ?? "").toLowerCase().startsWith(value.toLowerCase()))
          .toList();
      linkedListSearchData = searchList;

      followingSearchData.clear();
      var followingSearchList = followingList
          .where((element) =>
              (element.fullName ?? "").toLowerCase().startsWith(value.toLowerCase()) || (element.id ?? "").toLowerCase().startsWith(value.toLowerCase()))
          .toList();
      followingSearchData = followingSearchList;

      inviteUserSearchList.clear();
      var inviteSearchList = inviteUserList.where((element) => (element.name).toLowerCase().startsWith(value.toLowerCase())).toList();
      inviteUserSearchList = inviteSearchList;
      checkAllSelectedList();
    }

    /*if (tabController?.index.round() == 0) {
      if (value.isNullOrEmpty) {
        linkedListSearchData = List<EventLinkAndFollowData>.from(linkedListData);
        checkAllSelectedList();
      } else {
        linkedListSearchData.clear();
        var searchList = linkedListData
            .where((element) =>
                (element.fullName ?? "").toLowerCase().startsWith(value.toLowerCase()) || (element.id ?? "").toLowerCase().startsWith(value.toLowerCase()))
            .toList();
        linkedListSearchData = searchList;
        checkAllSelectedList();
      }
    } else {
      if (value.isNullOrEmpty) {
        followingSearchData = List<EventLinkAndFollowData>.from(followingList);
        checkAllSelectedList();
      } else {
        followingSearchData.clear();
        var searchList = followingList
            .where((element) =>
                (element.fullName ?? "").toLowerCase().startsWith(value.toLowerCase()) || (element.id ?? "").toLowerCase().startsWith(value.toLowerCase()))
            .toList();
        followingSearchData = searchList;
        checkAllSelectedList();
      }
    }*/
    notifyListeners();
  }

  Future<void> manageInviteButton({required String userId}) async {
    await processData(
        _eventListRepository.peopleInviteEvent(invitationRequest: InvitationRequest(eventId: invitePeopleModel?.eventId ?? "", invitedUserId: userId)),
        onSuccess: (data) {});
  }

  void onFinish() {
    if (selectedUserList.isNotEmpty) {
      sentAllInvitation();
    } else {
      Navigator.of(context).pushNamedAndRemoveUntil(MainView.routeName, (route) => false);
    }
  }

  void searchData(String value) {
    // Log.debug("businessFollowersList :: ${value}");
    if (value.isNullOrEmpty) {
      followingSearchData = List<EventLinkAndFollowData>.from(followingList);
    } else {
      followingSearchData.clear();
      var list = followingList
          .where((e) => (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()) || (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      followingSearchData = list;
      // Log.debug("businessFollowersList :: ${followingSearchData}");
    }
    notifyListeners();
  }

  void sentAllInvitation() {
    processData(
      _eventListRepository.inviteAndInvitedAllList(
        eventId: invitePeopleModel?.eventId ?? "",
        invitedUserId: selectedUserList,
        businessId: invitePeopleModel?.businessId,
      ),
      onSuccess: (data) {
        Navigator.of(context).pushNamedAndRemoveUntil(MainView.routeName, (route) => false);
      },
    );
  }

  void sentInvitation(int index, String? tabIndex, String? id) {
    processData(
      _eventListRepository.inviteAndInvitedList(
          eventId: invitePeopleModel?.eventId ?? "",
          businessId: invitePeopleModel?.businessId,
          invitedUserId: tabIndex == "link" ? (linkedListSearchData[index].recipient ?? "") : (getFollowerUserId(followingSearchData[index]))),
      onSuccess: (data) {
        var linkIndex = linkedListData.indexWhere((element) => element.recipient == id);
        var followIndex = followingList.indexWhere((element) => getFollowerUserId(element) == id);

        if (linkIndex != (-1)) {
          linkedListData[linkIndex] = linkedListData[linkIndex].copyWith(isInvitations: 0);
          linkedListSearchData = List<EventLinkAndFollowData>.from(linkedListData);
        }

        if (followIndex != (-1)) {
          followingList[followIndex] = followingList[followIndex].copyWith(isInvitations: 0);
          followingSearchData = List<EventLinkAndFollowData>.from(followingList);
        }
        notifyListeners();
      },
    );
    /*if (linkedListSearchData[index].isInvitations == -1) {
      Log.debug("tabIndex = $tabIndex");
      processData(
        _eventListRepository.inviteAndInvitedList(
            eventId: invitePeopleModel?.eventId ?? "",
            invitedUserId: tabIndex == "link" ? (linkedListSearchData[index].recipient ?? "") : (followingSearchData[index].toUser ?? "")),
        onSuccess: (data) {
          var linkIndex = linkedListData.indexWhere((element) => element.recipient == id);
          var followIndex = followingList.indexWhere((element) => element.toUser == id);

          if (linkIndex != (-1)) {
            linkedListData[linkIndex] = linkedListData[linkIndex].copyWith(isInvitations: 0);
            linkedListSearchData = List<EventLinkAndFollowData>.from(linkedListData);
          }

          if (followIndex != (-1)) {
            followingList[followIndex] = followingList[followIndex].copyWith(isInvitations: 0);
            followingSearchData = List<EventLinkAndFollowData>.from(followingList);
          }
          notifyListeners();
        },
      );
    }*/
  }

  void businessInvite(int index) {
    if (followingSearchData[index].isInvitations == -1) {
      processData(
        _eventListRepository.inviteAndInvitedList(
          eventId: invitePeopleModel?.eventId ?? "",
          invitedUserId: followingSearchData[index].toUser ?? "",
          businessId: invitePeopleModel?.businessId ?? "",
        ),
        onSuccess: (data) {
          followingSearchData[index] = followingSearchData[index].copyWith(isInvitations: 0);
          notifyListeners();
        },
      );
    }
  }

  getTitleName() {
    switch (followersData?.type) {
      case "follower":
        return "11";
      case "following":
        return "1";
      case "businessFollower":
        return "111";
      default:
        return "1";
    }
  }

  String getNoDataFoundMsg() {
    switch (followersData?.type) {
      case "follower":
        return "no ${S.of(context).btnUsers} found";
      case "following":
        return "no ${S.of(context).btnUsers} found";
      case "businessFollower":
        return "no ${S.of(context).btnUsers} found";
      default:
        return "no ${S.of(context).btnUsers} found";
    }
  }

  getSms() {
    return "${pref.userData?.userName ?? pref.userData?.fullName} would like to share an event with you. ${invitePeopleModel?.eventModel?.title}\nhttps://api.beemxyz.com/user/events/${invitePeopleModel?.eventId}";
  }

  selectUserList(bool value, EventLinkAndFollowData data, {bool isFromFollow = true}) {
    if (value) {
      if (isFromFollow) {
        selectedUserList.add(getFollowerUserId(data));
      } else {
        selectedUserList.add(data.recipient ?? "");
      }
      checkAllSelectedList();
    } else {
      if (data.isInvitations == -1) {
        if (isFromFollow) {
          selectedUserList.remove(getFollowerUserId(data));
        } else {
          selectedUserList.remove(data.recipient ?? "");
        }
        if (selectAllLinkList) {
          selectAllLinkList = false;
        }
        if (selectAllFollowList) {
          selectAllFollowList = false;
        }
      }
    }
    notifyListeners();
  }

  void onChangeCheckBox(String id, bool value) {
    if (id == "selectAllFollowList") {
      selectAllFollowList = value;
      for (var element in followingSearchData) {
        if (value) {
          if ((!selectedUserList.contains(getFollowerUserId(element))) && element.isInvitations == -1) {
            selectedUserList.add(getFollowerUserId(element));
          }
        } else {
          if (element.isInvitations == -1) {
            selectedUserList.remove(getFollowerUserId(element));
          }
        }
      }
    } else if (id == "selectAllLinkList") {
      selectAllLinkList = value;
      for (var element in linkedListSearchData) {
        if (value) {
          if ((!selectedUserList.contains(element.recipient ?? "")) && element.isInvitations == -1) {
            selectedUserList.add(element.recipient ?? "");
          }
        } else {
          if (element.isInvitations == -1) {
            selectedUserList.remove(element.recipient ?? "");
          }
        }
      }
    }
    notifyListeners();
  }

  void checkAllSelectedList() {
    var followIndex = -1;
    for (var element in followingSearchData) {
      if (followIndex == -1) {
        if (selectedUserList.contains(getFollowerUserId(element)) && element.isInvitations == -1) {
          selectAllFollowList = true;
        } else {
          if (element.isInvitations == -1) {
            selectAllFollowList = false;
            followIndex = 0;
          }
        }
      }
    }

    var linkIndex = -1;
    for (var element in linkedListSearchData) {
      if (linkIndex == -1) {
        if (selectedUserList.contains(element.recipient) && element.isInvitations == -1) {
          selectAllLinkList = true;
        } else {
          if (element.isInvitations == -1) {
            selectAllLinkList = false;
            linkIndex = 0;
          }
        }
      }
    }
    // Log.debug("CheckSelectedUserListLength: ${selectedUserList.length}");
    notifyListeners();
  }

  String getFollowerUserId(EventLinkAndFollowData followingSearchData) {
    if (invitePeopleModel?.businessId != "") {
      return followingSearchData.fromUser ?? "";
    } else {
      return followingSearchData.toUser ?? "";
    }
  }
}

/*class FollowersData {
  final String userId;
  final String businessOwnerId;
  final String type;
  final bool isLoginUser;

  const FollowersData({
    required this.userId,
    this.businessOwnerId = "",
    required this.type,
    this.isLoginUser = false,
  });
}

class InvitePeople {
  String image;
  String name;
  String businessId;
  bool isVite;

  InvitePeople({
    required this.image,
    required this.name,
    required this.businessId,
    this.isVite = false,
  });
}*/
