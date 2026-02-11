/*
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:helpers/helpers.dart';
import 'package:retry/retry.dart';

class FirebaseUtils {
  FirebaseUtils._();

  static final FirebaseUtils instance = FirebaseUtils._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final String _androidChannelId = "beemz";
  final String _androidChannelName = "beemz";
  final String _androidChannelDescription = "General notification channel";

  Stream<RemoteMessage> get onMessage => FirebaseMessaging.onMessage;

  Stream<RemoteMessage> get onMessageOpenedApp => FirebaseMessaging.onMessageOpenedApp;

  Stream<String?> get onSelectNotification => _onSelectNotificationController.stream;

  final StreamController<String?> _onSelectNotificationController = StreamController.broadcast();

  Future<RemoteMessage?> get initialMessage {
    return _messaging.getInitialMessage();
  }

  Future<List<StreamSubscription>> init() async {
    List<StreamSubscription> listSubscription = [];
    if (Platform.isAndroid) {
      createNotificationChannel();
    } else if (Platform.isIOS) {
      await _messaging.requestPermission(alert: true, announcement: true, badge: true, sound: true, provisional: true);
    }

    const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher_round');
    const initializationSettingsIOS = IOS();
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    _localNotificationsPlugin.initialize(
      initializationSettings,
      onSelectNotification: (payload) async => _onSelectNotificationController.add(payload),
    );
    getFirebaseToken().then((value) {
      Log.debug("Firebase Token => $value");
    });
    return listSubscription;
  }

  void dispose() {
    _onSelectNotificationController.close();
  }

  @protected
  Future<void> createNotificationChannel() async {
    if (!Platform.isAndroid) return;
    AndroidNotificationChannel androidNotificationChannel = AndroidNotificationChannel(
      _androidChannelId,
      _androidChannelName,
      description: _androidChannelDescription,
      enableVibration: true,
      enableLights: true,
      importance: Importance.max,
      playSound: true,
      showBadge: true,
    );
    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidNotificationChannel);
  }

  Future<String> getFirebaseToken() {
    return retry(
      () => _messaging.getToken(),
      delayFactor: const Duration(milliseconds: 100),
    ).then((value) => value ?? "");
  }

  Future<void> deleteFirebaseToken() {
    return _messaging.deleteToken();
  }

  Future<void> showNotification(String title, String body, [Map<String, dynamic> data = const {}]) async {
    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
      _androidChannelId,
      _androidChannelName,
      channelDescription: _androidChannelDescription,
    );
    var iOSChannelSpecifics = const IOSNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true);
    var platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics, iOS: iOSChannelSpecifics);
    var payload = jsonEncode(data);
    _localNotificationsPlugin.show(title.hashCode, title, body, platformChannelSpecifics, payload: payload);
  }

  void cancelNotification(int id) {
    _localNotificationsPlugin.cancel(id);
  }
}
*/

import 'dart:async';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:retry/retry.dart';

class FirebaseUtils {
  FirebaseUtils();

  late final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initializeApp() async {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    getToken().then((value) {
      Singletons.I.pref.pushToken = value.toString();
      "FirebaseHelper.token => $value".debug();
    });
  }

  Future<String?> getToken() {
    return retry(
      _messaging.getToken,
      retryIf: (exception) => exception is PlatformException,
      maxAttempts: 3,
      delayFactor: const Duration(milliseconds: 100),
    ).onError((error, stackTrace) {
      "FirebaseHelper.token -> $error".error();
      return null;
    });
  }

  Future<void> deleteToken() {
    return _messaging.deleteToken();
  }


  Future<RemoteMessage?> getInitialMessage() => _messaging.getInitialMessage();

  StreamSubscription<RemoteMessage> onMessage(void Function(RemoteMessage message) listener) => FirebaseMessaging.onMessage.listen(listener);

  StreamSubscription<RemoteMessage> onMessageOpenedApp(void Function(RemoteMessage message) listener) => FirebaseMessaging.onMessageOpenedApp.listen(listener);

  void onBackgroundMessageHandler(Future<void> Function(RemoteMessage message) listener) => FirebaseMessaging.onBackgroundMessage(listener);
}

