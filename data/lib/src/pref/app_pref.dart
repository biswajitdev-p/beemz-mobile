import 'dart:convert';

import 'package:data/data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPref {
  // region Pref Constants
  static const _isLogin = "is_login";
  static const _isDeepLink = "isDeepLink";
  static const _isAppleLoginFirst = "isAppleLoginFirst";
  static const _isContactShow = "isContactShow";
  static const _isProfileShow = "isProfileShow";
  static const _isGuestLogin = "is_guest_login";
  static const _userToken = "user_token";
  static const _refreshToken = "refresh_token";
  static const _pushToken = "pushToken";
  static const _isFirstTime = "is_first_time";
  static const _isRememberMe = "is_remember_me";
  static const _isBusinessSelect = "is_business_select";
  static const _isLocationNotificationClick = "isLocationNotificationClick";
  static const _personalGlobalNotification = "_personalGlobalNotification";
  static const _isLocationTimerStart = "isLocationTimerStart";
  static const _isCompleteProfileShow = "isCompleteProfileShow";
  static const _isVerifyShow = "isVerifyShow";
  static const _isBusinessVerify = "isBusinessVerify";
  static const _isBusinessDocumentVerify = "isBusinessDocumentVerify";
  static const _isForeground = "isForeground";
  static const _myCountryCode = "myCountryCode";
  static const _filterLocation = "filterLocation";
  static const _user = "user";
  static const _limitationData = "_limitationData";
  static const _subjectData = "subjectData";
  static const _currentLocation = "currentLocation";
  static const _globalSearchLocation = "_globalSearchLocation";
  static const _businessListData = "businessListData";
  static const _businessData = "business_data";
  static const _phoneContactData = "phone_contact_data";
  static const _rememberData = "rememberData";
  static const _userProfileSetting = "userProfileSetting";
  static const _geoTag = "geoTag";
  static const _locale = "locale";
  static const _lastLocationTime = "lastLocationTime";
  static const _unreadChatCount = "unreadChatCount";
  static const _notificationCountByType = "notificationCountByType";

  // endregion

  final SharedPreferences _preference;

  AppPref(this._preference);

  Future<bool> clear() {
    var userLocale = locale;
    var code = myCountryCode;
    return _preference.clear().whenComplete(() {
      locale = userLocale;
      myCountryCode = code;
    });
  }

  // region isLogin
  bool get isLogin => _preference.getBool(_isLogin) ?? false;

  set isLogin(bool value) => _preference.setBool(_isLogin, value);

  // endregion
  //
  // region isDeepLink
  bool get isDeepLink => _preference.getBool(_isDeepLink) ?? false;

  set isDeepLink(bool value) => _preference.setBool(_isDeepLink, value);

  // endregion

  // region isLogin
  bool get isAppleLoginFirst => _preference.getBool(_isAppleLoginFirst) ?? false;

  set isAppleLoginFirst(bool value) => _preference.setBool(_isAppleLoginFirst, value);

  // endregion

  // region isLogin
  bool get isContactShow => _preference.getBool(_isContactShow) ?? false;

  set isContactShow(bool value) => _preference.setBool(_isContactShow, value);

  // endregion

  // region isLogin
  bool get isProfileShow => _preference.getBool(_isProfileShow) ?? false;

  set isProfileShow(bool value) => _preference.setBool(_isProfileShow, value);

  // endregion

  // region isLogin
  bool get isGuestLogin => _preference.getBool(_isGuestLogin) ?? false;

  set isGuestLogin(bool value) => _preference.setBool(_isGuestLogin, value);

  // endregion

  // region locale
  String get locale => _preference.getString(_locale) ?? "en";

  set locale(String value) => _preference.setString(_locale, value);

  // endregion

  // region userToken

  String get userToken => _preference.getString(_userToken) ?? "";

  set userToken(String value) => _preference.setString(_userToken, value);

  String get refreshToken => _preference.getString(_refreshToken) ?? "";

  set refreshToken(String value) => _preference.setString(_refreshToken, value);

  String get pushToken => _preference.getString(_pushToken) ?? "";

  set pushToken(String value) => _preference.setString(_pushToken, value);

  // endregion

  // region isFirstTime

  bool get isFirstTime => _preference.getBool(_isFirstTime) ?? true;

  set isFirstTime(bool value) => _preference.setBool(_isFirstTime, value);

  // endregion

  // region isRememberMe

  bool get isRememberMe => _preference.getBool(_isRememberMe) ?? false;

  set isRememberMe(bool value) => _preference.setBool(_isRememberMe, value);

  // endregion

  // region isRememberMe

  bool get isBusinessSelect => _preference.getBool(_isBusinessSelect) ?? false;

  set isBusinessSelect(bool value) => _preference.setBool(_isBusinessSelect, value);

  // endregion

  // region user

  UserData? get userData => _preference.containsKey(_user) ? UserData.fromJson(jsonDecode(_preference.getString(_user)!)) : null;

  set userData(UserData? user) => _preference.setString(_user, jsonEncode(user?.toJson()));

// endregion

// region user

  PersonalGlobalNotification? get personalGlobalNotification => _preference.containsKey(_personalGlobalNotification) ? PersonalGlobalNotification.fromJson(jsonDecode(_preference.getString(_personalGlobalNotification)!)) : null;

  set personalGlobalNotification(PersonalGlobalNotification? user) => _preference.setString(_personalGlobalNotification, jsonEncode(user?.toJson()));

// endregion

// region limitationData

  LimitationData? get limitationData => _preference.containsKey(_limitationData) ? LimitationData.fromJson(jsonDecode(_preference.getString(_limitationData)!)) : null;

  set limitationData(LimitationData? user) => _preference.setString(_limitationData, jsonEncode(user?.toJson()));

// endregion

// region user

  SubjectData? get subjectData =>
      _preference.containsKey(_subjectData) ? SubjectData.fromJson(jsonDecode(_preference.getString(_subjectData)!)) : null;

  set subjectData(SubjectData? subjectData) => _preference.setString(_subjectData, jsonEncode(subjectData?.toJson()));

// endregion

// region currentLocation

  LocationInterval? get currentLocation =>
      _preference.containsKey(_currentLocation) ? LocationInterval.fromJson(jsonDecode(_preference.getString(_currentLocation)!)) : null;

  set currentLocation(LocationInterval? user) => _preference.setString(_currentLocation, jsonEncode(user?.toJson()));

// endregion

// region globalSearchLocation

  LocationInterval? get globalSearchLocation =>
      _preference.containsKey(_globalSearchLocation) ? LocationInterval.fromJson(jsonDecode(_preference.getString(_globalSearchLocation)!)) : null;

  set globalSearchLocation(LocationInterval? user) => _preference.setString(_globalSearchLocation, jsonEncode(user?.toJson()));

// endregion

// region user

  BusinessListData? get businessListData =>
      _preference.containsKey(_businessListData) ? BusinessListData.fromJson(jsonDecode(_preference.getString(_businessListData)!)) : null;

  set businessListData(BusinessListData? businessListData) => _preference.setString(_businessListData, jsonEncode(businessListData?.toJson()));

// endregion

// region user

  BusinessData? get businessData =>
      _preference.containsKey(_businessData) ? BusinessData.fromJson(jsonDecode(_preference.getString(_businessData)!)) : null;

  set businessData(BusinessData? businessData) => _preference.setString(_businessData, jsonEncode(businessData?.toJson()));

// endregion

  ///Phone Contact Data
  PhoneContactData? get phoneContactData =>
      _preference.containsKey(_phoneContactData) ? PhoneContactData.fromJson(jsonDecode(_preference.getString(_phoneContactData)!)) : null;

  set phoneContactData(PhoneContactData? phoneContactData) => _preference.setString(_phoneContactData, jsonEncode(phoneContactData?.toJson()));

// endregion

// region user

  RememberData? get rememberData =>
      _preference.containsKey(_rememberData) ? RememberData.fromJson(jsonDecode(_preference.getString(_rememberData)!)) : null;

  set rememberData(RememberData? rememberData) => _preference.setString(_rememberData, jsonEncode(rememberData?.toJson()));

// endregion

// region user

  ProfileSettingResponse? get userProfileSetting =>
      _preference.containsKey(_userProfileSetting) ? ProfileSettingResponse.fromJson(jsonDecode(_preference.getString(_userProfileSetting)!)) : null;

  set userProfileSetting(ProfileSettingResponse? user) => _preference.setString(_userProfileSetting, jsonEncode(user?.toJson()));

// endregion

// region locale
  String get lastLocationTime => _preference.getString(_lastLocationTime) ?? "";

  set lastLocationTime(String value) => _preference.setString(_lastLocationTime, value);

// endregion

// region geoTag
  GeoTag? get geoTag => _preference.containsKey(_geoTag) ? GeoTag.fromJson(jsonDecode(_preference.getString(_geoTag)!)) : null;

  set geoTag(GeoTag? geoTag) => _preference.setString(_geoTag, jsonEncode(geoTag?.toJson()));

  set removeGeoTag(bool clear) => _preference.remove(_geoTag);

// endregion

  int get unReadChatCount => _preference.getInt(_unreadChatCount) ?? 0;

  set unReadChatCount(int value) => _preference.setInt(_unreadChatCount, value);

/* String get notificationCountByType => _preference.getString(_notificationCountByType) ?? "0";

  set notificationCountByType(String value) => _preference.setString(_notificationCountByType, value);*/


  String get menuNotificationCount => _preference.getString("menuNotificationCount") ?? "[]";

  set menuNotificationCount(String value) => _preference.setString("menuNotificationCount", value);

  // region isLocationNotificationClick

  bool get isLocationNotificationClick => _preference.getBool(_isLocationNotificationClick) ?? false;

  set isLocationNotificationClick(bool value) => _preference.setBool(_isLocationNotificationClick, value);

// endregion

// region isLocationNotificationClick

  bool get isLocationTimerStart => _preference.getBool(_isLocationTimerStart) ?? false;

  set isLocationTimerStart(bool value) => _preference.setBool(_isLocationTimerStart, value);

// endregion

// region isCompleteProfileShow

  bool get isCompleteProfileShow => _preference.getBool(_isCompleteProfileShow) ?? false;

  set isCompleteProfileShow(bool value) => _preference.setBool(_isCompleteProfileShow, value);


  // region isVerifyShow

  bool get isVerifyShow =>
      _preference.getBool(_isVerifyShow) ?? false;

  set isVerifyShow(bool value) =>
      _preference.setBool(_isVerifyShow, value);



      bool get isBusinessVerify => _preference.getBool(_isBusinessVerify) ?? false;

  set isBusinessVerify(bool value) => _preference.setBool(_isBusinessVerify, value);


  bool get isBusinessDocumentVerify => _preference.getBool(_isBusinessVerify) ?? false;

  set isBusinessDocumentVerify(bool value) =>
      _preference.setBool(_isBusinessDocumentVerify, value);

// endregion

// region isForeground

  bool get isForeground => _preference.getBool(_isForeground) ?? false;

  set isForeground(bool value) => _preference.setBool(_isForeground, value);

// endregion

// region myCountryCode

  String get myCountryCode => _preference.getString(_myCountryCode) ?? "27";

  set myCountryCode(String value) => _preference.setString(_myCountryCode, value);

// endregion

// region filterLocation

  PostFilterData? get postFilterData =>
      _preference.containsKey(_filterLocation) ? PostFilterData.fromJson(jsonDecode(_preference.getString(_filterLocation)!)) : null;

  set postFilterData(PostFilterData? user) => _preference.setString(_filterLocation, jsonEncode(user?.toJson()));

// endregion
}
