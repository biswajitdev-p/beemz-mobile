part of 'business_employee_availability_view.dart';

class BusinessEmployeeUnavailabilityProvider extends BaseProvider {
  BusinessEmployeeUnavailabilityProvider(super.context);

  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  LeaveFilterData? filterData;

  List<EmployeeLeavesList> employeeLeavesList = [];
  List<EmployeeLeavesList> employeeLeavesFilterList = [];
  List<AddEmployeeResponse> assignEmployee = [];
  List<BusinessAddress> addressList = [];

  TextEditingController reasonController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void onCreate() {
    notificationRead();
    _getEmployeeAvailabilityList();
    getEmployeeList();
    getAllBusiness();
    super.onCreate();
  }

  void _getEmployeeAvailabilityList() {
    processData<List<EmployeeLeavesList>>(
      _userRepository.getBusinessEmployeeLeaveList(Singletons.I.pref.businessData!.id),
      onSuccess: (data) {
        data.sort((a, b) {
          return (a.startDate).compareTo((b.startDate));
        });
        employeeLeavesList = List<EmployeeLeavesList>.from(data);
        employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList);
        notifyListeners();
      },
    );
  }

  void accept(int index) {
    Map<String, dynamic> map = {};

    map['status'] = EmployeeUnavailability.accept.index;

    processData(
      _userRepository.employeeAcceptRejectLeave(
        id: employeeLeavesFilterList[index].id,
        employeeId: employeeLeavesFilterList[index].employeeId,
        data: map,
      ),
      onSuccess: (data) {
        employeeLeavesFilterList[index].requestStatus = EmployeeUnavailability.accept.index;
        notifyListeners();
      },
    );
  }

  void reject(int index) {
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
                            "reason",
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
                                      employeeLeaveRequestReject(index, reasonController.text);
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

  void employeeLeaveRequestReject(int index, String text) {
    Map<String, dynamic> map = {};

    map['status'] = EmployeeUnavailability.reject.index;
    map['cancleReason'] = text;

    processData(
      _userRepository.employeeAcceptRejectLeave(
        id: employeeLeavesFilterList[index].id,
        employeeId: employeeLeavesFilterList[index].employeeId,
        data: map,
      ),
      onSuccess: (data) {
        employeeLeavesFilterList[index].cancleReason = text;
        employeeLeavesFilterList[index].requestStatus = EmployeeUnavailability.reject.index;
        notifyListeners();
      },
    );
  }

  void notificationRead() {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));

    for (var element in notificationCountList) {
      if (element.type == NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
      //  Log.success("DATA FOUND");
        element.count = 0;
        notificationCountList.remove(element);
        pref.menuNotificationCount = jsonEncode(notificationCountList);
        break;
      } else {
       // Log.success("NO DATA FOUND RETURN");
        return;
      }
    }

    processData<dynamic>(
        _userRepository.readAllNotificationByType(
          [
            NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value,
          ].join(","),
        ), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      for (var element in notificationCountList) {
        if (element.type == NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }

  void leaveRequest() {
    var employeeList = List<AddEmployeeResponse>.from(assignEmployee);
    employeeList.removeAt(0);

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
                          "employees",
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
                            openEmployeeAvailability(employeeData);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${employeeData.fullName ?? employeeData.userName}",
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

  void openEmployeeAvailability(AddEmployeeResponse employee) {
    Navigator.of(context)
        .pushReplacementNamed(EmployeeUnavailabilityNewView.routeName, arguments: AvailableEmployeeNew(employee: employee, isBusiness: true))
        .then((value) {
      if (value == 1) {
        employeeLeavesFilterList.clear();
        _getEmployeeAvailabilityList();
      }
      // notifyListeners();
    });
  }

  void getEmployeeList() {
    processData<List<AddEmployeeResponse>>(_authRepository.employeeList(pref.businessData?.id ?? ""), showLoading: false, onSuccess: (data) {
      data.sort((a, b) {
        return (a.fullName ?? a.userName ?? "").compareTo((b.fullName ?? b.userName ?? ""));
      });
      assignEmployee = List<AddEmployeeResponse>.from(data.where((element) => element.creator != 1 && element.status == 2).toList());
      assignEmployee.insert(0, AddEmployeeResponse(id: "-1", fullName: "all"));
      setCommonFilterData();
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
        _getEmployeeAvailabilityList();
        notifyListeners();
      },
    );
  }

  void filterLeaveRequest() {
    Navigator.of(context).pushNamed(LeaveRequestFilterView.routeName, arguments: filterData).then((value) {
     // Log.debug("LeaveFilterData: $value");
      if (value != null) {
        if (value is LeaveFilterData) {
          filterData = value;
          employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList
              .where((element) =>
                  (filterData?.leaveStatus?.id != -1 ? element.requestStatus == filterData?.leaveStatus?.id : (element.requestStatus ?? 0) >= -1) &&
                  (filterData?.selectedEmployee?.id == "-1" ? element.userId != "-1" : element.userId == filterData?.selectedEmployee?.userId) &&
                  (filterData?.selectedBusinessAddress?.id == "-1" ? element.id != "-1" : element.businessBranchId == filterData?.selectedBusinessAddress?.id) &&
                  ((filterData?.selectedLeaveDate ?? "").isNotEmpty
                      ? element.dates.contains(filterData?.selectedLeaveDate)
                      : element.dates.contains(element.dates.first)))
              .toList());
        } else if (value == 1) {
          employeeLeavesFilterList = List<EmployeeLeavesList>.from(employeeLeavesList);
          setCommonFilterData();
        }
        notifyListeners();
      }
    });
  }

  void setCommonFilterData() {
    filterData = LeaveFilterData(isFromBusiness: true, assignEmployee: assignEmployee,addressList: addressList);
    notifyListeners();
  }

  void getAllBusiness(){
    processData<List<BusinessAddress>>(_authRepository.getAllBusinessAddresses(id: pref.userData?.businessId ?? ""),
        showLoading: false,
        onSuccess: (data) {
          addressList.addAll(data);
          addressList.sort((a, b) {
            if (b.primaryAddress) {
              return 1;
            }
            return -1;
          });
          addressList.insert(0, BusinessAddress(id: "-1", businessLocationName: "all"));
          setCommonFilterData();
          notifyListeners();
        });
  }
}
