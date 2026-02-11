part of 'personal_request_view.dart';

class PersonalRequestProvider extends BaseProvider {
  int parantCount = 0;
  int referenceCount = 0;
  int employeeCount = 0;

  bool isNeedUpdate = false;

  final List<StreamSubscription> listStreamSubscription = [];

  List<CountObject> notificationCountList = [];

  PersonalRequestProvider(super.context) {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    notificationCountList = List<CountObject>.from(
        data.map((model) => CountObject.fromJson(model)));
    for (var element in notificationCountList) {
      if (element.type == NotificationType.REFERENCE_REQUEST.value) {
        referenceCount = element.count;
      } else if (element.type == NotificationType.EMPLOYEE_REQUEST.value ||
          element.type ==
              NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value) {
        employeeCount = element.count;
      } else if (element.type ==
          NotificationType.PARENT_VERIFICATION_REQUEST.value) {
        parantCount = element.count;
      }
    }
    notifyListeners();
  }

  void openParentRequestView() async {
    var result = await Navigator.of(context)
        .pushNamed(ParentGuardianRequestView.routeName) as String?;
    if (result != null) {
      parantCount = 0;
      isNeedUpdate = true;
      notifyListeners();
    }
  }

  void openReferenceRequest() async {
    var result = await Navigator.of(context)
        .pushNamed(ReferenceRequestView.routeName) as String?;
    if (result != null) {
      referenceCount = 0;
      isNeedUpdate = true;
      notifyListeners();
    }
  }

  void openEmployeeRequest() async {
    var result = await Navigator.of(context)
        .pushNamed(EmployeeRequestView.routeName) as String?;
    if (result != null) {
      employeeCount = 0;
      isNeedUpdate = true;
      notifyListeners();
    }
  }

  Future<bool> updateCount() async {
   // Log.success("isNeedUpdate $isNeedUpdate");
    Navigator.pop(context, isNeedUpdate);
    return true;
  }

  Future<void> openEmployeeLeave() async {
    Navigator.of(context).pushNamed(EmployeeLeaveView.routeName);
  }

  void openEventRequest() {
    Navigator.of(context).pushNamed(EventRequestView.routeName);
  }
}
