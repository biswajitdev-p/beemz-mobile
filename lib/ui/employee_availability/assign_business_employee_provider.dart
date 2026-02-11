part of 'assign_business_employee_view.dart';

class AssignBusinessEmployeeProvider extends BaseProvider {
  AssignBusinessEmployeeProvider(super.context, {this.businessId}) {
    getEmployeeList(businessId: businessId);
  }

  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  List<AddEmployeeResponse> assignEmployee = [];

  String? businessId;

  void getEmployeeList({String? businessId}) {
    processData<List<AddEmployeeResponse>>(
        _authRepository.employeeList(businessId ?? pref.businessData?.id ?? ""),
        onSuccess: (data) {
      assignEmployee = List<AddEmployeeResponse>.from(data);
      notifyListeners();
    });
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

  getEndorsedStatusColor(int endorsedType) {
    switch (endorsedType) {
      case 1:
        return AppColor.lightYellow;
      case 2:
        return AppColor.colorGreen;
      case 3:
        return AppColor.error;
    }
  }

  String getDate(String date) {
    if (date.isEmpty) {
      return "";
    }
    var selectedDate = DateTime.parse(date);
    var formattedDate = selectedDate.toLocalString("hh:mm a");
    return formattedDate;
  }

  void openEmployeeAvailability(
    AddEmployeeResponse employee,
    bool showDetail,
  ) {
    if (showDetail) {
      Navigator.of(context)
          .pushNamed(EmployeeAvailabilityView.routeName,
              arguments: AvailableEmployee(
                  employee: employee, businessId: pref.businessData?.id))
          .then((value) {
        if (value == true) {
          assignEmployee.clear();
          getEmployeeList();
        }
        // notifyListeners();
      });
    } else {
      Navigator.of(context)
          .pushNamed(EmployeeUnavailabilityNewView.routeName,
              arguments: AvailableEmployeeNew(
                  employee: employee, isBusiness: true))
          .then((value) {
        if (value == 1) {
          assignEmployee.clear();
          getEmployeeList();
        }
        // notifyListeners();
      });
    }
  }

  void onTapDeleteEmployee(int index) {
   // print("assignEmployee[index].id => ${assignEmployee[index].id}");
    processData<dynamic>(
      _authRepository.deleteEmployee(
        employeeId: assignEmployee[index].id ?? "",
        businessId: pref.businessData?.id ?? "",
      ),
      onSuccess: (data) {
        assignEmployee.removeAt(index);
        notifyListeners();
      },
    );
  }

  void deleteAssignEmployee(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).titleDeleteAssignEmployee,
        subTitle: S.of(context).areYouSureWantToDeleteAssignEmployee,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).delete,
            onPressed: () {
              Navigator.pop(context);
              onTapDeleteEmployee(index);
            }),
      ),
    );
  }

  void openUnavailableDialog(AddEmployeeResponse addEmployeeResponse) {
    var format = DateFormat('dd/MM/yyyy');
    DateTime startDateTime =
        DateTime.parse(addEmployeeResponse.unavailableRequest?.startDate ?? "");
    DateTime endDateTime =
        DateTime.parse(addEmployeeResponse.unavailableRequest?.endDate ?? "");
    var startDate = format.format(startDateTime);
    var endDate = format.format(endDateTime);
    var mixDate = "";
    var unAvailableReason =
        addEmployeeResponse.unavailableRequest?.reason ?? "";

    if (startDateTime.isSameDay(endDateTime)) {
      mixDate = startDate;
    } else {
      mixDate = "$startDate to $endDate";
    }

    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).titleUunavailableRequest,
        subTitle:
            "I am not available on $mixDate. Because of $unAvailableReason.",
        positiveButton: AppDialogButton(
            label: S.of(context).btnReject,
            onPressed: () {
              employeeUnavailableRequestAcceptReject(addEmployeeResponse,
                  status: 2);
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).btnAccept,
            onPressed: () {
              employeeUnavailableRequestAcceptReject(addEmployeeResponse,
                  status: 1);
              Navigator.pop(context);
            }),
      ),
    );
  }

  void employeeUnavailableRequestAcceptReject(
      AddEmployeeResponse addEmployeeResponse,
      {required int status}) {
    processData(
        _authRepository.employeeUnavailableRequestAcceptReject(
          requestId: addEmployeeResponse.id ?? "",
          employeeId: addEmployeeResponse.userId ?? "",
          status: status,
        ), onSuccess: (onSuccess) {
      var updateIndex = assignEmployee
          .indexWhere((element) => element.id == addEmployeeResponse.id);
      addEmployeeResponse = addEmployeeResponse.copyWith(
        unavailableRequest: addEmployeeResponse.unavailableRequest?.copyWith(
          requestStatus: status,
        ),
      );
      assignEmployee[updateIndex] = addEmployeeResponse;
      notifyListeners();
    });
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  bool isUnavailableTime(AddEmployeeResponse addEmployeeResponse) {
    if ((addEmployeeResponse.unavailableRequest?.startDate ?? "").isNotEmpty &&
        (addEmployeeResponse.unavailableRequest?.endDate ?? "").isNotEmpty) {
      DateTime startDate = DateTime.parse(
          addEmployeeResponse.unavailableRequest?.startDate ?? "");
      DateTime endDate =
          DateTime.parse(addEmployeeResponse.unavailableRequest?.endDate ?? "");
      DateTime now = DateTime.now();
      // Log.debug(
          // "CheckStartAndEndDate: Start: ${startDate.isToday},End: ${endDate.isToday}, ${addEmployeeResponse.fullName}");
      // Log.debug(startDate.isBefore(now));
      // Log.debug(endDate.isAfter(now));
      if (startDate.isToday || endDate.isToday) {
        return true;
      } else if (startDate.isBefore(now) && endDate.isAfter(now)) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }
}
