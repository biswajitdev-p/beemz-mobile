part of 'request_view.dart';

class RequestProvider extends BaseProvider {
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();

  List<RequestDataResponse> requestList = [];
  List<RequestDataResponse> requestSearchList = [];

  RequestProvider(super.context) {
    if (pref.isBusinessSelect) {
      getBusinessRequestList();
    } else {
      getRequestList();
    }
  }

  void searchUser(String value) {
    if (value.isNullOrEmpty) {
      requestSearchList = List<RequestDataResponse>.from(requestList);
    } else {
      requestSearchList.clear();
      var list = requestList
          .where((e) =>
              (e.userName ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.name ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.mobile ?? e.email ?? "").contains(value))
          .toList();
      requestSearchList = list;
    }

    notifyListeners();
  }

  void getRequestList() {
    processData<List<RequestDataResponse>>(_linkListRepository.getRequestList(),
        onSuccess: (data) {
      requestList = List<RequestDataResponse>.from(data);
      requestSearchList = List<RequestDataResponse>.from(data);
      // Log.debug("GetRequestDataList: ${requestList.length}");
      notifyListeners();
    });
  }

  void getBusinessRequestList() {
    processData<List<RequestDataResponse>>(
        _linkListRepository.getBusinessRequestList(
            id: pref.businessData?.id ?? ""), onSuccess: (data) {
      requestList = List<RequestDataResponse>.from(data);
      requestSearchList = List<RequestDataResponse>.from(data);
      // Log.debug("GetRequestDataList: ${requestList.length}");
      notifyListeners();
    });
  }

  void acceptRequest(RequestDataResponse requestData) {
    processData(
      _linkListRepository.acceptRequest(userId: requestData.requestId ?? ""),
      onSuccess: (data) {
        requestList.remove(requestData);
        requestSearchList.remove(requestData);
        // Navigator.of(context).pop(true);
        if (!pref.isBusinessSelect) {
          eventBus.fire(AppConstants.requestAccept, true);
        }

        notifyListeners();
      },
    );
  }

  void rejectRequest(RequestDataResponse requestData) {
    processData(
      _linkListRepository.deleteRequest(userId: requestData.requestId ?? ""),
      onSuccess: (data) {
        requestList.remove(requestData);
        requestSearchList.remove(requestData);
        notifyListeners();
      },
    );
  }

  void openOtherUserProfile(RequestDataResponse requestData) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: requestData.id));
  }
}
