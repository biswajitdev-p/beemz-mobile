part of 'send_chat_contact_view.dart';

class SendChatContactProvider extends BaseProvider{

  Country country;

  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  TextEditingController searchController = TextEditingController();
  var selectedIndex = -1;

  SendChatContactProvider(super.context, {required this.country}){
    getContacts();
  }

  Future getContacts() async {
    if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty &&
        (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
        apiContactList: pref.phoneContactData?.apiContactList ?? [],
        phoneContactList: pref.phoneContactData?.phoneContactList.distinctBy((u) => u.mobile).toList() ?? [],
        //emailList: pref.phoneContactData?.emailList.distinctBy((u) => u.email).toList() ?? [],
        duplicateContactList: getDuplicateContactList(pref.phoneContactData?.phoneContactList ?? []),
        //duplicateEmailList: getDuplicateEmailList(pref.phoneContactData?.emailList ?? []),
      );
    }
    getContactAndCallApi();
  }

  void getContactAndCallApi() async {
    // Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];

      var contacts = await FlutterContacts.getContacts(withProperties: true, withPhoto: true, withThumbnail: true);

      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
        /*String? email;
        if (element.emails.isNotEmpty) {
          Log.debug("GetEmail: ${element.emails.first.address}");
          email = element.emails.first.address;
          // , email: (email ?? "").isEmpty ? null : email)
          if (email.isNotEmpty) {
            emailList.add(PostContact(name: element.displayName, email: (email).isEmpty ? null : email));
          }
        }*/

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

  void callSyncContactAPI(
      {required List<PostContact> contactList, required List<PostContact> emailList, bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(
        _linkListRepository.syncContacts(
          contactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
        ),
        showLoading: showLoading, onSuccess: (data) {
      // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
      pref.phoneContactData =
          PhoneContactData(apiContactList: data, phoneContactList: contactList, emailList: emailList);
      successSyncContact(
        apiContactList: data.distinctBy((u) => u.userId).toList(),
        phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
        //emailList: emailList.distinctBy((u) => u.email).toList(),
        duplicateContactList: getDuplicateContactList(List<PostContact>.from(contactList)),
        //duplicateEmailList: getDuplicateEmailList(List<PostContact>.from(emailList)),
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
    /*required List<PostContact> emailList,*/
    required List<PostContact> duplicateContactList,
    /*required List<PostContact> duplicateEmailList,*/
  }) {
    beemzUserList.clear();

    // Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList.where((apiElement) => apiElement.mobile == element.mobile).toList();
      if (apiList.isEmpty) {
        beemzUserList
            .add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
      } else {
        beemzUserList.add(apiList.first);
      }
    }

    /*for (var element in emailList) {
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
    }*/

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
              permissions: beemzUserElement.permissions,
              isProfileComplete: beemzUserElement.isProfileComplete,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }

    /*if (duplicateEmailList.isNotEmpty) {
      for (var duplicateElement in duplicateEmailList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.email == beemzUserElement.email && duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: beemzUserElement.mobile,
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: duplicateElement.email ?? "",
              isProfileComplete: beemzUserElement.isProfileComplete,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }*/

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)..addAll(newBeemzUserList);

    beemzUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    // Log.debug("BeemzUserList : ${beemzUserList.length}");

    beemzUserList.sort((a, b) {
      return a.name.compareTo(b.name);
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    notifyListeners();
  }

  showSyncContactDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).descLoadingContacts)),
    );
    getContactAndCallApi();
  }

  void searchPhoneContact(String value) {
    if (value.isNullOrEmpty) {
      beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    } else {
      beemzSearchList.clear();
      var list = beemzUserList
          .where((e) =>
      e.name.toLowerCase().contains(value.toLowerCase()) || e.mobile.contains(value) || e.email.contains(value))
          .toList();
      beemzSearchList = list;
    }
    notifyListeners();
  }

  void selectedAddContactCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void selectContact(int index) {
    if(selectedIndex != -1){
      beemzSearchList[selectedIndex].isSelected = false;
    }
    selectedIndex = index;
    beemzSearchList[selectedIndex].isSelected = true;
    notifyListeners();
  }

  void sendSelectedContact() {
    Navigator.of(context).pop(beemzSearchList[selectedIndex]);
  }

}