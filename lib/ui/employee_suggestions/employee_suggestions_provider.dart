part of 'employee_suggestions_view.dart';

class EmployeeSuggestionProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  TextEditingController marketingController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  bool? isActive;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  String? selectedBusinessLocation;
  List<String> selectedDays = [];
  List<Days> days = [
    Days(id: 1, isSelect: true, selectedName: "Su", name: "S"),
    Days(id: 2, isSelect: true, selectedName: "Mo", name: "M"),
    Days(id: 3, isSelect: true, selectedName: "Tu", name: "T"),
    Days(id: 4, isSelect: true, selectedName: "We", name: "W"),
    Days(id: 5, isSelect: true, selectedName: "Th", name: "T"),
    Days(id: 6, isSelect: true, selectedName: "Fr", name: "F"),
    Days(id: 7, isSelect: true, selectedName: "Sa", name: "S"),
  ];

  String startTimeText = '';
  String endTimeText = '';
  List<BusinessAddress> addressList = [];
  BusinessAddress? businessAddress;
  List<UserSuggestionModel> employeeSuggestionList = [];
  List<UserSuggestionModel> employeeSuggestionSearchList = [];
  String selectedBranch = '';
  List<AddEmployeeResponse> assignEmployee = [];
  MaterialLocalizations? localizations;

  String? businessAdvertisementFilePath;
  String? businessAdvertisementFilePathThumb;
  final BusinessData? businessId;

  EmployeeSuggestionProvider(super.context, this.businessId) {
    getUserList();
    startTime = TimeOfDay.now();
    endTime = TimeOfDay.now();
    //Timer.run(() => getAllEmployee());
    getAllAddresses();
  }

  void getUserList() {
    processData<List<UserSuggestionModel>>(
      _authRepository.getBusinessUserSuggestionList(businessId?.id ?? ""),
      onSuccess: (data) {
        employeeSuggestionList = List<UserSuggestionModel>.from(data);
        employeeSuggestionSearchList = List<UserSuggestionModel>.from(data);
        notifyListeners();
      },
    );
  }

  void getAllAddresses() {
    addressList.clear();
    processData<List<BusinessAddress>>(_authRepository.getAllBusinessAddresses(id: businessId?.id ?? ""), onSuccess: (data) {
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

  void removeEmployeeSuggestion(int index) {
    /*var listValue = List<AddEmployeeResponse>.from(assignEmployee);
    var deletedItem = listValue[index];
    assignEmployee.remove(listValue[index]);*/

    //print("assignEmployee[index].id => ${assignEmployee[index].id}");
   processData<dynamic>(
      _authRepository.deleteEmployee(
        employeeId: assignEmployee[index].id ?? "",
        businessId: pref.businessData?.id ?? "",
      ),
      onSuccess: (data) {
        assignEmployee.removeAt(index);
        getAllEmployee();
      },
    );
    notifyListeners();
  }

  void authorisedSuggestion(int index) {
   // print("assignEmployeeId => ${assignEmployee[index].id}");
  //  print("BusinessId => ${pref.businessData?.id}");
    processData<dynamic>(
      _authRepository.authorisedEmployee(
        employeeId: assignEmployee[index].id ?? "",
        businessId: pref.businessData?.id ?? "",
      ),
      onSuccess: (data) {
        assignEmployee[index].authorized = assignEmployee[index].authorized == 1 ? 0 : 1;
        notifyListeners();
      },
    );
  }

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
      //print(picked);
      if (type == 'first') {
        startTime = picked;
        startTimeController.text = changeDateFormat(picked);
       // print("object");
        notifyListeners();
      } else {
        endTime = picked;
        endTimeController.text = changeDateFormat(picked);
       // print("fg");
        notifyListeners();
      }
    }
  }

  String changeDateFormat(TimeOfDay picked) {
    DateTime tempDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}");
    var dateFormat = DateFormat("hh:mm a"); // you can change the format here
   // print(dateFormat.format(tempDate));
    return dateFormat.format(tempDate);
  }

  onTapConfirm(UserSuggestionModel userData) {
    if (marketingController.text.trim().isNullOrEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).pleaseSelectDesignation)),
      );
      return;
    }
    if (startTimeController.text.isEmpty || endTimeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).pleaseSelectProperTime)),
      );
      return;
    }
    if (selectedDays.isNullOrEmpty) {
      for (var element in days) {
        selectedDays.add(element.selectedName);
      }
    }
    var data = AddEmployeeRequest(
        employeeId: userData.id ?? "",
        designation: marketingController.text.trim(),
        businessBranch: selectedBranch,
        workHours: WorkHour(startTime: startTimeController.text, endTime: endTimeController.text),
        workDays: selectedDays);

    startTimeController.text = S.of(context).decStartTime;
    endTimeController.text = S.of(context).decEndTime;
    marketingController.text = "";
    Navigator.of(context).pop();
    processData<dynamic>(
      _authRepository.addEmployee(data, businessId?.id ?? ""),
      onSuccess: (data) {
        getUserList();
        //getAllEmployee();
      },
    );
  }

  void getAllEmployee() {
    processData<List<AddEmployeeResponse>>(
      _authRepository.employeeList(businessId?.id ?? ""),
      onSuccess: (data) {
        assignEmployee = List<AddEmployeeResponse>.from(data);

       // print("DATA UPPER => $data");
        notifyListeners();
      },
    );
  }

  showCompleteProfileDialog() {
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
                    S.of(context).titleDeleteEmployee,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    S.of(context).areYouSureYouWantToDeleteThisEmployee,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S.of(context).btnDelete),
                        ),
                      ),
                      const Gap(12),
                      Expanded(child: ElevatedButton(onPressed: () {}, child: Text(S.of(context).btnCancel)))
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  void openOtherUserProfile(String userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: userId));
  }

  void openEmployeeAvailability(AddEmployeeResponse employee) {
    Navigator.of(context)
        .pushNamed(EmployeeAvailabilityView.routeName, arguments: AvailableEmployee(employee: employee, businessId: businessId?.id))
        .then((value) {
      if (value == true) {
        getAllEmployee();
      }
      notifyListeners();
    });
  }

  void onSearch(String value) {
    if (value.isNullOrEmpty) {
      employeeSuggestionSearchList = List<UserSuggestionModel>.from(employeeSuggestionList);
    } else {
      employeeSuggestionSearchList.clear();
      var list = employeeSuggestionList
          .where((e) => (e.name ?? "").toLowerCase().contains(value.toLowerCase()) || (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      employeeSuggestionSearchList = List<UserSuggestionModel>.from(list);
    }
    notifyListeners();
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

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }
}
