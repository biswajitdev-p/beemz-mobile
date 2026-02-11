part of 'employee_unavailability_new_view.dart';

class EmployeeUnavailabilityNewProvider extends BaseProvider {
  AvailableEmployeeNew employeeBusinessData;

  EmployeeUnavailabilityNewProvider(super.context, this.employeeBusinessData);

  final key = GlobalKey<FormState>();

  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  String? startedDate;
  String? endDate;
  List<String>? selectedDate;

  final DateRangePickerController datePickerController =
      DateRangePickerController();

  final UserRepository _userRepository = Singletons.I<UserRepository>();

  List<String> leaveDate = [];

  @override
  void onCreate() {
    _getEmployeeAvailabilityList();
    super.onCreate();
  }

  void _getEmployeeAvailabilityList() {
    if (employeeBusinessData.isBusiness!) {
      processData<List<EmployeeLeavesList>>(
        _userRepository.getBusinessEmployeeLeaveList(
            employeeBusinessData.employee.businessId ?? "",
            employeeId: employeeBusinessData.employee.userId ?? ""),
        onSuccess: (data) {
          List<EmployeeLeavesList> newList = List.from(data.where((element) => element.requestStatus == EmployeeUnavailability.pending.index || element.requestStatus == EmployeeUnavailability.accept.index).toList());
          var dates = newList.map((e) => e.dates).toList();

          leaveDate = dates.expand((x) => x).toList();
          notifyListeners();
        },
      );
    } else {
      processData<List<EmployeeLeavesList>>(
        _userRepository.getEmployeeLeaveList(),
        onSuccess: (data) {
          List<EmployeeLeavesList> newList = List.from(data.where((element) => element.requestStatus == EmployeeUnavailability.pending.index || element.requestStatus == EmployeeUnavailability.accept.index).toList());
          var dates = newList.map((e) => e.dates).toList();

          leaveDate = dates.expand((x) => x).toList();
          notifyListeners();
        },
      );
    }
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
              selectionMode: DateRangePickerSelectionMode.extendableRange,
              headerStyle: DateRangePickerHeaderStyle(
                textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 18, color: context.colorScheme.primary),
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
              selectableDayPredicate: (date) {
                return !leaveDate.isNullOrEmpty &&
                        leaveDate
                            .map((date) => DateTime.parse(date))
                            .toList()
                            .contains(date)
                    ? false
                    : true;
              },
            ),
          ),
        );
      },
    );
  }

  void showCalenderDate() {
    selectedDate = getDaysInBetween(
        datePickerController.selectedRange!.startDate!,
        datePickerController.selectedRange?.endDate ??
            datePickerController.selectedRange!.startDate!);

    startedDate = datePickerController.selectedRange?.startDate
        ?.toLocal()
        .toLocalString("yyyy-MM-dd");
    endDate = datePickerController.selectedRange?.endDate
            ?.toLocal()
            .toLocalString("yyyy-MM-dd") ??
        startedDate;
    dateController.text =
        "${startedDate ?? ""}" "  " "${endDate ?? startedDate}";

    Navigator.pop(context);
    notifyListeners();
  }

  List<String> getDaysInBetween(DateTime startDate, DateTime endDate) {
    List<DateTime> days = [];
    for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
      days.add(startDate.add(Duration(days: i)));
    }
    return days
        .map((e) => e.toLocalString("yyyy-MM-dd"))
        .toList()
        .where((element) => !leaveDate.contains(element))
        .toList();
  }

  onTapSaveInformation() {
    if (key.currentState!.validate()) {
      Map<String, dynamic> map = {};

      map['businessId'] = employeeBusinessData.employee.businessId;
      map['userId'] = employeeBusinessData.isBusiness!
          ? employeeBusinessData.employee.userId
          : pref.userData?.id;
      map['reason'] = reasonController.text;
      map['startDate'] = startedDate;
      map['endDate'] = endDate;
      map['dates'] = selectedDate;

     // Log.success(map);

      processData(
        _userRepository.employeeUnavailability(
            data: map, type: employeeBusinessData.isBusiness! ? 1 : 0),
        onSuccess: (data) {
          Navigator.of(context).pop(1);
        },
      );
    }
  }
}

class AvailableEmployeeNew {
  AddEmployeeResponse employee;
  bool? isBusiness;

  AvailableEmployeeNew({required this.employee, this.isBusiness});
}
