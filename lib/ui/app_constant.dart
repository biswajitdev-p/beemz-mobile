import 'dart:io';

class AppConstants {
  static String googleApiKey = Platform.isIOS ? "AIzaSyC3UGn3N2TFMN45rw-nA2b3cbvuheBVWE8" : "AIzaSyA9TFopQng7upBQa4fY8c8--o8JzYD-3VI";
  static String distanceAndPlaceKey = Platform.isIOS ? "AIzaSyC3UGn3N2TFMN45rw-nA2b3cbvuheBVWE8" : "AIzaSyA9TFopQng7upBQa4fY8c8--o8JzYD-3VI";
  static const String termsCondition = "https://beemxyz.com/terms-condition";
  static const String privacyPolicy = "https://beemxyz.com/privacy-policy";
  static const String businessCreatedId = "businessCreatedId";
  static const String businessVerifyOrChange = "businessVerifyOrChange";
  static const String requestAccept = "requestAccept";
  static const String profileUpdate = "profileUpdate";
  static const String chatUnReadCount = "chatUnReadCount";
  static const String friendStatusChanged = "FriendStatusChanged";
  static const String actionMessage = "actionMessage";
  static const String locationPermissionGranted = "locationPermissionGranted";
  static const String sendFailMessage = "sendFailMessage";
  static const String addInGroup = "addInGroup";
  static const String removeFromGroup = "removeFromGroup";
  static const String backgroundNotificationFetch = "backgroundNotificationFetch";
  static const String openPersonalGlobalNotificationDialog = "openPersonalGlobalNotificationDialog";
  static const String checkLocationTimeDifference = "checkLocationTimeDifference";
  static const String topicSubscribeUnsubscribe = "offlineLocation";
  static const String topicSubscribeBeemzAll = "beemzAll";
  static const String topicSubscribeBeemzAndroid = "beemzAndroid";
  static const String topicSubscribeBeemzIos = "beemzIos";
  static const String myLinkedListType = "3";
  static const String trustSettingChange = "trustSettingChange";
  static const String otherCountryDocsType = "-2";
  static const String refreshInboxChat = "refreshInboxChat";
  static const String updateEvent = "update_event";
  static const String updateOtherPostList = "updateOtherPostList";
  static const String updateMyProfile = "updateMyProfile";
  static const String updateMyBusinessProfile = "updateMyBusinessProfile";
  static const String followUnfollowUser = "followUnfollowUser";
}
