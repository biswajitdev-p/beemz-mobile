part of 'reference_request_view.dart';

class ReferenceRequestProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();

  TextEditingController searchController = TextEditingController();

  List<UserReferenceRequest> referenceRequestUserList = [];
  List<UserReferenceRequest> tempList = [];

  ReferenceRequestProvider(super.context) {
    getRequestList();
    notificationRead();
  }

  void getRequestList() {
    processData<List<UserReferenceRequest>>(
      _authRepository.getUserReferenceList(),
      onSuccess: (data) {
        referenceRequestUserList = data;
        tempList = List<UserReferenceRequest>.from(referenceRequestUserList);
        notifyListeners();
      },
    );
  }

  void acceptRequest(String id) {
    processData<MessageResponse>(
      _authRepository.acceptUserReferenceRequest(id),
      onSuccess: (data) {
        referenceRequestUserList.removeWhere((element) => element.requestId == id);
        tempList.removeWhere((element) => element.requestId == id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data.message)),
        );
        notifyListeners();
      },
    );
  }

  void rejectRequest(String id) {
    processData<MessageResponse>(
      _authRepository.rejectUserReferenceRequest(id),
      onSuccess: (data) {
        referenceRequestUserList.removeWhere((element) => element.requestId == id);
        tempList.removeWhere((element) => element.requestId == id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data.message)),
        );
        notifyListeners();
      },
    );
  }

  void searchRequest(String value) {
    if (value.isNotEmpty) {
      referenceRequestUserList.clear();
      for (var element in tempList) {
        if (element.userName?.contains(value) == true || element.userId?.contains(value) == true) {
          referenceRequestUserList.add(element);
        }
      }
      notifyListeners();
    } else {
      referenceRequestUserList.addAll(tempList);
      notifyListeners();
    }
  }

  void viewOtherProfile(String userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: userId));
  }

  void notificationRead() {
    processData<dynamic>(_userRepository.readAllNotificationByType(NotificationType.REFERENCE_REQUEST.value), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == NotificationType.REFERENCE_REQUEST.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }
}
