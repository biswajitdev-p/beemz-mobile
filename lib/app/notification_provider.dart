part of 'app.dart';

class NotificationCountProvider extends BaseProvider {
  int _notificationCount = 0;
  int _notificationArchiveCount = 0;

  int get notificationCount => _notificationCount;
  int get notificationArchiveCount => _notificationArchiveCount;

  NotificationCountProvider(super.context);

  final List<StreamSubscription> _streamSubscriptions = [];

  void startListening() {
    _streamSubscriptions.addAll([
      database.unReadCount(pref.userData?.id ?? "").listen(_onUnreadCountUpdated),
      database.unReadArchiveCount(pref.userData?.id ?? "").listen(_onUnreadArchiveCountUpdated),
    ]);
  }

  void stopListening() {
    for (var element in _streamSubscriptions) {
      element.cancel();
    }
  }

  Future<void> refresh() async {
    final unreadCount = await database.getUnReadCount(pref.userData?.id ??"");
    _notificationCount = unreadCount;
    notifyListeners();
  }

  Future<void> refreshArchive() async {
    final unreadCount = await database.getUnReadArchiveCount(pref.userData?.id ??"");
    _notificationArchiveCount = unreadCount;
    notifyListeners();
  }

  void _onUnreadCountUpdated(int count) {
    _notificationCount = count;
   // Log.success("_notificationCount :$_notificationCount");
    notifyListeners();
  }

  void _onUnreadArchiveCountUpdated(int count) {
    _notificationArchiveCount = count;
  //  Log.success("chatUnreadArchiveCount :$_notificationArchiveCount");
    notifyListeners();
  }
}
