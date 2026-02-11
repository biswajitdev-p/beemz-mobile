import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:beemz/app/app.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/environment/environment.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/utils/firebase_utils.dart';
import 'package:beemz/widgets/common/deeplinking.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:drift_local_storage_inspector/drift_local_storage_inspector.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_kronos/flutter_kronos.dart';

import 'package:helpers/helpers.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:storage_inspector/storage_inspector.dart';
import 'package:http/http.dart' as http;

part 'error_handler.dart';

const simplePeriodicTask = "simplePeriodicTask";
const simplePeriodic1HourTask = "simplePe"
    "riodic1HourTask";
const iOSTask = "com.beemxyz.location";
var lat = 0.0, long = 0.0, place;
List<SocialsData> postData = [];
StreamSubscription? sub;

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Singletons.I.initDependencies(EnvironmentImpl.fromEnvironment());
  final firebaseHelper = Singletons.I<FirebaseUtils>();
  await _initFirebase(firebaseHelper);
  final DeeplinkHelper deeplinkHelper = DeeplinkHelper();
  final ConnectivityHelper connectivityHelper = ConnectivityHelper();
  final initialRoute =
      await deeplinkHelper.getInitialUri().then((value) => value?.path);
  await setCurrentTime();
  
/////
  /*Log.debug("WorkManagerInitialize");
  await Workmanager().initialize(
    callbackDispatcher,
    // isInDebugMode: true,
    
  );*/

  //Log.debug("BackgroundFetchRegister");
  // BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);

  if (kDebugMode) {
    _initStorageInspector(
      appDatabase: Singletons.I.database,
    );
  }

  ApplicationScope.runZoned(
    () => runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => AppProvider(context)),
          ChangeNotifierProvider(
              create: (context) => NotificationCountProvider(context),
              lazy: false),
        ],
        child:
            // ExampleApp()
            // MyApp()
            BeemzApp(
          connectivityHelper: connectivityHelper,
          deeplinkHelper: deeplinkHelper,
          navigatorKey: navigatorKey,
          initialRoute: initialRoute,
        ),
      ),
    ),
    errorHandler: _ErrorHandler(),
    // loader: () => LoadingDialog(),
  );
}

Future<void> _initFirebase(FirebaseUtils firebaseUtils) async {
  await firebaseUtils.initializeApp();
}

Future<void> _initStorageInspector({required AppDatabase appDatabase}) async {
  var driver = StorageServerDriver(bundleId: 'com.beemxyz')
    ..addSQLServer(
        DriftSQLDatabaseServer(id: "1", name: "App DB", database: appDatabase));
  return driver.start();
}

Future<DateTime> setCurrentTime() async {
  FlutterKronos.sync();
  int? currentTimeMs;
  try {
    currentTimeMs = await FlutterKronos.getCurrentTimeMs;
  } on PlatformException {}
  DateTime? localTime = currentTimeMs != null
      ? DateTime.fromMillisecondsSinceEpoch(currentTimeMs, isUtc: true)
      // .toLocal()
      : DateTime.now();

  return localTime;
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

@pragma('vm:entry-point')
Future<void> backGroundHandler(RemoteMessage message) async {
  var stringifyData = jsonDecode(message.data['stringify']);
  DateTime currentTime;
  //* Get the current UTC time and set it in the currentTime variable
  currentTime = await setCurrentTime();

  //* Set Value
  //String? baseUrl = 'https://api.beemxyz.com/'; //* Live
  
  String? baseUrl ="https://api.beemxyz.com/";

  //String? baseUrl = 'http://192.168.0.94:7009'; //* Local

  String? to = message.data['senderId'] ?? '';
  String? from = stringifyData['receiverId'] ?? '';
  String? event = "delivered";
  String? type = (stringifyData['convType'] ?? '0').toString();
  String? chatId = stringifyData['chatId'] ?? '';
  String? mId = stringifyData['mId'] ?? '';

  //* Perform your API call here
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/chat/delivery/update'),
      headers: {
        'Content-Type': 'application/json',
        'env': 'test',
      },
      body: jsonEncode({
        "to": to,
        "mId": mId,
        "from": from,
        "event": event,
        "type": int.parse(type),
        "chatId": chatId,
        "time": currentTime.millisecondsSinceEpoch,
      }),
    );

    print('==-=-??>>> Data : ${response.body}');
  } catch (e) {
    print('==-=-??>>> Error during API call: $e');
  }
}

// In Business follow and following button functionality (Complete)
// I fixed the navigation issue in the user's personal profile. If there's a business in the list, it will go to the business profile, and if it's a user, their profile will open.