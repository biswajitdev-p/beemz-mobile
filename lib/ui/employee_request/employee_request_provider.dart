part of 'employee_request_view.dart';

class EmployeeRequestProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();

  List<EmployeeRequest> employeeRequestList = [];
  List<EmployeeRequest> searchEmployeeRequestList = [];

  TextEditingController searchController = TextEditingController();
  TextEditingController reasonController = TextEditingController();

  EmployeeRequestProvider(super.context);

  @override
  void onCreate() {
    notificationRead();
    getEmployeeRequestList();

    super.onCreate();
  }

  void searchEmployee(String value) {
    if (value.isNullOrEmpty) {
      searchEmployeeRequestList = List<EmployeeRequest>.from(employeeRequestList);
    } else {
      searchEmployeeRequestList.clear();
      var list = employeeRequestList.where((e) => (e.fullName).toLowerCase().contains(value.toLowerCase())).toList();
      searchEmployeeRequestList = list;
    }

    notifyListeners();
  }

  void getEmployeeRequestList() {
    processData<List<EmployeeRequest>>(_authRepository.getEmployeeRequestList(), onSuccess: (data) {
      employeeRequestList = List<EmployeeRequest>.from(data);
      searchEmployeeRequestList = List<EmployeeRequest>.from(data);

      notifyListeners();
    });
  }

  /*void employeeRequestAccept(String id) {
    processData(_authRepository.employeeRequestAccept(id: id, status: 2),
        onSuccess: (data) {
      acceptRejectSuccess(id: id, isAccept: true);
    });
  }

  void acceptRejectSuccess({required String id, bool isAccept = false}) {
    var index = employeeRequestList.indexWhere((element) => element.id == id);
    var employeeData =
        employeeRequestList.firstWhere((element) => element.id == id);

    employeeData.status = isAccept ? 2 : 3;
    employeeRequestList[index] = employeeData;
    notifyListeners();
  }*/

  void employeeRequestAccept(String id) {
    // Log.debug("AcceptClick");
    var index = searchEmployeeRequestList.indexWhere((element) => element.id == id);
    if (index != -1) {
      searchEmployeeRequestList[index] = searchEmployeeRequestList[index].copyWith(isSelected: true);
      notifyListeners();
    }
    processData(_authRepository.employeeRequestAccept(id: id, status: 2), onSuccess: (data) {
      acceptRejectSuccess(id: id, isAccept: true);
    });
  }

  void acceptRejectSuccess({required String id, bool isAccept = false}) {
    getEmployeeRequestList();
    /*var index = employeeRequestList.indexWhere((element) => element.id == id);
  var employeeData = employeeRequestList.firstWhere((element) => element.id == id);

  employeeData.status = isAccept ? 2 : 3;
  employeeRequestList[index] = employeeData;
  notifyListeners();*/

    /*employeeRequestList.removeWhere((element) => element.id == id);
  searchEmployeeRequestList.removeWhere((element) => element.id == id);
  notifyListeners();*/
  }

  void employeeRequestReject(String id) {
    processData(_authRepository.employeeRequestAccept(id: id, status: 3, rejectReason: reasonController.text), onSuccess: (data) {
      acceptRejectSuccess(id: id);
    });
  }

  String getDate(String date) {
    if (!date.isNullOrEmpty) {
      var selectedDate = DateTime.parse(date);
      var formattedDate = selectedDate.toLocalString("hh:mm a");
      return formattedDate;
    } else {
      return "";
    }
  }

  void showRejectDialog(EmployeeRequest? employeeRequest) {
    reasonController.text = "";
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(S.of(context).titleRequestReject, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16), textAlign: TextAlign.center),
                    const Gap(32),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppImage.circleNetwork(
                          Singletons.I.environment.config.imageUrl + (employeeRequest?.image ?? ""),
                          size: 45,
                          fit: BoxFit.cover,
                        ),
                        const Gap(12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              employeeRequest?.businessName ?? "",
                              style: context.textTheme.titleMedium,
                            ),
                            const Gap(2),
                            Row(
                              children: [
                                const AppImage.asset(
                                  AppImages.designation,
                                  height: 16,
                                ),
                                const Gap(4),
                                Text(
                                  employeeRequest?.designation ?? "",
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).titleWriteToReason,
                          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                        ),
                        const Gap(8),
                        TextFormField(
                          controller: reasonController,
                          maxLines: 3,
                          validator: validateReason,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: const InputDecoration(),
                          textInputAction: TextInputAction.done,
                        ),
                        const Gap(18),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.lightCard,
                                ),
                                child: Text(
                                  S.of(context).btnCancel,
                                  style: context.textTheme.headlineLarge?.copyWith(
                                    fontSize: 14,
                                    color: context.colorScheme.primary,
                                  ),
                                ),
                              ),
                            ),
                            const Gap(12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  if (validateReason(reasonController.text.trim()) == null) {
                                    Navigator.of(context).pop();
                                    employeeRequestReject(employeeRequest?.id ?? "");
                                  }
                                },
                                child: Text(
                                  S.of(context).btnSend,
                                  style: context.textTheme.headlineLarge?.copyWith(
                                    fontSize: 14,
                                    color: context.colorScheme.background,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  void openEmployeeAvailability(EmployeeRequest employeeRequestData, bool showDetail) {
    AddEmployeeResponse addEmployeeResponse = AddEmployeeResponse(
        employeeId: employeeRequestData.id,
        status: employeeRequestData.status,
        businessId: employeeRequestData.businessId,
        fullName: pref.userData?.fullName ?? pref.userData?.userName,
        id: employeeRequestData.id,
        image: pref.userData?.profilePic,
        businessName: employeeRequestData.businessName,
        permissions: employeeRequestData.permissions,
        available: employeeRequestData.available,
        authorized: employeeRequestData.authorized,
        businessLocationName: employeeRequestData.businessLocationName,
        businessBranch: employeeRequestData.businessBranch,
        designation: employeeRequestData.designation,
        trustLevel: pref.userData?.trust.toDouble(),
        workDays: employeeRequestData.workDays,
        workHours: employeeRequestData.workHours,
        userId: pref.userData?.id,
        isFromEmployee: true,
        isSelect: true);

    if (showDetail) {
      Navigator.of(context).pushNamed(EmployeeAvailabilityView.routeName,
          arguments: AvailableEmployee(employee: addEmployeeResponse, businessId: employeeRequestData.businessId));
    } else {
      Navigator.of(context)
          .pushNamed(EmployeeUnavailabilityNewView.routeName, arguments: AvailableEmployeeNew(employee: addEmployeeResponse, isBusiness: false));
    }
  }

  getUnavailableRequestColor(int requestStatus) {
    switch (requestStatus) {
      case 0:
        return AppColor.lightYellow;
      case 1:
        return AppColor.colorGreen;
      case 2:
        return AppColor.error;
    }
  }

  String getUnavailableRequestStatus(int requestStatus) {
    switch (requestStatus) {
      case 0:
        return S.of(context).txtPending;
      case 1:
        return S.of(context).txtAccepted;
      case 2:
        return S.of(context).txtRejected;
      default:
        return S.of(context).txtPending;
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void notificationRead() {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));

    for (var element in notificationCountList) {
      if (element.type == NotificationType.EMPLOYEE_REQUEST.value || element.type == NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
      //  Log.success("DATA FOUND");
        element.count = 0;
        notificationCountList.remove(element);
        pref.menuNotificationCount = jsonEncode(notificationCountList);
        break;
      } else {
    //    Log.success("NO DATA FOUND RETURN");
        return;
      }
    }

    processData<dynamic>(
        _userRepository.readAllNotificationByType(
          [NotificationType.EMPLOYEE_REQUEST.value, NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value].join(","),
        ), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      for (var element in notificationCountList) {
        if (element.type == NotificationType.EMPLOYEE_REQUEST.value || element.type == NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }
}
