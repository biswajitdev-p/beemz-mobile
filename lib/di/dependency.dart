import 'package:beemz/utils/firebase_utils.dart';
import 'package:beemz/utils/notification_helper.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:helpers/helpers.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class Singletons {
  Singletons._();

  static final Singletons I = Singletons._();

  final _getItInstance = GetIt.asNewInstance();

  Future<void> initDependencies(Environment environment) async {
    _getItInstance.registerSingleton<Environment>(environment);
    _getItInstance.registerSingleton<FirebaseUtils>(FirebaseUtils());
    _getItInstance.registerSingleton<NotificationHelper>(NotificationHelper());
    _getItInstance.registerSingleton<ConnectivityHelper>(ConnectivityHelper());
    _getItInstance.registerSingleton<EventBus>(EventBus(logPrinter: Log.debug));
    await intiDependencies(_getItInstance);
    initCacheManager(dio: dio);
  }

  GetIt get instance => _getItInstance;

  Environment get environment => _getItInstance<Environment>();

  ConnectivityHelper get connectivityHelper => _getItInstance<ConnectivityHelper>();

  AppPref get pref => _getItInstance<AppPref>();

  AppDatabase get database => _getItInstance<AppDatabase>();

  EventBus get eventBus => _getItInstance.get<EventBus>();

  WebSocket get socket => _getItInstance<WebSocket>();

  NotificationHelper get notificationHelper => _getItInstance<NotificationHelper>();

  FirebaseUtils get firebaseHelper => _getItInstance<FirebaseUtils>();

  Dio get dio => _getItInstance.get<Dio>();

  T call<T extends Object>([String? name]) => _getItInstance<T>(instanceName: name);
}

extension $DependencyExtension on BaseProvider {
  Environment get environment => Singletons.I.environment;

  ConnectivityHelper get connectivityHelper => Singletons.I.connectivityHelper;

  AppPref get pref => Singletons.I.pref;

  AppDatabase get database => Singletons.I.database;

  WebSocket get socket => Singletons.I.socket;

  EventBus get eventBus => Singletons.I.eventBus;

  FirebaseUtils get firebaseHelper => Singletons.I.firebaseHelper;

  NotificationHelper get notificationHelper => Singletons.I.notificationHelper;
}
