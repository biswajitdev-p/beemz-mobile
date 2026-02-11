part of 'my_contact_view.dart';

class MyContactProvider extends BaseProvider {
  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];
  List<SyncContactDataResponse> inviteUserList = [];
  List<SyncContactDataResponse> inviteUserSearchList = [];
  late TabController tabController;
  TextEditingController searchController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  List<Contact> contacts = [];
  bool isLoading = false;
  int initialIndex = 0;
  Country country = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  final List<StreamSubscription> listStreamSubscription = [];

  MyContactProvider(super.context,index) {
    initialIndex = index;
    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    Timer.run(() {
      // getContacts();
      showSyncContactDialog();
    });
    listStreamSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
  }

  Future<void> _onBusEvent(BusEvent event) async {
    switch (event.tag) {
      case AppConstants.friendStatusChanged:
        // Log.debug("requestAccept: ${event.data}");
        onFriendStatusChange(event.data);
        break;
    }
  }

  onFriendStatusChange(data) {
    // Log.debug("FriendStatusChangedFromLinkedView: $data");
    var userIndex = beemzSearchList.indexWhere((element) => element.userId == data);
    // Log.debug("FriendStatusChangedFromLinkedView: $userIndex");
    if (userIndex != -1) {
      getContactAndCallApi();
      /*beemzSearchList[userIndex].friendStatus = 1;
      notifyListeners();*/
    }
  }

  userLink(int index) {
    var beemzUserData = beemzSearchList[index];
    if (beemzUserData.isLinked == 0 || beemzUserData.isLinked == 4) {
      processData(
        _linkListRepository.linkedUser(userId: beemzUserData.userId ?? ""),
        onSuccess: (data) {
          beemzSearchList[index].isLinked = 1;

          var beemzUserList = pref.phoneContactData?.apiContactList;

          var userData = beemzUserList?.firstWhere((element) => element.userId == beemzUserData.userId);
          var updatedIndex = beemzUserList?.indexWhere((element) => element.userId == beemzUserData.userId);

          userData?.isLinked = 1;
          beemzUserList?[updatedIndex!] = userData!;

          pref.phoneContactData =
              PhoneContactData(apiContactList: beemzUserList ?? [], phoneContactList: pref.phoneContactData?.phoneContactList ?? []);
          notifyListeners();
        },
      );
    }
  }

  void searchUser(String value) {
    if (tabController.index.round() == 0) {
      if (value.isNullOrEmpty) {
        beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
      } else {
        beemzSearchList.clear();
        var list = beemzUserList
            .where((e) => e.name.toLowerCase().contains(value.toLowerCase()) || e.mobile.contains(value) || e.email.contains(value))
            .toList();
        beemzSearchList = list;
      }
    } else {
      if (value.isNullOrEmpty) {
        inviteUserSearchList = List<SyncContactDataResponse>.from(inviteUserList);
      } else {
        inviteUserSearchList.clear();
        var list = inviteUserList
            .where((e) => e.name.toLowerCase().contains(value.toLowerCase()) || e.mobile.contains(value) || e.email.contains(value))
            .toList();
        inviteUserSearchList = list;
      }
    }

    notifyListeners();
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
      isLoading = false;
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
    isLoading = false;
    beemzUserList.clear();
    inviteUserList.clear();

    // Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList.where((apiElement) => (apiElement.mobile == element.mobile)).toList();
      if (apiList.isEmpty) {
        inviteUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? ""));
      } else {
        beemzUserList.add(apiList.first);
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
      } else {
        var inviteIndex = beemzUserList.indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(apiList.first);
        }
      }
    }

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();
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
                permissions: beemzUserElement.permissions,
                isProfileComplete: beemzUserElement.isProfileComplete));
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

        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.email == beemzUserElement.email && duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
                name: duplicateElement.name ?? "",
                mobile: duplicateElement.mobile ?? "",
                userId: beemzUserElement.userId,
                image: beemzUserElement.image,
                isLinked: beemzUserElement.isLinked,
                isRegister: beemzUserElement.isRegister,
                isEmployee: beemzUserElement.isEmployee,
                email: beemzUserElement.email,
                permissions: beemzUserElement.permissions,
                isProfileComplete: beemzUserElement.isProfileComplete));
          }
        }
      }
    }

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();
    newInviteList = newInviteList.distinctBy((u) => u.name).toList();

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)..addAll(newBeemzUserList);
    inviteUserList = List<SyncContactDataResponse>.from(inviteUserList)..addAll(newInviteList);

    beemzUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);
    inviteUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    // Log.debug("BeemzUserList : ${beemzUserList.length}");
    // Log.debug("InviteUserList : ${inviteUserList.length}");

    beemzUserList.sort((a, b) {
      return a.name.compareTo(b.name);
    });

    inviteUserList.sort((a, b) {
      return a.name.compareTo(b.name);
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    inviteUserSearchList = List<SyncContactDataResponse>.from(inviteUserList);

    notifyListeners();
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

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 2, vsync: vsync,initialIndex: initialIndex);
    tabController.addListener(() {
      searchController.text = "";
      searchUser("");
    });
  }

  void openOtherUserProfile(SyncContactDataResponse contactUserData) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: contactUserData.userId ?? ""));
  }

  Future<void> onChatTap(String? userId) async {
   // Log.success("Chat Id ::- $userId");

    var hasConversation = await database.getConversation(pref.userData?.id, userId, 1).getSingleOrNull();

    if (hasConversation == null) {
      socket.emitWithAck("createConversation", data: {"to": userId, "from": pref.userData?.id, "type": 1}, handler: (data) async {
     //   print("MainProvider.createConversation: $data");
        data["user"] = ChatUser.fromJson(data["user"]);

        if (data["createdDate"] == 0) {
          data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (data["updatedDate"] == 0) {
          data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
        }
        Conversation conversation = Conversation.fromJson(data);
        await database.insertConversation(conversation);
        socket.join([conversation.receiverId ?? ""]);

        var inbox = await database.getInboxData(pref.userData!.id!, userId ?? "");

        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getInboxData(pref.userData!.id!, userId ?? "");

      Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
    }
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

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }
}

class MyContacts {
  final String image;
  final String name;
  final String number;
  final Uint8List? contactImage;

  const MyContacts({
    required this.image,
    required this.name,
    required this.number,
    this.contactImage,
  });
}

class ContactUserData {
  final String image;
  final String name;
  final String mobile;
  bool isLinked;
  final double? rating;
  final bool isAuthorize;

  ContactUserData({required this.image, required this.name, required this.mobile, this.isLinked = false, this.rating, this.isAuthorize = false});
}
