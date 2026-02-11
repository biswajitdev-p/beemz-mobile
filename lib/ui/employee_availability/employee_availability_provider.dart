part of 'employee_availability_view.dart';

class EmployeeAvailabilityProvider extends BaseProvider {
  AddEmployeeResponse response = AddEmployeeResponse();

  bool authorizedSwitch = false;
  bool availableSwitch = false;
  final key = GlobalKey<FormState>();
  String? startedDate;
  String? endDate;
  String id = "";
  String businessId = "";
  String startUtcTimeText = '';
  String endUtcTimeText = '';
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  int? authorized;
  List<String> workDay = [];
  final DateRangePickerController datePickerController = DateRangePickerController();

  // List<String> selectedDays = [];
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  List<Days> days = [
    Days(id: 1, selectedName: "Su", name: "S"),
    Days(id: 2, selectedName: "Mo", name: "M"),
    Days(id: 3, selectedName: "Tu", name: "T"),
    Days(id: 4, selectedName: "We", name: "W"),
    Days(id: 5, selectedName: "Th", name: "T"),
    Days(id: 6, selectedName: "Fr", name: "F"),
    Days(id: 7, selectedName: "Sa", name: "S"),
  ];

  TextEditingController reasonController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController designationController = TextEditingController();

  List<BusinessAddress> addressList = [];
  String selectedBranch = '';
  BusinessAddress? businessAddress;
  AvailableEmployee employeeBusinessData;

  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  EmployeeAvailabilityProvider(super.context, this.employeeBusinessData) {
    // Log.debug("EmployeeBusinessData: ${employeeBusinessData.employee.toJson()}");

    /*selectedBranch = employeeBusinessData.employee.businessBranch ?? "";
    Log.debug("GetSelectedBranchId: $selectedBranch");
    if (!employeeBusinessData.employee.isFromEmployee) {
      getAllAddresses();
    }*/
    designationController.text = employeeBusinessData.employee.designation ?? "";
    if (employeeBusinessData.employee.workHours != null) {
      if (employeeBusinessData.employee.workHours?.startTime != null && employeeBusinessData.employee.workHours?.endTime != null) {
        DateTime startDate = DateTime.parse(employeeBusinessData.employee.workHours!.startTime!).toLocal();
        DateTime startUtcDate = DateTime.parse(employeeBusinessData.employee.workHours!.startTime!).toUtc();
        var startFormat = DateFormat("hh:mm a"); // you can change the format here
        // Log.debug("start Time ${startFormat.format(startDate)}");
        startTimeController.text = startFormat.format(startDate);
        // startUtcTimeText = startFormat.format(startUtcDate);
        startUtcTimeText = startUtcDate.toIso8601String();

        DateTime endDate = DateTime.parse(employeeBusinessData.employee.workHours!.endTime!).toLocal();
        DateTime endUtcDate = DateTime.parse(employeeBusinessData.employee.workHours!.endTime!).toUtc();
        var endFormat = DateFormat("hh:mm a"); // you can change the format here
        // Log.debug("end Time ${endFormat.format(endDate)}");
        endTimeController.text = endFormat.format(endDate);
        // endUtcTimeText = startFormat.format(endUtcDate);
        endUtcTimeText = endUtcDate.toIso8601String();
      }
    }
    if (employeeBusinessData.employee.workDays.isNotEmpty) {
      for (var workDaysElement in employeeBusinessData.employee.workDays) {
        for (var element in days) {
          if (element.selectedName == workDaysElement) {
            /*workDaysElement = element.name ?? "";
              workDay.add(workDaysElement);
              element.isSelect = true;*/
            element.isSelect = true;
          }
        }
      }
    }
    startTime = TimeOfDay.now();
    endTime = TimeOfDay.now();
    getAllAddresses();
  }

  void availableSwitchManage(bool isSwitch) {
    availableSwitch = isSwitch;
    response.available = availableSwitch ? 1 : 0;
    notifyListeners();
  }

  void getAllAddresses() {
    addressList.clear();
    processData<List<BusinessAddress>>(_authRepository.getAllBusinessAddresses(id: employeeBusinessData.businessId ?? ""), onSuccess: (data) {
      // businessAddress = data[0];
      if (data.isNotEmpty) {
        businessAddress = data.firstWhere((element) => element.id == employeeBusinessData.employee.businessBranch);
        selectedBranch = businessAddress?.id ?? "";
        // Log.debug("GetSelectedBranchId: $selectedBranch");
        addressList.addAll(data);
        addressList.sort((a, b) {
          if (b.primaryAddress) {
            return 1;
          }
          return -1;
        });
      }

      notifyListeners();
    });
  }

  Future<void> authorizedSwitchManage(bool isSwitch) async {
    authorizedSwitch = isSwitch;
    /*await processData(
        _authRepository.authorisedEmployee(
          employeeId: response.id ?? "",
          businessId: businessId,
        ), onSuccess: (data) {
      response.authorized = isSwitch ? 1 : 0;
      notifyListeners();
    });*/
    notifyListeners();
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
        return "";
    }
  }

  void showCalenderDate() {
    startedDate = datePickerController.selectedRange?.startDate?.toLocal().toLocalString("yyyy-MM-dd");
    endDate = datePickerController.selectedRange?.endDate?.toLocal().toLocalString("yyyy-MM-dd");
    dateController.text = "${startedDate ?? ""}" "  " "${endDate ?? startedDate}";
    Navigator.pop(context);
    notifyListeners();
  }

  onTapSaveInformation(bool isFromEmployee) {
    /*if (selectedDays.isNullOrEmpty) {
      for (var element in days) {
        selectedDays.add(element.selectedName);
      }
    }*/
    if (designationController.text.trim().isNotEmpty) {
     // Log.success("Employee Id ::- ${response.id}");
      var selectedDays = days.where((element) => element.isSelect).toList().map((e) => e.selectedName).toList();
      processData<dynamic>(
        _userRepository.employeeAvailable(
          available: availableSwitch == true ? 1 : 0,
          reason: reasonController.text.trim(),
          startDate: startedDate ?? "",
          endDate: endDate ?? startedDate ?? "",
          id: response.id ?? "",
          businessId: businessId,
          type: isFromEmployee ? 1 : 0,
          businessBranch: selectedBranch,
          authorizedSwitch: authorizedSwitch ? 1 : 0,
          designation: designationController.text.trim(),
          startTime: startUtcTimeText.isNotEmpty ? startUtcTimeText : startTimeController.text.trim(),
          endTime: endUtcTimeText.isNotEmpty ? endUtcTimeText : endTimeController.text.trim(),
          days: selectedDays,
        ),
        onSuccess: (data) {
          Navigator.of(context).pop(true);
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).pleaseEnterDesignation)),
      );
    }
    // notifyListeners();
  }

  Future<bool> onTapBackPress() async {
    if (response.authorized != authorized) {
      Navigator.of(context).pop(true);
      notifyListeners();
    }
    return true;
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
      if (type == 'first') {
        startTime = picked;
        startTimeController.text = changeStartDateFormat(picked);
        notifyListeners();
      } else {
        endTime = picked;
        endTimeController.text = changeEndDateFormat(picked);
       // Log.success("End Time ::- ${endTimeController.text}");
        notifyListeners();
      }
    }
  }

  String changeStartDateFormat(TimeOfDay picked) {
    final now =  DateTime.now();
    DateTime tempDate =  DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var dateFormat = DateFormat("hh:mm a"); // you can change the format here
    startUtcTimeText = utcDate.toIso8601String();
    // Log.debug("Utc Start Date ::- $startUtcTimeText");
    // Log.debug("Local Start Date ::- ${dateFormat.format(tempDate)}");
    return dateFormat.format(tempDate);
  }

  String changeEndDateFormat(TimeOfDay picked) {
    final now =  DateTime.now();
    DateTime tempDate =  DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var dateFormat = DateFormat("hh:mm a"); // you can change the format here
    endUtcTimeText = utcDate.toIso8601String();
    // Log.debug("Utc End Date ::- $endUtcTimeText");
    // Log.debug("Local End Date ::- ${dateFormat.format(tempDate)}");
    return dateFormat.format(tempDate);
  }

  onTapSelectDate() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            height: context.height * .5,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: SfDateRangePicker(
              controller: datePickerController,
              initialSelectedDate: DateTime.now(),
              headerHeight: 60,
              minDate: DateTime.now().add(const Duration(days: 1)),
              view: DateRangePickerView.month,
              selectionMode: DateRangePickerSelectionMode.range,
              headerStyle: DateRangePickerHeaderStyle(
                textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 18, color: context.colorScheme.primary),
              ),
              showActionButtons: true,
              cancelText: S.of(context).cancel,
              confirmText: S.of(context).ok,
              onSubmit: (value) {
                if (value != null) {
                  showCalenderDate();
                }
              },
              onCancel: () {
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }

  void onTapDaySelect(int index) {
    days[index].isSelect = !days[index].isSelect;
    /*if (days[index].isSelect) {
      selectedDays.add(days[index].selectedName);
    } else {
      selectedDays.remove(days[index].selectedName);
    }*/
    notifyListeners();
  }

  void changeReason(String value) {
    notifyListeners();
  }
}

class AvailableEmployee {
  AddEmployeeResponse employee;
  String? businessId;

  AvailableEmployee({required this.employee, this.businessId});
}
