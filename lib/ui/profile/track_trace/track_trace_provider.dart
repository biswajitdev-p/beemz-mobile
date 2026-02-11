part of 'track_trace_view.dart';

class TrackTraceProvider extends BaseProvider {
  int trackEnableCount = 0;
  int trackRequestCount = 0;
  String isNeedUpdate = '';

  List<CountObject> notificationCountList = [];

  TrackTraceProvider(super.context) {
    List<dynamic> data = jsonDecode(pref.menuNotificationCount);
    notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
    for (var element in notificationCountList) {
     // Log.error("Notification Count ::- ${element.count} ${element.type}");
      if (element.type == NotificationType.TRACE_USER_REQUEST_APPROVE.value) {
        // trackEnableCount ++;
        trackEnableCount = element.count;
      } else if (element.type == NotificationType.TRACE_USER_REQUEST.value) {
        // trackRequestCount++;
        trackRequestCount = element.count;
      }
    }
    notifyListeners();
  }

  void trackRequest() async {
    var result = await Navigator.of(context).pushNamed(TraceRequestView.routeName, arguments: TrackArgument(type: 'track-request')) as String?;

    if (result != null && notificationCountList.isNotEmpty) {
      trackRequestCount = 0;
      isNeedUpdate = NotificationType.TRACE_USER_REQUEST.value;

      notifyListeners();
    }
  }

  void trackEnable() async {
    var result = await Navigator.of(context).pushNamed(TrackHistoryView.routeName, arguments: TrackArgument(type: 'track-history')) as String?;
    if (result != null && notificationCountList.isNotEmpty) {
      trackEnableCount = 0;
      isNeedUpdate = NotificationType.TRACE_USER_REQUEST_APPROVE.value;
      notifyListeners();
    }
  }

  Future<bool> updateCount() async {
   // Log.success("isNeedUpdate $isNeedUpdate");
    Navigator.pop(context, isNeedUpdate);
    return true;
  }
}
