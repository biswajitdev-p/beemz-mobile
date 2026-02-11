part of 'leave_request_filter_view.dart';

class LeaveRequestFilterProvider extends BaseProvider {
  LeaveStatus? selectedLeaveStatus;
  AddEmployeeResponse? selectedEmployee;
  BusinessAddress? selectedBusinessAddress;
  LeaveFilterData? leaveFilterData;

  List<LeaveStatus> leaveStatus = [];
  String selectedLeaveDate = "";
  DateTime? selectedDate;

  LeaveRequestFilterProvider(super.context, {LeaveFilterData? filterData}) {
    leaveFilterData = filterData;
    leaveStatus = [
      LeaveStatus(id: -1, statusName: "all"),
      LeaveStatus(id: EmployeeUnavailability.pending.index, statusName: "pending"),
      LeaveStatus(id: EmployeeUnavailability.accept.index, statusName: "accepted"),
      LeaveStatus(id: EmployeeUnavailability.reject.index, statusName: "rejected"),
      LeaveStatus(id: EmployeeUnavailability.cancel.index, statusName: "cancelled"),
    ];

    if (leaveFilterData?.leaveStatus != null) {
      selectedLeaveStatus = leaveStatus.firstWhere((element) => element.id == leaveFilterData?.leaveStatus?.id);
    } else {
      selectedLeaveStatus = leaveStatus[0];
    }

    if (leaveFilterData?.selectedEmployee != null) {
      selectedEmployee = (leaveFilterData?.assignEmployee ?? []).firstWhere((element) => element.id == leaveFilterData?.selectedEmployee?.id);
    } else {
      if ((leaveFilterData?.assignEmployee ?? []).isNotEmpty) {
        selectedEmployee = (leaveFilterData?.assignEmployee ?? [])[0];
      }
    }

    if (leaveFilterData?.selectedBusinessAddress != null) {
      selectedBusinessAddress = (leaveFilterData?.addressList ?? []).firstWhere((element) => element.id == leaveFilterData?.selectedBusinessAddress?.id);
    } else {
      if ((leaveFilterData?.addressList ?? []).isNotEmpty) {
        selectedBusinessAddress = (leaveFilterData?.addressList ?? [])[0];
      }
    }

    if (leaveFilterData?.selectedDate != null) {
      selectedDate = leaveFilterData?.selectedDate ?? DateTime.now();
      selectedLeaveDate = leaveFilterData?.selectedLeaveDate ?? "";
    } else {
      selectedDate = DateTime.now();
    }
  }

  void openDatePicker() async {
    context.hideKeyboard();
    var pickedDate = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendar,
      context: context,
      initialDate: selectedDate!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
      firstDate: DateTime(1950),
      lastDate: DateTime(2500),
    );

    if (pickedDate != null) {
      selectedLeaveDate = pickedDate.toLocalString("yyyy-MM-dd");
      selectedDate = pickedDate;
      notifyListeners();
    }
  }

  void setSelectedStatus(LeaveStatus? leaveStatus) {
    selectedLeaveStatus = leaveStatus;
    notifyListeners();
  }

  void setSelectedEmployee(AddEmployeeResponse? addEmployeeResponse) {
    selectedEmployee = addEmployeeResponse;
    notifyListeners();
  }

  void setSelectedBusinessAddress(BusinessAddress? businessAddress) {
    selectedBusinessAddress = businessAddress;
    notifyListeners();
  }

  void applyFilter() {
    leaveFilterData = LeaveFilterData(
      leaveStatus: selectedLeaveStatus,
      selectedDate: selectedDate,
      selectedLeaveDate: selectedLeaveDate,
      isFromBusiness: leaveFilterData?.isFromBusiness ?? false,
      selectedEmployee: selectedEmployee,
      assignEmployee: (leaveFilterData?.isFromBusiness ?? false) ? (leaveFilterData?.assignEmployee ?? []) : [],
      addressList: (leaveFilterData?.isFromBusiness ?? false) ? (leaveFilterData?.addressList ?? []) : [],
      selectedBusinessAddress: selectedBusinessAddress,
    );

    Navigator.of(context).pop(leaveFilterData);
  }

  void resetFilter() {
    leaveFilterData = null;
    selectedEmployee = null;
    Navigator.of(context).pop(1);
  }
}

class LeaveStatus {
  int id;
  String statusName;

  LeaveStatus({
    required this.id,
    required this.statusName,
  });
}

class LeaveFilterData {
  LeaveStatus? leaveStatus;
  List<AddEmployeeResponse> assignEmployee;
  List<BusinessAddress> addressList;
  AddEmployeeResponse? selectedEmployee;
  BusinessAddress? selectedBusinessAddress;
  bool isFromBusiness;
  DateTime? selectedDate;
  String? selectedLeaveDate;

  LeaveFilterData({
    this.leaveStatus,
    this.selectedEmployee,
    this.selectedBusinessAddress,
    this.assignEmployee = const [],
    this.addressList = const [],
    this.isFromBusiness = false,
    this.selectedDate,
    this.selectedLeaveDate,
  });

  LeaveFilterData copyWith({
    LeaveStatus? leaveStatus,
    List<AddEmployeeResponse>? assignEmployee,
    List<BusinessAddress>? addressList,
    AddEmployeeResponse? selectedEmployee,
    BusinessAddress? selectedBusinessAddress,
    bool? isFromBusiness,
    DateTime? selectedDate,
    String? selectedLeaveDate,
  }) {
    return LeaveFilterData(
      leaveStatus: leaveStatus ?? this.leaveStatus,
      assignEmployee: assignEmployee ?? this.assignEmployee,
      addressList: addressList ?? this.addressList,
      selectedEmployee: selectedEmployee ?? this.selectedEmployee,
      selectedBusinessAddress: selectedBusinessAddress ?? this.selectedBusinessAddress,
      isFromBusiness: isFromBusiness ?? this.isFromBusiness,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedLeaveDate: selectedLeaveDate ?? this.selectedLeaveDate,
    );
  }
}
