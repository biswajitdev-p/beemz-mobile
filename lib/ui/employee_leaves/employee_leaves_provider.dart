part of 'employee_leaves_view.dart';

class EmployeeLeaveProvider extends BaseProvider {
  EmployeeLeaveProvider(super.context);

  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  TextEditingController reasonController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  List<EmployeeLeavesList> employeeLeavesList = [];
  List<EmployeeLeavesList> employeeLeavesFilterList = [];
  List<EmployeeRequest> employeeRequestList = [];
  LeaveFilterData? filterData;

  final _formKey = GlobalKey<FormState>();

  @override
  void onCreate() {
    notificationRead();
    _getEmployeeLeaveList();
    getEmployeeRequestList();
    super.onCreate();
  }

  void _getEmployeeLeaveList() {
    processData<List<EmployeeLeavesList>>(
      _userRepository.getEmployeeLeaveList(),
      onSuccess: (data) {
        employeeLeavesList.clear();
        employeeLeavesFilterList.clear();
        data.sort((a, b) {
          return (a.startDate).compareTo((b.startDate));
        });
        employeeLeavesList = List<EmployeeLeavesList>.from(data);
        employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList);

        notifyListeners();
      },
    );
  }

  void getEmployeeRequestList() {
    processData<List<EmployeeRequest>>(_authRepository.getEmployeeRequestList(), onSuccess: (data) {
      /// Only accepted business list
      employeeRequestList = List<EmployeeRequest>.from(data.where((element) => element.status == 2).toList());
      notifyListeners();
    });
  }

  void deleteDialog(int index) {
    reasonController.text = "";
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(S.of(context).titleRequestReject, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16), textAlign: TextAlign.center),
                      const Gap(32),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppImage.circleNetwork(
                            Singletons.I.environment.config.imageUrl + (employeeLeavesFilterList[index].businessImage ?? ""),
                            size: 45,
                            fit: BoxFit.cover,
                          ),
                          const Gap(12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                employeeLeavesFilterList[index].businessName,
                                style: context.textTheme.titleMedium,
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
                            S.of(context).writeToReason,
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
                                    if (_formKey.currentState!.validate()) {
                                      Navigator.of(context).pop();
                                      deleteLeaveRequest(index, reasonController.text);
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
            ),
          );
        });
  }

  deleteLeaveRequest(int index, String text) {
    Map<String, dynamic> data = {};

    data['cancleReason'] = text;

    processData(
      _userRepository.employeeLeaveCancel(data: data, id: employeeLeavesFilterList[index].id),
      onSuccess: (data) {
        //employeeLeavesList.removeAt(index);
        _getEmployeeLeaveList();
        notifyListeners();
      },
    );
  }

  void notificationRead() {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));

    for (var element in notificationCountList) {
      if (element.type == NotificationType.BUSINESS_SENT_APPLIED_LEAVE.value || element.type == NotificationType.EMPLOYEE_AVAILABILITY_APPROVE.value) {
      //  Log.success("DATA FOUND");
        element.count = 0;
        notificationCountList.remove(element);
        pref.menuNotificationCount = jsonEncode(notificationCountList);
        break;
      } else {
     //   Log.success("NO DATA FOUND RETURN");
        return;
      }
    }

    processData<dynamic>(
        _userRepository.readAllNotificationByType(
          [NotificationType.BUSINESS_SENT_APPLIED_LEAVE.value, NotificationType.EMPLOYEE_AVAILABILITY_APPROVE.value].join(","),
        ), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      for (var element in notificationCountList) {
        if (element.type == NotificationType.BUSINESS_SENT_APPLIED_LEAVE.value || element.type == NotificationType.EMPLOYEE_AVAILABILITY_APPROVE.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }

  void filterLeaveRequest() {
    Navigator.of(context).pushNamed(LeaveRequestFilterView.routeName, arguments: filterData).then((value) {
      // Log.debug("LeaveFilterData: $value");
      if (value != null) {
        if (value is LeaveFilterData) {
          filterData = value;
          // Log.debug("LeaveFilterDataSelectedDate: ${filterData?.selectedLeaveDate}");

          employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList
              .where((element) =>
                  (filterData?.leaveStatus?.id != -1 ? element.requestStatus == filterData?.leaveStatus?.id : (element.requestStatus ?? 0) > -1) &&
                  ((filterData?.selectedLeaveDate ?? "").isNotEmpty
                      ? element.dates.contains(filterData?.selectedLeaveDate)
                      : element.dates.contains(element.dates.first)))
              .toList());
        } else if (value == 1) {
          employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList);
          filterData = null;
        }
        notifyListeners();
      }
    });
  }

  void leaveRequest() {
    var employeeList = List<EmployeeRequest>.from(employeeRequestList);

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.4,
          maxChildSize: 0.4,
          minChildSize: 0.25,
          builder: (BuildContext context, ScrollController scrollController) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "businesses",
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  const Divider(
                    height: 2,
                    color: AppColor.lightGray,
                  ),
                  const Gap(14),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var employeeData = employeeList[index];
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            openEmployeeAvailability(employeeData);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${employeeData.businessName} - ${employeeData.businessLocationName}",
                                    style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                                  ),
                                ),
                                AppImage.asset(
                                  AppImages.unavailableRequest,
                                  color: context.colorScheme.tertiary,
                                  height: 22,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(16),
                      itemCount: employeeList.length,
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  void openEmployeeAvailability(EmployeeRequest employeeRequestData) {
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

    Navigator.of(context).pushNamed(EmployeeUnavailabilityNewView.routeName, arguments: AvailableEmployeeNew(employee: addEmployeeResponse, isBusiness: false)).then((value) {
      if(value == 1){
        filterData = null;
        _getEmployeeLeaveList();
      }
    });
  }
}
