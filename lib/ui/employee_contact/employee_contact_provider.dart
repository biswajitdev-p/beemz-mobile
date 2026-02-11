part of 'employee_contact_view.dart';

class EmployeeContactProvider extends BaseProvider {
  TextEditingController marketingController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];
  List<SyncContactDataResponse> inviteUserList = [];
  List<SyncContactDataResponse> inviteUserSearchList = [];
  List<String> selectedDays = [];
  List<Days> days = [];
  late TabController tabController;
  TextEditingController searchController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  Country country = CountryPickerUtils.getCountryByPhoneCode("27");
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  List<Contact> contacts = [];
  final BusinessData? businessId;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  bool? isActive;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  BusinessAddress? businessAddress;
  List<BusinessAddress> addressList = [];
  String startTimeText = '';
  String endTimeText = '';
  String selectedBranch = '';
  bool isLoading = false;

  List<UserSuggestionModel> employeeSuggestionList = [];
  List<UserSuggestionModel> employeeSuggestionSearchList = [];

  String startUtcTimeText = '';
  String endUtcTimeText = '';

  AddContactData? addContactData;

  int requestEmployeeSelect = 0;

  EmployeeContactProvider(super.context, this.businessId) {
    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    debugPrint('beemzSearchList------------------>>>>>>> ${beemzSearchList}');

    setDefaultTime();
    Timer.run(() {
      // getContactsAPI();
      showSyncContactDialog();
    });
    getAllAddresses();
    getUserList();
  }

  userLink(int index) {
    var beemzUserData = beemzSearchList[index];
    if (beemzUserData.isLinked == 0 || beemzUserData.isLinked == 4) {
      showDialog(
          context: context,
          builder: (_) {
            return Dialog(
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                child: EmployeeRequestDialog(
                  tabIndex: tabController.index.round(),
                  userName: beemzUserData.name,
                  name: beemzUserData.name,
                  userId: beemzUserData.userId ?? "",
                  image: beemzUserData.image ?? "",
                ));
          });
    }
  }

  void getAllAddresses() {
    addressList.clear();
    processData<List<BusinessAddress>>(
        _authRepository.getAllBusinessAddresses(id: businessId?.id ?? ""),
        onSuccess: (data) {
      businessAddress = data[0];
      selectedBranch = data[0].id ?? "";
      addressList.addAll(data);
      addressList.sort((a, b) {
        if (b.primaryAddress) {
          return 1;
        }
        return -1;
      });
      notifyListeners();
    });
  }

  void searchUser(String value) {
    if (tabController.index.round() == 0) {
      if (value.isNullOrEmpty) {
        employeeSuggestionSearchList =
            List<UserSuggestionModel>.from(employeeSuggestionList);
      } else {
        employeeSuggestionSearchList.clear();
        var list = employeeSuggestionList
            .where((e) =>
                (e.name ?? "").toLowerCase().contains(value.toLowerCase()) ||
                (e.fullName ?? "").contains(value))
            .toList();
        employeeSuggestionSearchList = list;
      }
    } else if (tabController.index.round() == 1) {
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
    } else {
      if (value.isNullOrEmpty) {
        inviteUserSearchList =
            List<SyncContactDataResponse>.from(inviteUserList);
      } else {
        inviteUserSearchList.clear();
        var list = inviteUserList
            .where((e) =>
                e.name.toLowerCase().contains(value.toLowerCase()) ||
                e.mobile.contains(value))
            .toList();
        inviteUserSearchList = list;
      }
    }

    notifyListeners();
  }

  Future getContactsAPI() async {
    debugPrint('111111111111111------------------>>>>>>> ');
    debugPrint('22222222222222------------------>>>>>>> ${((pref.phoneContactData?.apiContactList ?? []).isNotEmpty &&
        (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty)}');
    debugPrint('333333333------------------>>>>>>>${pref.phoneContactData?.phoneContactList
        .distinctBy((u) => u.mobile)
        .toList()} ');
    debugPrint('444444444411111111------------------>>>>>>>${pref.phoneContactData?.apiContactList}');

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
      showSyncContactDialog();
      //getContactAndCallApi();
    }
  }

  void getContactAndCallApi() async {
    // Log.debug(
        // "PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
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
          // Log.debug("GetEmail: ${element.emails.first.address}");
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
                name: element.displayName.isNullOrEmpty
                    ? number.replaceAll(" ", "")
                    : element.displayName));
          }
        }
      }
      // Log.debug("EmailListLength: ${emailList.length}");
      // Log.debug("ContactListLength: ${contactList.length}");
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
          businessId: pref.userData?.businessId,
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
    debugPrint('4444444444------------------>>>>>>>');

    isLoading = false;
    beemzUserList.clear();
    inviteUserList.clear();

    debugPrint('phoneContactList------------------>>>>>>>${phoneContactList.length}');

    for (var element in phoneContactList) {
      var apiList = apiContactList
          .where((apiElement) => (apiElement.mobile == element.mobile))
          .toList();
      debugPrint('apiList------------------>>>>>>>${apiList.length}');

      if (apiList.isEmpty) {
        inviteUserList.add(SyncContactDataResponse(
            mobile: element.mobile ?? "", name: element.name ?? ""));
      } else {
        beemzUserList.add(apiList.first);
        debugPrint('beemzUserList------------11111111------>>>>>>> ${beemzUserList}');

      }
    }

    for (var element in emailList) {
      var apiList = apiContactList
          .where((apiElement) => (apiElement.email == element.email))
          .toList();
      if (apiList.isEmpty) {
        var inviteIndex = inviteUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          inviteUserList[inviteIndex].email = element.email ?? "";
        } else {
          inviteUserList.add(SyncContactDataResponse(
              name: element.name ?? "", email: element.email ?? ""));
        }
      } else {
        var inviteIndex = beemzUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(apiList.first);
          debugPrint('beemzUserList------------2222222------>>>>>>> ${beemzUserList}');

        }
      }
    }

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();
    debugPrint('beemzUserList------------33333333------>>>>>>> ${beemzUserList}');

    inviteUserList = inviteUserList.distinctBy((u) => u.name).toList();

    List<SyncContactDataResponse> newInviteList = [];
    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateContactList.isNotEmpty) {
      for (var duplicateElement in duplicateContactList) {
        for (var inviteElement in inviteUserList) {
          if ((duplicateElement.mobile == inviteElement.mobile &&
              duplicateElement.name != inviteElement.name)) {
            newInviteList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              email: duplicateElement.email ?? "",
            ));
          }
        }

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
                isProfileComplete: beemzUserElement.isProfileComplete));
          }
        }
      }
    }

    if (duplicateEmailList.isNotEmpty) {
      for (var duplicateElement in duplicateEmailList) {
        for (var inviteElement in inviteUserList) {
          if ((duplicateElement.email == inviteElement.email &&
              duplicateElement.name != inviteElement.name)) {
            newInviteList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              email: duplicateElement.email ?? "",
            ));
          }
        }

        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.email == beemzUserElement.email &&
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
                isProfileComplete: beemzUserElement.isProfileComplete));
          }
        }
      }
    }

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();
    newInviteList = newInviteList.distinctBy((u) => u.name).toList();

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)
      ..addAll(newBeemzUserList);
    inviteUserList = List<SyncContactDataResponse>.from(inviteUserList)
      ..addAll(newInviteList);

    beemzUserList
        .removeWhere((element) => element.mobile == pref.userData?.mobile);
    inviteUserList
        .removeWhere((element) => element.mobile == pref.userData?.mobile);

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

    if (addContactData != null) {
      // Log.debug(
          // "GetAddContactData: ${addContactData?.name}, ${addContactData?.mobile}");
      SyncContactDataResponse? getAddedContact;

      if (beemzUserList.isNotEmpty) {
        var index = beemzUserList
            .indexWhere((element) => element.mobile == addContactData?.mobile);
        if(index != -1){
          getAddedContact = beemzUserList[index];
        }
      }

      if (getAddedContact != null) {
        var index = beemzUserList.indexWhere((element) =>
            element.mobile == getAddedContact?.mobile &&
            element.name.trim() == getAddedContact?.name.trim());
        if (index != -1) {
          showDialog(
              context: context,
              builder: (_) {
                return ChangeNotifierProvider.value(
                  value: this,
                  child: Consumer<EmployeeContactProvider>(
                      builder: (context, provider, _) {
                    return Dialog(
                        insetPadding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        child: EmployeeRequestDialog(
                          tabIndex: tabController.index.round(),
                          userName: beemzUserList[index].name,
                          name: beemzUserList[index].name,
                          userId: beemzUserList[index].userId ?? "",
                          image: beemzUserList[index].image ?? "",
                        ));
                  }),
                );
              });
        }
      }

      // Log.debug("GetAddedContactData: ${getAddedContact?.toJson()}");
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

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 3, vsync: vsync);
    tabController.addListener(() {
      searchController.text = "";
      searchUser("");
    });
  }

  /*void openOtherUserProfile(SyncContactDataResponse contactUserData) {
    Navigator.of(context)
        .pushNamed(OtherProfileView.routeName, arguments: OtherDataArguments(userId: contactUserData.userId ?? ""));
  }*/

  Future<void> selectTime({required String type}) async {
    context.hideKeyboard();
    TimeOfDay? picked = await showTimePicker(
      initialEntryMode: TimePickerEntryMode.dial,
      context: context,
      initialTime: type == 'first' ? startTime! : endTime!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (picked != null) {
     // print(picked);
      if (type == 'first') {
        startTime = picked;
        // startTimeController.text = changeDateFormat(picked);
        startTimeController.text = changeStartDateFormat(picked);
    //    print("object");
        notifyListeners();
      } else {
        endTime = picked;
        // endTimeController.text = changeDateFormat(picked);
        endTimeController.text = changeEndDateFormat(picked);
       // print("fg");
        notifyListeners();
      }
    }
  }

commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }
  String changeStartDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    DateTime utcDate = tempDate.toUtc();

    var dateFormat = DateFormat("hh:mm a"); // you can change the format here
    startUtcTimeText = utcDate.toIso8601String();
    // Log.debug("Utc Start Date ::- $startUtcTimeText");
    // Log.debug("Local Start Date ::- ${dateFormat.format(tempDate)}");
    return dateFormat.format(tempDate);
  }

  String changeEndDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var dateFormat = DateFormat("hh:mm a"); // you can change the format here
    endUtcTimeText = utcDate.toIso8601String();
    // Log.debug("Utc End Date ::- $endUtcTimeText");
    // Log.debug("Local End Date ::- ${dateFormat.format(tempDate)}");
    return dateFormat.format(tempDate);
  }

  onTapConfirm({required String userId, required int tabIndex}) {
    if (marketingController.text.trim().isNullOrEmpty) {
      commonSnackBar(S.of(context).pleaseSelectDesignation);
     
      return;
    }
    if (startTimeController.text.isEmpty || endTimeController.text.isEmpty) {
         commonSnackBar(S.of(context).pleaseSelectProperTime);
     
      return;
    }
    var data = AddEmployeeRequest(
        employeeId: userId,
        designation: marketingController.text.trim(),
        businessBranch: selectedBranch,
        // workHours: WorkHour(startTime: startTimeController.text, endTime: endTimeController.text),
        workHours:
            WorkHour(startTime: startUtcTimeText, endTime: endUtcTimeText),
        workDays: selectedDays);
    // Log.debug("GetEmployeeRequestJson: ${data.toJson()}");

    startTimeController.text = S.of(context).decStartTime;
    endTimeController.text = S.of(context).decEndTime;
    marketingController.text = "";
    setDefaultTime();
    Navigator.of(context).pop();
    processData<dynamic>(
      _authRepository.addEmployee(data, businessId?.id ?? ""),
      onSuccess: (data) {
   print("GetTabIndex9999999999999999999999999999999999999999999999999999999999: $tabIndex");
        pref.businessData = pref.businessData?.copyWith(addEmpUsed: (pref.businessData?.addEmpUsed ?? 0)+ 1);
        getUserList();
        getContactAndCallApi();
        /*if (tabIndex == 0) {
          employeeSuggestionList.clear();
          employeeSuggestionSearchList.clear();
          getUserList();
        } else if (tabIndex == 1) {
          beemzSearchList.clear();
          beemzUserList.clear();
          getContacts();
        }*/
      },
    );
  }

  Future<void> addContact() async {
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
        isLoading = true;
        searchController.text = "";
        getContactAndCallApi();
        notifyListeners();
      });
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void openOtherUserProfile(String userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userId));
  }

  void getUserList() {
    processData<List<UserSuggestionModel>>(
      _authRepository.getBusinessUserSuggestionList(businessId?.id ?? ""),
      onSuccess: (data) {
        employeeSuggestionList = List<UserSuggestionModel>.from(data);
        employeeSuggestionSearchList = List<UserSuggestionModel>.from(data);
        debugPrint('employeeSuggestionList------------------>>>>>>> ${employeeSuggestionList}');
        debugPrint('employeeSuggestionSearchList------------------>>>>>>> ${employeeSuggestionSearchList}');
        notifyListeners();
      },
    );
  }

  void onTapDaySelect(int index) {
    days[index].isSelect = !days[index].isSelect;
    if (days[index].isSelect) {
      selectedDays.add(days[index].selectedName);
    } else {
      selectedDays.remove(days[index].selectedName);
    }
    notifyListeners();
  }

  void setDefaultTime() {
    startTime = TimeOfDay.now();
    endTime = TimeOfDay.now();

    days = [
      Days(id: 1, isSelect: true, selectedName: "Su", name: "S"),
      Days(id: 2, isSelect: true, selectedName: "Mo", name: "M"),
      Days(id: 3, isSelect: true, selectedName: "Tu", name: "T"),
      Days(id: 4, isSelect: true, selectedName: "We", name: "W"),
      Days(id: 5, isSelect: true, selectedName: "Th", name: "T"),
      Days(id: 6, isSelect: true, selectedName: "Fr", name: "F"),
      Days(id: 7, isSelect: true, selectedName: "Sa", name: "S"),
    ];

    selectedDays = List<String>.from(days.map((e) => e.selectedName));

    notifyListeners();
  }

  void showEmpRequest() {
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
                    "add new employee?",
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    "select additional number of employee for business.",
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
                      requestEmployeeSelect = value!;
                      notifyListeners();
                    },
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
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
                            Navigator.of(context).pop();
                            reqAdditionalEmployee();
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

  void reqAdditionalEmployee() {
    processData(
      _authRepository.reqEmployeeLinkLimit(
          businessId: pref.userData?.businessId ?? "",
          data: {"requestedEmployee": requestEmployeeSelect}),
      onSuccess: (data) {},
    );
  }
}

class Days {
  int id;
  String name;
  String selectedName;
  bool isSelect;

  Days(
      {required this.id,
      required this.name,
      this.isSelect = false,
      required this.selectedName});
}

class AddContactData {
  final String name;
  final String? email;
  final String? mobile;

  const AddContactData({
    required this.name,
    this.email,
    this.mobile,
  });
}


// https://api.beemxyz.com/business/address
// https://api.beemxyz.com/employee/users
// https://api.beemxyz.com/user/friends/contacts
// https://api.beemxyz.com/uploads/images/