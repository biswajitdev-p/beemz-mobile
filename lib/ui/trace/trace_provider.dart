part of 'trace_request.dart';

class TraceProvider extends BaseProvider {
  DateFormat? date;
  String? formatted;
  late TabController tabController;
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  TextEditingController searchController = TextEditingController();
  List<TrackUser> trackUserRequest = [];
  List<TrackUser> trackUserHistory = [];
  List<SearchUser> searchHistoryUserList = [];
  List<SearchUser> searchRequestUserList = [];
  List<SearchUser> searchUserList = [];
  List<String> searchString = [];
  String searchMode = '';
  var selectedSearchIndex = 0;
  Country country;
  int trace = 0;
  TrackArgument argument;
  int selectedTabIndex = 0;
  List<String> trackHistoryUserIdList = [];
  List<String> trackRequestUserIdList = [];
  int status = 1;
  double latitude = 0;
  double longitude = 0;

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

  String notificationType = "";

  ///Link List
  TextEditingController linkListSearchController = TextEditingController();
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];

  TraceProvider(super.context,
      {required this.country, required this.argument}) {
    searchString.add(ReferenceSearchMode.global.name);
    searchString.add(ReferenceSearchMode.email.name);
    searchString.add(ReferenceSearchMode.mobile.name);
    searchMode = searchString.first;
   // Log.success("Argument are ::- ${argument.type}");
    if (argument.type == 'track-history') {
      getTrackHistory();
      getGlobalUser();
      notificationRead(NotificationType.TRACE_USER_REQUEST_APPROVE.value);
    } else {
      getTrackRequest();
      notificationRead(NotificationType.TRACE_USER_REQUEST.value);
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 3, vsync: vsync);
    tabController.addListener(() {
      searchController.text = "";
      selectedTabIndex = tabController.index;
      searchUser("");
      notifyListeners();
    });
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
                            style: context.textTheme.headlineLarge?.copyWith(
                                color: context.colorScheme.onSecondary),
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

  void getTrackRequest([bool showLoader = true]) {
    processData<List<TrackUser>>(_userRepository.trackRequest(),
        showLoading: showLoader, onSuccess: (response) {
      for (var element in response) {
        trackRequestUserIdList.add(element.userId ?? "");
      }
      trackUserRequest.addAll(response);
      notifyListeners();
    });
  }

  void searchUser(String value) async {
    if (value.isNotEmpty) {
      if (selectedSearchIndex == ReferenceSearchMode.email.index ||
          selectedSearchIndex == ReferenceSearchMode.mobile.index) {
        var searchText = "";
        if (selectedSearchIndex == ReferenceSearchMode.email.index) {
          searchText = value.trim();
        } else {
          searchText = "${country.phoneCode}${value.trim()}";
        }
        await processData<List<SearchUser>>(
            _userRepository.searchUser(
                search: searchText,
                skipIds: pref.userData!.id!), onSuccess: (response) {
          addDataInList(response);
        }, showLoading: true);
      } else if (selectedSearchIndex == ReferenceSearchMode.global.index) {
        //Log.debug("ShowGlobalSearch");
        var searchText = searchController.text.trim();
        searchGlobalUser(searchText);
      }
    } /*else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("please enter search value"),padding: EdgeInsetsDirectional.all(8),),
      );
    }*/
  }

  Future<void> getGlobalUser() async {
    Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;
  }

  Future<void> searchGlobalUser(String name) async {

    print("iiiiiiiiiiiiiiiiiiiiii--------------------------------------------iiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
    if (searchController.text.isNotEmpty) {
      return await processData<List<GlobalUser>>(
          _userRepository.searchGlobalUser(
              skipId: pref.userData?.id ?? "",
              name: name,
              lat: latitude,
              long: longitude), onSuccess: (data) {
        searchHistoryUserList.clear();
        searchRequestUserList.clear();
        if (data.isNotEmpty) {
          //Log.debug("Checking....");
          //Log.debug("CheckUserId: ${trackHistoryUserIdList.contains(data[0].userId)}");
          if (!trackHistoryUserIdList.contains(data[0].userId)) {
            //Log.debug("Checking....");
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
                  withLinkedContact:
                      globalData.locationPermission?.withLinkedContact ?? true,
                  whileUsingApp:
                      globalData.locationPermission?.whileUsingApp ?? true,
                ),
                visibility: VisibilityReq(
                  picture: globalData.visibility?.picture ?? true,
                  status: globalData.visibility?.status ?? true,
                  post: globalData.visibility?.post ?? true,
                  designation: globalData.visibility?.designation ?? true,
                ),
              ),
            );
            searchHistoryUserList.add(searchUser);
            searchRequestUserList.add(searchUser);
          } else if (!trackRequestUserIdList.contains(data[0].userId)) {
            //Log.debug("Checking....");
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
                  withLinkedContact:
                      globalData.locationPermission?.withLinkedContact ?? true,
                  whileUsingApp:
                      globalData.locationPermission?.whileUsingApp ?? true,
                ),
                visibility: VisibilityReq(
                  picture: globalData.visibility?.picture ?? true,
                  status: globalData.visibility?.status ?? true,
                  post: globalData.visibility?.post ?? true,
                  designation: globalData.visibility?.designation ?? true,
                ),
              ),
            );

            searchRequestUserList.add(searchUser);
          }
        }
        if (searchHistoryUserList.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(S.of(context).searchUserAlreadyAddedOrNotFound)),
          );
        }
        notifyListeners();
      });
    }
  }

  void addDataInList(List<SearchUser> response) {
    searchHistoryUserList.clear();
    if (argument.type == 'track-history') {
      //Log.debug("ResponseLength: ${response.length}, SearchLength: ${trackUserHistory.length}");
      if (response.isNotEmpty) {
        //Log.debug("SearchId: ${response[0].sId}");
        if (!trackHistoryUserIdList.contains(response[0].sId)) {
          searchHistoryUserList.add(response[0]);
        }
      }
      if (searchHistoryUserList.isEmpty) {
        //searchController.text = "";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(S.of(context).searchUserAlreadyAddedOrNotFound)),
        );
      }
    } else {
      //Log.debug("ResponseLength: ${response.length}, SearchLength: ${trackUserRequest.length}");
      if (response.isNotEmpty) {
        //Log.debug("SearchId: ${response[0].sId}");
        if (!trackRequestUserIdList.contains(response[0].sId)) {
          searchRequestUserList.add(response[0]);
        }
      }
      if (searchRequestUserList.isEmpty) {
        //searchController.text = "";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(S.of(context).searchUserAlreadyAddedOrNotFound)),
        );
      }
      //searchRequestUserList.addAll(response);
    }
    notifyListeners();
  }

  void getTrackHistory([bool showLoader = true]) async {
    return await processData<List<TrackUser>>(_userRepository.trackHistory(),
        showLoading: showLoader, onSuccess: (response) {
      trackUserHistory.addAll(response);
      for (var element in response) {
        trackHistoryUserIdList.add(element.userId ?? "");
      }
      //Log.debug("GetTrackListLength: ${trackUserHistory.length}");
      for (var element in trackUserHistory) {
        DateTime y = DateTime.parse(element.createdAt!);
        date = DateFormat('dd-MM-yyyy');
        formatted = date!.format(y);
        element.formattedDate = formatted;
      }
      getLinkedList(showLoader);
      getContacts();
      notifyListeners();
    });
  }

  Future<void> onTapReject(String id, int index) async {
    return await processData(_userRepository.acceptReject(id: id, status: 2),
        onSuccess: (response) {
      trackUserRequest.removeAt(index);
      notifyListeners();
    });
  }

  Future<void> onTapDeleteRequest(String id) async {
    return await processData(_userRepository.acceptReject(id: id, status: 2),
        onSuccess: (response) {
      searchRequestUserList.clear();
      trackUserRequest.clear();
      getTrackRequest();
      notifyListeners();
    });
  }

  Future<void> onTapHistoryReject(String id, int index) async {
    return await processData(_userRepository.acceptReject(id: id, status: 2),
        onSuccess: (response) {
      trackUserHistory.removeAt(index);
      notifyListeners();
    });
  }

  Future<void> onTapAccept(String id, int index) async {
    return await processData(_userRepository.acceptReject(id: id, status: 1),
        onSuccess: (response) {
      // trackUserRequest.removeAt(index);
      trackUserRequest[index].status = 1;
      notifyListeners();
    });
  }

  showSTraceLocationDialog(String id) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).trackLocation,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    S.of(context).areYouWantToTrackMoreUser,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  DropdownButtonFormField<int>(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: context.colorScheme.outline, width: 1),
                          borderRadius: BorderRadius.circular(8)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: context.colorScheme.outline, width: 1),
                          borderRadius: BorderRadius.circular(8)),
                      filled: true,
                    ),
                    items:
                        <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].map((int value) {
                      return DropdownMenuItem<int>(
                        value: value,
                        child: Text(
                          "$value",
                          style: context.textTheme.labelSmall?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.onSurfaceVariant),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      status = value!;
                    },
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            manageListAndController();
                          },
                          style: OutlinedButton.styleFrom(
                              backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S.of(context).btnCancel),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            onTapYes(id);
                            Navigator.of(context).pop();
                          },
                          child: Text(S.of(context).btnContinue),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  onTapYes(String id) async {
    return await processData(
        _userRepository.traceUserRequest(id: id, status: status),
        onSuccess: (response) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("request successfully sent")),
      );
      manageListAndController();
      notifyListeners();
    });
  }

  void viewOtherProfile(String userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userId));
  }

  onTapRequest(String id) async {
    await processData<dynamic>(_userRepository.trackUser(id),
        onSuccess: (response) {
      if (response['userTrace'] == 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(S.of(context).youAreAlreadyLinkedWithThisUser)),
        );
      } else if (response['userTrace'] == 2) {
        showSTraceLocationDialog(id);
      } else if (response['userTrace'] == 1) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response["message"])),
        );
        searchController.text = "";
        context.hideKeyboard();
        searchClear("");
      } else {
        manageListAndController();
      }
    }, onFailure: (message) {
      // manageListAndController();
    });

    /*if (argument.type == 'track-history') {
      await processData<dynamic>(_userRepository.trackUser(id), onSuccess: (response) {
        if (response['userTrace'] == 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).youAreAlreadyLinkedWithThisUser)),
          );
        } else if (response['userTrace'] == 2) {
          showSTraceLocationDialog(id);
        }
        manageListAndController();
      }, onFailure: (message) {
        // manageListAndController();
      });
    } else {
      await processData<dynamic>(_userRepository.trackUser(id), onSuccess: (response) {
        if (response['userTrace'] == 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).youAreAlreadyLinkedWithThisUser)),
          );
        }
        manageListAndController();
        getTrackRequest();
      });
    }*/
    notifyListeners();
  }

  manageListAndController() {
    searchController.text = "";
    context.hideKeyboard();
    if (argument.type == 'track-history') {
      searchHistoryUserList.clear();
      trackUserHistory.clear();
      getTrackHistory();
    } else {
      searchRequestUserList.clear();
      trackUserRequest.clear();
      getTrackRequest();
    }
  }

  searchClear(String? value) {
    if (value!.isEmpty) {
      if (argument.type == 'track-history') {
        searchHistoryUserList.clear();
        trackUserHistory.clear();
        getTrackHistory(false);
      } else {
        searchRequestUserList.clear();
        trackUserRequest.clear();
        getTrackRequest(false);
      }
    }
  }

  deleteTraceUser(String id) async {
    if (argument.type == "track-history") {
      showDialog(
        context: context,
        builder: (ctx) => AppDialog(
          title: S.of(context).titleDeleteTracking,
          subTitle: S.of(context).areYouSureYouWantToDeleteTracking,
          positiveButton: AppDialogButton(
              label: S.of(context).btnCancel,
              onPressed: () {
                Navigator.pop(context);
              }),
          negativeButton: AppDialogButton(
              label: S.of(context).delete,
              onPressed: () {
                Navigator.pop(context);
                callDeleteTraceUserAPI(id);
              }),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AppDialog(
          title: S.of(context).titleTrackUserDelete,
          subTitle: S.of(context).areYouSureWantToDeleteUser,
          positiveButton: AppDialogButton(
              label: S.of(context).btnCancel,
              onPressed: () {
                Navigator.pop(context);
              }),
          negativeButton: AppDialogButton(
              label: S.of(context).delete,
              onPressed: () {
                Navigator.pop(context);
                callDeleteTraceUserAPI(id);
              }),
        ),
      );
    }
  }

  callDeleteTraceUserAPI(String id) async {
    await processData(_userRepository.deleteTraceUser(id: id),
        onSuccess: (data) {
      if (argument.type == 'track-history') {
        searchHistoryUserList.clear();
        trackUserHistory.clear();
        getTrackHistory();
      } else {
        searchRequestUserList.clear();
        trackUserRequest.clear();
        getTrackRequest();
      }
    });
  }

  void openOtherUserProfile(String userID) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userID));
  }

  ///Link list start
  void getLinkedList([bool showLoader = true]) {
    var id =
        "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      showLoading: showLoader,
      onSuccess: (data) {
        // linkedListData = List<LinkedListResponse>.from(data);
        linkedListData = List<LinkedListResponse>.from(data
            .where((element) =>
                element.friendStatus != 1 &&
                element.friendStatus != 2 &&
                (element.businessName ?? "").isEmpty)
            .toList());
        for (var linkedElement in linkedListData) {
          for (var trackHistoryElement in trackUserHistory) {
            // //Log.debug(
            //     "ReferenceUserId: ${referenceElement.userId}, ReferenceUserName: ${referenceElement.userName}, LinkedUserId: ${linkedElement.id}, LinkedUserName: ${linkedElement.name}");
            if (linkedElement.id == trackHistoryElement.userId) {
              linkedElement.trackStatus = trackHistoryElement.status ?? 0;
              linkedElement.requestId = trackHistoryElement.sId;
            }
          }
        }

        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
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

  /// Link list End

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
      for (var trackHistoryElement in trackUserHistory) {
        //Log.debug(
            "ReferenceUserId: ${trackHistoryElement.userId}, ReferenceRequestId: ${trackHistoryElement.fullName}, BeemzUserID: ${beemzUserElement.userId}, BeemzUserName: ${beemzUserElement.name}");
        if (beemzUserElement.userId == trackHistoryElement.userId) {
          //Log.debug("MatchedUserStatus: ${trackHistoryElement.status},${trackHistoryElement.fullName}");
          beemzUserElement.trackStatus = trackHistoryElement.status ?? 0;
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
              trackStatus: beemzUserElement.trackStatus,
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
                email: (email).isEmpty ? null : email));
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

    for (var beemzUserElement in beemzUserList) {
      for (var trackHistoryElement in trackUserHistory) {
        //Log.debug(
        // "ReferenceUserId: ${trackHistoryElement.userId}, ReferenceRequestId: ${trackHistoryElement.fullName}, BeemzUserID: ${beemzUserElement.userId}, BeemzUserName: ${beemzUserElement.name}");
        if (beemzUserElement.userId == trackHistoryElement.userId) {
          //Log.debug("MatchedUserStatus: ${trackHistoryElement.status},${trackHistoryElement.fullName}");
          beemzUserElement.trackStatus = trackHistoryElement.status ?? 0;
          beemzUserElement.requestId = trackHistoryElement.sId;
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
              permissions: beemzUserElement.permissions,
              trackStatus: beemzUserElement.trackStatus,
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
              mobile: beemzUserElement.mobile,
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: duplicateElement.email ?? "",
              trackStatus: beemzUserElement.trackStatus,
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

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    notifyListeners();

    if (addContactData != null) {
      //Log.debug("GetAddContactData: ${addContactData?.name}, ${addContactData?.mobile}");
      SyncContactDataResponse? getAddedContact;

      if (beemzUserList.isNotEmpty) {
        getAddedContact = beemzUserList.firstWhere((element) =>
            element.mobile == addContactData?.mobile &&
            element.name == addContactData?.name);
      }

      if (getAddedContact != null) {
        var index = beemzUserList
            .indexWhere((element) => getAddedContact?.userId == element.userId);
        if (index != -1) {
          onTapRequest(beemzUserList[index].userId ?? "");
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
      var list = beemzUserList
          .where((e) =>
              e.name.toLowerCase().contains(value.toLowerCase()) ||
              e.mobile.contains(value))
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
        addContactData = AddContactData(
            name: name,
            mobile: mobileNumber,
            email: contactEmailController.text.trim().toString());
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
          ////Log.debug("CheckAddedContact: ${value.toJson()}");
          getContactAndCallApi();
          notifyListeners();
        });
      }
    }
  }

  void openLiveLocation(int index) {
    //if (!(pref.userData?.permissions?.location.notShared ?? false)) {
    /*if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        !(trackUserHistory[index].permissions?.location.notShared ?? false)) {*/
    var name = "";
    var userId = "";
    var userImage = "";
    if (selectedTabIndex == 0) {
      if (searchHistoryUserList.isEmpty) {
        var trackData = trackUserHistory[index];
        name = trackData.fullName ?? trackData.userName ?? "";
        userId = trackData.userId ?? "";
        userImage = trackData.image ?? "";
      }
    } else if (selectedTabIndex == 1) {
      var linkData = linkedListSearchData[index];
      name = linkData.name ?? linkData.userName ?? "";
      userId = linkData.id;
      userImage = linkData.image ?? "";
    } else if (selectedTabIndex == 2) {
      var contactData = beemzSearchList[index];
      name = contactData.name;
      userId = contactData.userId ?? "";
      userImage = contactData.image ?? "";
    }

    Navigator.of(context)
        .pushNamed(MyLocationMapView.routeName,
            arguments: LocationMapArgument(
              myData: [],
              type: 'liveLocation',
              name: name,
              userId: userId,
              userImage: userImage,
            ))
        .then((value) {
      // //Log.debug(value);
      if (value != null && value == false) {
        showDialog(
          context: context,
          builder: (ctx) => AppDialog(
            title: S.of(context).liveLocation,
            subTitle: S.of(context).locationIsNotAvailable,
            positiveButton: AppDialogButton(
                label: "okay",
                onPressed: () {
                  Navigator.of(context).pop();
                }),
          ),
        );
      }
    });
    /*} else {
      if ((pref.userData?.permissions?.location.notShared ?? false)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${trackUserHistory[index].fullName} ${S.of(context).locationPermissionIsDisabled}")),
        );
      }
    }*/
  }

  ///Phone contacts end

  void openNavigateView(
      {required double lat, required double long, required int index}) {
    /*Navigator.of(context).pushNamed(
      MapRouteView.routeName,
      arguments: MapRouteArgument(
        source: LatLng(pref.currentLocation?.latitude ?? 0, pref.currentLocation?.longitude ?? 0),
        destination: LatLng(lat, long),
      ),
    );*/

    if (!(pref.userData?.permissions?.location.notShared ??
        false) /* && !(trackUserHistory[index].permissions?.location.notShared ?? false)*/) {
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
          source: LatLng(pref.currentLocation?.latitude ?? 0,
              pref.currentLocation?.longitude ?? 0),
          destination: LatLng(lat, long),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
      /*if(!(trackUserHistory[index].permissions?.location.notShared ?? false)){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${trackUserHistory[index].userName} ${S.of(context).locationPermissionIsDisabled}")),
        );
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
        );
      }*/
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void notificationRead(String types) {
    processData<dynamic>(_userRepository.readAllNotificationByType(types),
        onSuccess: (response) async {
      notificationType = types;
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(
          data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == types) {
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
      notifyListeners();
    });
  }

  Future<bool> updateCount() async {
    Navigator.pop(context, notificationType);
    return true;
  }
}

class TrackArgument {
  String type;

  TrackArgument({required this.type});
}
