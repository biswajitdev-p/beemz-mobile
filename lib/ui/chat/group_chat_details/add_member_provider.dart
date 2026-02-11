part of 'add_member.dart';

class AddMemberProvider extends BaseProvider {
  GroupMember groupMember = GroupMember();

  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final SocialsRepository _socialsRepository = Singletons.I<SocialsRepository>();
  List<FollowData> followerList = [];
  List<SyncContactDataResponse> beemzUserList = [];
  late TabController tabController;
  Members member = Members();
  int index = 0;
  int initialIndex = 0;
  String? adminId;
  String? memberId;

  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  List<LinkedListResponse> linkedListData = [];

  AddMemberProvider(super.context);

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 3, vsync: vsync, initialIndex: initialIndex);
    tabController.addListener(() {
      /*searchController.text = "";
      searchUser("");*/
    });
  }

  getLinkedUser() {
    var id = "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(_linkListRepository.getLinkedList(id), showLoading: true, onSuccess: (data) {
      // linkedListData = List<LinkedListResponse>.from(data);
      linkedListData = List<LinkedListResponse>.from(
          data.where((element) => element.friendStatus != 1 && element.friendStatus != 2 && (element.businessName ?? "").isEmpty).toList());
      getFollowers();
      getContacts();
      // notifyListeners();
    }, onFailure: (error) {
      getFollowers();
      getContacts();
    });
  }

  void getFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getFollowersList(userId: pref.userData?.id ?? ""),
      showLoading: true,
      onSuccess: (data) {
        // followingList = data;
        for (var element in data) {
          if (element.fromUser == pref.userData?.id) {
            element.isLoginUser = true;
          }
        }
        followerList = List<FollowData>.from(data);
        notifyListeners();
      },
    );
  }

  void addMember(String? index, String? id) async {
    await processData(_chatRepository.addGroupMember(groupId: index ?? "", userId: id ?? ""), onSuccess: (data) {
      Navigator.pop(context, "success");
    });
  }

  bool isAlreadyMember(List<Members> groupMemberList, {required String userId}) {
    // Log.debug("GetUserId: $userId");
    var index = groupMemberList.indexWhere((element) {
      // Log.debug("GetUserIfFromList: ${element.userId}, Name: ${element.name}");
      return element.userId == userId;
    });
    // Log.debug("CheckMemberIndex: $index");
    return index != -1;
  }

  Future getContacts() async {
    /*if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty && (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
        apiContactList: pref.phoneContactData?.apiContactList ?? [],
        phoneContactList: pref.phoneContactData?.phoneContactList.distinctBy((u) => u.mobile).toList() ?? [],
        emailList: pref.phoneContactData?.emailList.distinctBy((u) => u.email).toList() ?? [],
        duplicateContactList: getDuplicateContactList(pref.phoneContactData?.phoneContactList ?? []),
        duplicateEmailList: getDuplicateEmailList(pref.phoneContactData?.emailList ?? []),
      );
    } else {
      getContactAndCallApi();
    }*/
    getContactAndCallApi();
  }

  void getContactAndCallApi({bool showLoading = false}) async {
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
            emailList.add(PostContact(
                name: element.displayName.isNullOrEmpty ? email : element.displayName,
                email: (email ?? "").isEmpty ? null : email));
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
            contactList.add(PostContact(
                mobile: number.replaceAll(" ", ""),
                name: element.displayName.isNullOrEmpty ? number.replaceAll(" ", "") : element.displayName));
          }
        }
      }
      // Log.debug("EmailListLength: ${emailList.length}");
      // Log.debug("ContactListLength: ${contactList.length}");
      callSyncContactAPI(contactList: contactList, emailList: emailList, showLoading: showLoading);
      notifyListeners();
    }
  }

  void callSyncContactAPI(
      {required List<PostContact> contactList, required List<PostContact> emailList, bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(
        _linkListRepository.syncContacts(
          contactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
        ),
        showLoading: showLoading, onSuccess: (data) {
      // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
      pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList, emailList: emailList);
      successSyncContact(
        apiContactList: data.distinctBy((u) => u.userId).toList(),
        phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
        emailList: emailList.distinctBy((u) => u.email).toList(),
        duplicateContactList: getDuplicateContactList(List<PostContact>.from(contactList)),
        duplicateEmailList: getDuplicateEmailList(List<PostContact>.from(emailList)),
      );
    }, onFailure: (message) {
      notifyListeners();
    });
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
    beemzUserList.clear();

    // Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList.where((apiElement) => apiElement.mobile == element.mobile).toList();
      if (apiList.isEmpty) {
        // inviteUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
        beemzUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
      } else {
        beemzUserList.add(apiList.first);
      }
    }

    for (var element in emailList) {
      var apiList = apiContactList.where((apiElement) => (apiElement.email == element.email)).toList();
      if (apiList.isEmpty) {
        var inviteIndex = beemzUserList.indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(SyncContactDataResponse(
              mobile: element.mobile ?? "", name: element.name ?? "", email: element.email ?? "", isInviteUser: true));
        }
      } else {
        var inviteIndex = beemzUserList.indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(apiList.first);
        }
      }
    }

    beemzUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();

    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateContactList.isNotEmpty) {
      for (var duplicateElement in duplicateContactList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.mobile == beemzUserElement.mobile && duplicateElement.name != beemzUserElement.name)) {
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
          if ((duplicateElement.email == beemzUserElement.email && duplicateElement.name != beemzUserElement.name)) {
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

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)..addAll(newBeemzUserList);

    beemzUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    // Log.debug("BeemzUserList : ${beemzUserList.length}");

    beemzUserList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList.where((element) => !element.isInviteUser).toList());
    notifyListeners();
  }
}
