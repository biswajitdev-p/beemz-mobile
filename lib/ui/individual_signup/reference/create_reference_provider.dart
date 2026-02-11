part of 'create_reference_view.dart';

class CreateReferenceProvider extends BaseProvider {
  final SocialsRepository _socialsRepository = Singletons.I<SocialsRepository>();

  late TabController tabController;
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  int selectedTabIndex = 0;
  double latitude = 0;
  double longitude = 0;

  ///References
  TextEditingController searchController = TextEditingController();
  List<SearchUser> searchUserList = [];
  List<UserReferenceRequest> referenceUserList = [];
  List<String> referenceIdList = [];
  var selectedSearchIndex = 0;
  Country country;
  String searchMode = '';
  List<String> searchString = [];

  ///Phone Contacts
  TextEditingController phoneContactSearchController = TextEditingController();
  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];

  // List<SyncContactDataResponse> inviteUserSearchList = [];
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  AddContactData? addContactData;

  ///Link List
  TextEditingController linkListSearchController = TextEditingController();
  TextEditingController followerSearchController = TextEditingController();
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];

  List<FollowData> followerListData = [];
  List<FollowData> followerSearchData = [];

  CreateReferenceProvider(super.context, {required this.country}) {
    searchString.add(ReferenceSearchMode.global.name);
    searchString.add(ReferenceSearchMode.email.name);
    searchString.add(ReferenceSearchMode.mobile.name);
    searchMode = searchString.first;
    getAllReferenceList();
    getGlobalUser();
  }

  getAllReferenceList({bool isFirstTime = true}) {
    processData<List<UserReferenceRequest>>(
      _authRepository.getAllReferenceList(),
      onSuccess: (data) {
        referenceUserList = List<UserReferenceRequest>.from(data);
        referenceIdList.clear();
        for (var element in data) {
          if (element.userId == pref.userData?.id) {
            referenceUserList.remove(element);
          }
          /*if(element.endorsed == 1 || element.endorsed == 2){
            referenceIdList.add(element.userId ?? "");
          }*/
          referenceIdList.add(element.userId ?? "");
        }

        var endorsedList = referenceUserList.where((element) => element.endorsed == 2).toList();
        //Log.debug("GetEndorsedListLength: ${endorsedList.length}");
        // if (/*endorsedList.isNotEmpty &&*/ endorsedList.length >= 3 && pref.userData?.trustDetails?.reference != 3) {
        //   getUserProfile();
        // }
        getUserProfile();
        notifyListeners();
        if (isFirstTime) {
          getLinkedList();
          getFollowers();
          getContacts();
          getFollowers();
        }
      },
    );
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void searchUser(String value) {
    if (selectedSearchIndex == ReferenceSearchMode.email.index || selectedSearchIndex == ReferenceSearchMode.mobile.index) {
      var isVerify = 0;
      if (selectedSearchIndex == ReferenceSearchMode.email.index) {
        isVerify = validateEmail(value) == null ? 1 : 0;
      } else {
        isVerify = validateMobileNumber(value) == null ? 1 : 0;
      }

      if (isVerify == 1) {
        var searchText = "";
        if (selectedSearchIndex == ReferenceSearchMode.email.index) {
          if (value.trim() == pref.userData?.email?.trim()) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).doNotSearchLoginUserEmail)),
            );
            return;
          }
          searchText = value.trim();
        } else {
          searchText = "${country.phoneCode}${value.trim()}";
          var primaryNumber = getPhoneAndCode(pref.userData!.mobile.toString());
          var number = "${primaryNumber?.countryCode}${primaryNumber?.phoneNumber}";
          if (searchText == number) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).doNotSearchLoginUserMobile)),
            );
            return;
          }
        }

        processData<List<SearchUser>>(
          _userRepository.searchUser(search: searchText, skipIds: pref.userData!.id!),
          onSuccess: (data) {
            //Log.debug("GetSearchData: $data");
            searchUserList.clear();
            if (data.isNotEmpty) {
              if (!referenceIdList.contains(data[0].sId)) {
                searchUserList.add(data[0]);
              }
            } else {
              if (selectedSearchIndex == ReferenceSearchMode.email.index) {
                searchUserList.add(SearchUser(isNewUser: 1, email: searchText));
              } else {
                searchUserList.add(SearchUser(isNewUser: 1, mobile: searchText));
              }
            }
            notifyListeners();
          },
        );
      } else {
        if (selectedSearchIndex == ReferenceSearchMode.email.index) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.current.errorEmailInvalid)),
          );
        } else if (selectedSearchIndex == ReferenceSearchMode.mobile.index) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.current.errorMobileNumberInvalid)),
          );
        }
      }
    } else if (selectedSearchIndex == ReferenceSearchMode.global.index) {
      //Log.debug("ShowGlobalSearch");
      var searchText = searchController.text.trim();
      searchGlobalUser(searchText);
    }
  }

  Future<void> getGlobalUser() async {
    Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;
    notifyListeners();
  }

  Future<void> searchGlobalUser(String name) async {
    if (searchController.text.isNotEmpty) {
      return await processData<List<GlobalUser>>(
          _userRepository.searchGlobalUser(skipId: pref.userData?.id ?? "", name: name, lat: latitude, long: longitude),
          onSuccess: (data) {
        searchUserList.clear();
        if (data.isNotEmpty) {
          if (!referenceIdList.contains(data[0].userId)) {
            var globalData = data[0];
            SearchUser searchUser = SearchUser(
              userId: globalData.userId,
              sId: globalData.userId,
              fullName: globalData.fullName,
              userName: globalData.userName,
              mobile: globalData.mobile,
              email: globalData.email,
              permissions: Permissions(
                acceptMessage: AcceptMessage(
                  public: globalData.chatPermission?.public ?? true,
                  contact: globalData.chatPermission?.contact ?? true,
                  marketing: globalData.chatPermission?.marketing ?? true,
                ),
                location: LocationPermissionRequest(
                  notShared: globalData.locationPermission?.notShared ?? true,
                  withPublic: globalData.locationPermission?.withPublic ?? true,
                  withLinkedContact: globalData.locationPermission?.withLinkedContact ?? true,
                  whileUsingApp: globalData.locationPermission?.whileUsingApp ?? true,
                ),
                visibility: VisibilityReq(
                  picture: globalData.visibility?.picture ?? true,
                  status: globalData.visibility?.status ?? true,
                  post: globalData.visibility?.post ?? true,
                  designation: globalData.visibility?.designation ?? true,
                ),
              ),
            );
            searchUserList.add(searchUser);
          }
        }
        notifyListeners();
      });
    }
  }

  void changeSearchMode() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: ListView.separated(
                itemCount: searchString.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      if (selectedSearchIndex != index) {
                        searchMode = searchString[index];
                        searchController.text = "";
                        searchUserList = [];
                        selectedSearchIndex = index;
                        notifyListeners();
                        Navigator.of(context).pop();
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColor.lightGrey,
                      ),
                      child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            searchString[index],
                            style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.onSecondary),
                          )),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(20),
              ),
            ),
          );
        });
  }

  void manageList(String value) {
    if (value.trim().isEmpty) {
      searchController.text = "";
      searchUserList = [];
      notifyListeners();
    }
  }

  String getEndorsedStatus(int endorsedType) {
    switch (endorsedType) {
      case 1:
        return S.of(context).txtPending;
      case 2:
        return S.of(context).txtEndorsed;
      case 3:
        return S.of(context).txtRejected;
      default:
        return S.of(context).request;
    }
  }

  getEndorsedStatusColor(int endorsedType) {
    switch (endorsedType) {
      case 0:
        return AppColor.textPrimaryDark;
      case 1:
        return AppColor.lightYellow;
      case 2:
        return AppColor.colorGreen;
      case 3:
        return AppColor.error;
    }
  }

  void openOtherUserProfile(String userID) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: userID));
  }

  void sendReferenceRequest({required int index, required int endorsedStatus, UserEndorsed userEndorsed = UserEndorsed.search}) {
    if (endorsedStatus == 0) {
      //Log.debug("ReferenceIdListLength: ${referenceIdList.length}");
      if (referenceIdList.length >= 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).youHaveAlreadyReachTheLimitOfReferences),
            padding: const EdgeInsetsDirectional.all(8),
          ),
        );
      } else {
        var userId = "";
        if (userEndorsed == UserEndorsed.search) {
          var searchUserData = searchUserList[index];
          userId = searchUserData.sId ?? "";
        } else if (userEndorsed == UserEndorsed.beemzContacts) {
          var beemzUser = beemzSearchList[index];
          userId = beemzUser.userId ?? "";
        } else if (userEndorsed == UserEndorsed.linkList) {
          var linkedUser = linkedListSearchData[index];
          userId = linkedUser.id;
        } else if (userEndorsed == UserEndorsed.followerList) {
          var followedUser = followerSearchData[index];
          userId = followedUser.fromUser!;

          //Log.debug("userId :${userId}");
        }

        processData(
          _authRepository.sendReferenceRequest(userId: userId),
          onSuccess: (data) {
            // referenceIdList.add(userId);

            //Log.debug("data ::${data}");

            getAllReferenceList(isFirstTime: false);
            eventBus.fire(AppConstants.trustSettingChange);
            if (userEndorsed == UserEndorsed.search) {
              searchUserList[index].isRequestSent = true;
              notifyListeners();
            }
            followerSearchData[index] = followerSearchData[index].copyWith(isRequestSent: true);
            followerListData[index] = followerListData[index].copyWith(isRequestSent: true);
            updateLinkAndContactsList(userId: userId, type: 1);
            notifyListeners();
          },
        );
      }
    }
  }

  updateLinkAndContactsList({required String userId, required int type}) {
    for (var element in beemzUserList) {
      if (element.userId == userId) {
        element.endorsed = type;
      }
    }

    for (var element in beemzSearchList) {
      if (element.userId == userId) {
        element.endorsed = type;
      }
    }
    /*var beemzUserIndex = beemzUserList.indexWhere((element) => element.userId == userId);
    if (beemzUserIndex != -1) beemzUserList[beemzUserIndex].endorsed = type;
    var beemzSearchIndex = beemzSearchList.indexWhere((element) => element.userId == userId);
    if (beemzSearchIndex != -1) beemzSearchList[beemzSearchIndex].endorsed = type;*/

    var likedUserIndex = linkedListData.indexWhere((element) => element.id == userId);
    if (likedUserIndex != -1) linkedListData[likedUserIndex].endorsed = type;
    var linkedSearchIndex = linkedListSearchData.indexWhere((element) => element.id == userId);
    if (linkedSearchIndex != -1) linkedListSearchData[linkedSearchIndex].endorsed = type;

    var followedUserIndex = followerListData.indexWhere((element) => element.fromUser == userId);
    //Log.debug("followedUserIndex :::$followedUserIndex");
    if (followedUserIndex != -1) followerListData[followedUserIndex].endorsed = type;
    var followedSearchIndex = followerSearchData.indexWhere((element) => element.fromUser == userId);
    if (followedSearchIndex != -1) followerSearchData[followedSearchIndex].endorsed = type;

    /*if(likedUserIndex == -1 && linkedSearchIndex == -1){
      getAllReferenceList(isFirstTime: false);
    }*/
    getAllReferenceList(isFirstTime: false);
    notifyListeners();
  }

  deleteConfirmation({required int index, UserEndorsed userEndorsed = UserEndorsed.search}) async {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).titleDeleteReferences,
        subTitle: S.of(context).areYouSureYouWantToDeleteReferences,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).delete,
            onPressed: () {
              Navigator.pop(context);
              deleteReference(index: index, userEndorsed: userEndorsed);
            }),
      ),
    );
  }

  void deleteReference({required int index, UserEndorsed userEndorsed = UserEndorsed.search}) {
    var userId = "";
    if (userEndorsed == UserEndorsed.search) {
      var searchUserData = referenceUserList[index];
      userId = searchUserData.userId ?? "";
    } else if (userEndorsed == UserEndorsed.beemzContacts) {
      var beemzUser = beemzSearchList[index];
      userId = beemzUser.userId ?? "";
    } else if (userEndorsed == UserEndorsed.followerList) {
      var beemzUser = followerSearchData[index];
      // var beemzUser = followerListData[index];
      userId = beemzUser.fromUser ?? "";
    } else if (userEndorsed == UserEndorsed.linkList) {
      var linkedUser = linkedListSearchData[index];
      userId = linkedUser.id;
    }

    processData(
      _authRepository.deleteReference(userId: userId),
      onSuccess: (data) {
        referenceIdList.remove(userId);
        var referenceIndex = referenceUserList.indexWhere((element) => element.userId == userId);
        if (referenceIndex != -1) referenceUserList.removeAt(referenceIndex);

        updateLinkAndContactsList(userId: userId, type: 0);
        eventBus.fire(AppConstants.trustSettingChange);
        getUserProfile();
        /*if (userEndorsed == UserEndorsed.search) {
          referenceUserList[index].endorsed = 0;
          notifyListeners();
        } else {
          var referenceIndex = referenceUserList.indexWhere((element) => element.userId == userId);
          referenceUserList.removeAt(referenceIndex);
          updateLinkAndContactsList(userId: userId, type: 0);
        }*/
      },
    );
  }

  getUserProfile() {
    processData<UserData>(_authRepository.getUserProfile(), showLoading: false, onSuccess: (data) {
      pref.userData = data;
      notifyListeners();
    },
    // showErrorMsg: true,
    // onFailure: (exception) {
    //  // if (exception is UnauthorizedException) {
    //     Navigator.of(context).pushReplacementNamed(LoginView.routeName);
    // //  }     
    //   notifyListeners();
    // }
    );
  }

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 4, vsync: vsync);
    tabController.addListener(() {
      searchController.text = "";
      selectedTabIndex = tabController.index;
      searchUser("");
      notifyListeners();
    });
  }

  ///Phone contacts start

  /*Future getContacts1() async {
    if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty && (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
          apiContactList: pref.phoneContactData?.apiContactList ?? [],
          phoneContactList: pref.phoneContactData?.phoneContactList.distinctBy((u) => u.mobile).toList() ?? [],
          duplicateList: getDuplicateList(pref.phoneContactData?.phoneContactList ?? []));
    } else {
      getContactAndCallApi();
    }
  }

  void getContactAndCallApi1() async {
    //Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
    List<PostContact> contactList = [];
    var checkPermission = await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      var contacts = await FlutterContacts.getContacts(withProperties: true, withPhoto: true, withThumbnail: true);

      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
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

            contactList.add(PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName));
          }
        }
      }
      callSyncContactAPI(contactList: contactList, showLoading: false);
      notifyListeners();
    }
  }

  void callSyncContactAPI1({required List<PostContact> contactList, bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(_linkListRepository.syncContacts(contactList: contactList.distinctBy((u) => u.mobile).toList()),
        showLoading: showLoading, onSuccess: (data) {
          // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
          pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList);
          successSyncContact(
            apiContactList: data,
            phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
            duplicateList: getDuplicateList(List<PostContact>.from(contactList)),
          );
        }, onFailure: (message) {
          notifyListeners();
        });
  }

  List<PostContact> getDuplicateList1(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    //Log.debug("DuplicateListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.mobile).toList().forEach((element) {
      duplicateList.remove(element);
    });

    //Log.debug("DuplicateListLength: ${duplicateList.length}");
    return duplicateList;
  }

  void successSyncContact1({
    required List<SyncContactDataResponse> apiContactList,
    required List<PostContact> phoneContactList,
    required List<PostContact> duplicateList,
  }) {
    //Log.debug("BeemzUserListLength: ${beemzUserList.length}");
    beemzUserList.clear();

    for (var element in phoneContactList) {
      var apiList = apiContactList.where((apiElement) => apiElement.mobile == element.mobile).toList();
      if (apiList.isEmpty) {
        // inviteUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
        beemzUserList.add(SyncContactDataResponse(mobile: element.mobile ?? "", name: element.name ?? "", isInviteUser: true));
      } else {
        beemzUserList.add(apiList.first);
      }
    }

    beemzUserList.removeWhere((element) => element.mobile == pref.userData?.mobile);

    for (var beemzUserElement in beemzUserList) {
      for (var referenceElement in referenceUserList) {
        // //Log.debug(
        //     "ReferenceUserId: ${referenceElement.userId}, ReferenceRequestId: ${referenceElement.requestId}, BeemzUserID: ${beemzUserElement.userId}");
        if (beemzUserElement.userId == referenceElement.userId) {
          beemzUserElement.endorsed = referenceElement.endorsed;
        }
      }
    }

    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateList.isNotEmpty) {
      for (var duplicateElement in duplicateList) {
        for (var beemzUserElement in beemzUserList) {
          if (duplicateElement.mobile == beemzUserElement.mobile && duplicateElement.name != beemzUserElement.name) {
            newBeemzUserList.add(SyncContactDataResponse(
                name: duplicateElement.name ?? "",
                mobile: duplicateElement.mobile ?? "",
                userId: beemzUserElement.userId,
                image: beemzUserElement.image,
                isLinked: beemzUserElement.isLinked,
                isRegister: beemzUserElement.isRegister,
                isEmployee: beemzUserElement.isEmployee,
                isProfileComplete: beemzUserElement.isProfileComplete,
            endorsed: beemzUserElement.endorsed,
            isInviteUser: beemzUserElement.isInviteUser,));
          }
        }
      }
    }

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)..addAll(newBeemzUserList);

    //Log.debug("BeemzUserListLength: ${beemzUserList.length}");
    beemzUserList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);

    notifyListeners();
  }*/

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
      getContactAndCallApi();
    }
  }

  void getContactAndCallApi({bool showLoading = false}) async {
    //Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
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
          //Log.debug("GetEmail: ${element.emails.first.address}");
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
                name: element.displayName.isNullOrEmpty ? number.replaceAll(" ", "") : element.displayName));
          }
        }
      }
      //Log.debug("EmailListLength: ${emailList.length}");
      //Log.debug("ContactListLength: ${contactList.length}");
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

    for (var beemzUserElement in beemzUserList) {
      for (var referenceElement in referenceUserList) {
        // //Log.debug(
        //     "ReferenceUserId: ${referenceElement.userId}, ReferenceRequestId: ${referenceElement.requestId}, BeemzUserID: ${beemzUserElement.userId}");
        if (beemzUserElement.userId == referenceElement.userId) {
          beemzUserElement.endorsed = referenceElement.endorsed;
        }
      }
    }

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

    //Log.debug("BeemzUserList : ${beemzUserList.length}");

    beemzUserList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    notifyListeners();

    if (addContactData != null) {
      //Log.debug("GetAddContactData: ${addContactData?.name}, ${addContactData?.mobile}");
      SyncContactDataResponse? getAddedContact;

      if (beemzUserList.isNotEmpty) {
        getAddedContact = beemzUserList
            .firstWhere((element) => element.mobile == addContactData?.mobile && element.name == addContactData?.name);
      }

      if (getAddedContact != null) {
        var index = beemzUserList.indexWhere((element) => getAddedContact?.userId == element.userId);
        if (index != -1) {
          sendReferenceRequest(
              index: index, endorsedStatus: beemzUserList[index].endorsed, userEndorsed: UserEndorsed.beemzContacts);
        }
      }

      //Log.debug("GetAddedContactData: ${getAddedContact?.toJson()}");
    }
  }

  void searchPhoneContact(String value) {
    if (value.isNullOrEmpty) {
      beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    } else {
      beemzSearchList.clear();
      var list =
          beemzUserList.where((e) => e.name.toLowerCase().contains(value.toLowerCase()) || e.mobile.contains(value)).toList();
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
          mobileNumber = "+${country.phoneCode}${checkMobileNumber(mobileController.text)}";
        }
        addContactData = AddContactData(name: name, mobile: mobileNumber, email: contactEmailController.text.trim().toString());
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
          //Log.debug("CheckAddedContact: ${value.toJson()}");
          getContactAndCallApi(showLoading: true);
          notifyListeners();
        });
      }
    }
  }

  ///Phone contacts end

  ///Link list start
  void getLinkedList() {
    var id = "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        // linkedListData = List<LinkedListResponse>.from(data);

        linkedListData = List<LinkedListResponse>.from(data
            .where((element) => element.friendStatus != 1 && element.friendStatus != 2 && (element.businessName ?? "").isEmpty)
            .toList());
        for (var linkedElement in linkedListData) {
          for (var referenceElement in referenceUserList) {
            // //Log.debug(
            //     "ReferenceUserId: ${referenceElement.userId}, ReferenceUserName: ${referenceElement.userName}, LinkedUserId: ${linkedElement.id}, LinkedUserName: ${linkedElement.name}");
            if (linkedElement.id == referenceElement.userId) {
              linkedElement.endorsed = referenceElement.endorsed;
            }
          }
        }

        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
        notifyListeners();
      },
    );
  }

  void getFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getFollowersList(userId: pref.userData!.id!),
      onSuccess: (data) {
        /* // followingList = data;
        for (var element in data) {
          if (element.fromUser == pref.userData?.id) {
            element.isLoginUser = true;
          }
        }
        followerListData = List<FollowData>.from(data);
        followerSearchData = List<FollowData>.from(followerListData);*/

        followerListData = List<FollowData>.from(data
            .where((element) => element.friendStatus != 1 && element.friendStatus != 2 && (element.businessName ?? "").isEmpty)
            .toList());
        for (var linkedElement in followerListData) {
          for (var referenceElement in referenceUserList) {
            // //Log.debug(
            //     "ReferenceUserId: ${referenceElement.userId}, ReferenceUserName: ${referenceElement.userName}, LinkedUserId: ${linkedElement.id}, LinkedUserName: ${linkedElement.name}");
            if (linkedElement.fromUser == referenceElement.userId) {
              linkedElement.endorsed = referenceElement.endorsed;
            }
          }
        }

        followerSearchData = List<FollowData>.from(followerListData);

        notifyListeners();
      },
    );
  }

  void searchLinkedUser(String value) {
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
    notifyListeners();
  }

  void searchFollowerUser(String value) {
    if (value.isNullOrEmpty) {
      followerSearchData = List<FollowData>.from(followerListData);
    } else {
      followerSearchData.clear();
      var list = followerListData
          .where((e) =>
              (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      followerSearchData = list;
    }
    notifyListeners();
  }
}

enum UserEndorsed { search, linkList, beemzContacts, followerList }

enum ReferenceSearchMode {
  global,
  email,
  mobile,
}

extension ReferenceSearchModeExtension on ReferenceSearchMode {
  String get name {
    switch (this) {
      case ReferenceSearchMode.email:
        return S.current.email;
      case ReferenceSearchMode.mobile:
        return S.current.mobile;
      case ReferenceSearchMode.global:
        return S.current.name;
      default:
        return S.current.email;
    }
  }

  int get index {
    switch (this) {
      case ReferenceSearchMode.global:
        return 0;
      case ReferenceSearchMode.email:
        return 1;
      case ReferenceSearchMode.mobile:
        return 2;
      default:
        return 0;
    }
  }
}
