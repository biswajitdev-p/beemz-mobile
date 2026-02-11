import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart' as flutter_local_notifications;
import 'package:helpers/helpers.dart';

import 'permission/permission.dart';

class NotificationHelper {
  late final flutter_local_notifications.FlutterLocalNotificationsPlugin _notificationsPlugin =
      flutter_local_notifications.FlutterLocalNotificationsPlugin();
  final StreamController<flutter_local_notifications.NotificationResponse> _streamController =
      StreamController<flutter_local_notifications.NotificationResponse>.broadcast();

  Stream<flutter_local_notifications.NotificationResponse> get onDidReceiveNotificationResponse => _streamController.stream;

  static const _categoryGeneralNotification = "beemz";
  static const _categoryTransactions = "beemz";
  static const _categorySupportMessage = "beemze";
  static const _androidNotificationIcon = "@drawable/ic_notification";

  Future<void> initialize() async {
       Log.success(" i am in this function ");
    const androidSettings = flutter_local_notifications.AndroidInitializationSettings(_androidNotificationIcon);
    const iosSettings = flutter_local_notifications.DarwinInitializationSettings(
      notificationCategories: [
        flutter_local_notifications.DarwinNotificationCategory(_categoryGeneralNotification,
            options: {flutter_local_notifications.DarwinNotificationCategoryOption.allowAnnouncement}),
        flutter_local_notifications.DarwinNotificationCategory(_categoryTransactions,
            options: {flutter_local_notifications.DarwinNotificationCategoryOption.allowAnnouncement}),
        flutter_local_notifications.DarwinNotificationCategory(_categorySupportMessage,
            options: {flutter_local_notifications.DarwinNotificationCategoryOption.allowAnnouncement}),
      ],
    );
    const settings = flutter_local_notifications.InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notificationsPlugin.initialize(settings, onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse);
  }

  Future<bool> resolveNotificationPermission(BuildContext context) async {
    final permissionHelper = PermissionHelper.notification(context);
    final hasPermission = await permissionHelper.checkPermission();
    return hasPermission;
  }

  Future<void> resolvePlatformImplementation() async {
    _notificationsPlugin.resolvePlatformSpecificImplementation<flutter_local_notifications.AndroidFlutterLocalNotificationsPlugin>()
      ?..createNotificationChannel(
          const flutter_local_notifications.AndroidNotificationChannel(_categoryGeneralNotification, "General Notifications"))
      ..createNotificationChannel(const flutter_local_notifications.AndroidNotificationChannel(_categoryTransactions, "Transaction Notifications"))
      ..createNotificationChannel(const flutter_local_notifications.AndroidNotificationChannel(_categorySupportMessage, "Support Messages"));
  }

  Future<void> showGeneralNotification({required String title, required String body, required Map<String, dynamic> data}) async {
    const androidDetails =
        flutter_local_notifications.AndroidNotificationDetails(_categoryGeneralNotification, "General Notifications", icon: _androidNotificationIcon);
    const iosDetails = flutter_local_notifications.DarwinNotificationDetails(categoryIdentifier: _categoryGeneralNotification);
    const notificationDetails = flutter_local_notifications.NotificationDetails(android: androidDetails, iOS: iosDetails);
    var playLoad = jsonEncode(data);

    Log.success("playLoad>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> >${(playLoad)}");

    return _notificationsPlugin.show(title.hashCode, title, body, notificationDetails, payload: playLoad);
  }

  void _onDidReceiveNotificationResponse(flutter_local_notifications.NotificationResponse details) {
      Log.success("playLoadffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >${(details)}");

    _streamController.add(details);
  }

  Future<void> pendingNotificationRequests() async {
    await _notificationsPlugin.cancelAll();
  }

  Future<flutter_local_notifications.NotificationAppLaunchDetails?> getInitialNotificationDetails() {
    return _notificationsPlugin.getNotificationAppLaunchDetails();
  }
}
