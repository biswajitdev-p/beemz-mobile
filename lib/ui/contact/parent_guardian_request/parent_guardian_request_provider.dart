part of 'parent_guardian_request_view.dart';

class ParentGuardianRequestProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();

  List<ParentGuardianData> requestList = [];
  List<ParentGuardianData> requestSearchList = [];

  ParentGuardianRequestProvider(super.context);

  @override
  void onCreate() {
    notificationRead();
    getRequestList();
    super.onCreate();
  }

  void searchUser(String value) {
    if (value.isNullOrEmpty) {
      requestSearchList = List<ParentGuardianData>.from(requestList);
    } else {
      requestSearchList.clear();
      var list = requestList
          .where(
              (e) => (e.userName ?? "").toLowerCase().contains(value.toLowerCase()) || (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      requestSearchList = list;
    }

    notifyListeners();
  }

  void getRequestList() {
    processData<List<ParentGuardianData>>(_authRepository.getParentGuardianRequestList(), onSuccess: (data) {
      requestList = List<ParentGuardianData>.from(data);
      requestSearchList = List<ParentGuardianData>.from(data);
      // Log.debug("GetRequestDataList: ${data.length}");
      notifyListeners();
    });
  }

  void acceptRequest(ParentGuardianData requestData) {
    processData(
      _authRepository.acceptRejectParentGuardianRequest(userId: requestData.id, status: 1),
      onSuccess: (data) {
        requestList.remove(requestData);
        requestSearchList.remove(requestData);
        // Navigator.of(context).pop(true);

        notifyListeners();
      },
    );
  }

  void rejectRequest(ParentGuardianData requestData) {
    processData(
      _authRepository.acceptRejectParentGuardianRequest(userId: requestData.id, status: 0),
      onSuccess: (data) {
        requestList.remove(requestData);
        requestSearchList.remove(requestData);
        notifyListeners();
      },
    );
  }

  void openOtherUserProfile(RequestDataResponse requestData) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: requestData.id));
  }

  void notificationRead() {
    processData<dynamic>(_userRepository.readAllNotificationByType(NotificationType.PARENT_VERIFICATION_REQUEST.value), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == NotificationType.PARENT_VERIFICATION_REQUEST.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
      notifyListeners();
    });
  }
}
