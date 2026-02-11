part of 'user_view.dart';

class UserProvider extends BaseProvider {
  int linkListCount = 0;
  bool isNeedUpdate = false;

  final List<StreamSubscription> listStreamSubscription = [];

  UserProvider(super.context) {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    List<CountObject> notificationCountList = List<CountObject>.from(
        data.map((model) => CountObject.fromJson(model)));

    for (var element in notificationCountList) {
      if (element.type == NotificationType.SINGLE_REQUEST.value) {
        linkListCount = element.count;
      }
    }
    notifyListeners();
  }

  /*Future<void> _onBusEvent(BusEvent event) async {
    Log.success("_onBusEvent Profile :${event.tag}");

    switch (event.tag) {
      case "readNotificationByType":
        Log.success("readNotificationByType Listan User:");

        typeWiseNotification();
        break;
    }
  }*/

  void openMyContact() {
   // Log.success("Business Id ::- ${pref.businessData}");
    if (pref.isBusinessSelect) {
      Navigator.of(context).pushNamed(EmployeeContactView.routeName,
          arguments: pref.businessData);
    } else {
      Navigator.of(context).pushNamed(MyContactView.routeName);
    }
  }

  void openGlobalSearchView() {
    Navigator.of(context).pushNamed(GlobalUserView.routeName);
  }

  void openFollowerListView() {
    Navigator.of(context).pushNamed(FollowerAndFollowingView.routeName,
        arguments: FollowersData(userId: pref.userData!.id!, type: "follower"));
  }

  /*void openParentRequestView() async {
    var result = await Navigator.of(context).pushNamed(ParentGuardianRequestView.routeName);
    if (result != null) {
      typeWiseNotification();
    }
  }*/

  void openRequest() {
    Navigator.of(context).pushNamed(RequestView.routeName);
  }

  void openReferenceRequest() async {
    await Navigator.of(context).pushNamed(ReferenceRequestView.routeName);
  }

  void openEmployee() {
    //Navigator.of(context).pushNamed(TrustLevelCorrectionView.routeName);
  }

  void openEmployeeRequest() {
    Navigator.of(context).pushNamed(EmployeeRequestView.routeName);
  }

  void openLinkedList() async {
    // Navigator.of(context).pushNamed(LinkedContactView.routeName, arguments: const LinkData(userId: "", type: 0,isLoginUser: true));
    // Log.debug("SeeLoginUserLinkList:${pref.userData?.businessId} BusinessId");
    var result = await Navigator.of(context).pushNamed(
        LinkedContactView.routeName,
        arguments: LinkData(
            userId: (pref.userData?.businessId ?? "").isNotEmpty
                ? (pref.userData?.businessId ?? "0")
                : "0",
            type: AppConstants.myLinkedListType.toInt(),
            isLoginUser: true)) as String?;
    if (result != null) {
      linkListCount = 0;
      isNeedUpdate = true;

      notifyListeners();
    }
  }

  void openLinkedWith() {
    Navigator.of(context).pushNamed(LinkedContactView.routeName,
        arguments: LinkData(
          userId: pref.businessData?.id ?? "0",
          type: AppConstants.myLinkedListType.toInt(),
        ));
  }

  /*Future<void> typeWiseNotification() async {
    processData<List<NotificationCountData>>(_userRepository.typeWiseCount(),
        onSuccess: (response) async {
          pref.notificationCountByType = jsonEncode(response);
          notifyListeners();
        },
        onLoading: (isLoading) => false);
  }*/

  Future<bool> updateCount() async {
   // Log.success("isNeedUpdate $isNeedUpdate");
    Navigator.pop(context, isNeedUpdate);
    return true;
  }
}
