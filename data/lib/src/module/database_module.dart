import 'dart:async';
import 'dart:io';

import 'package:data/data.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:helpers/helpers.dart';
import 'package:injectable/injectable.dart';
import 'package:network/network.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

import '../database/database.dart';

@module
abstract class DatabaseModule {
  @singleton
  @preResolve
  Future<CacheService> getCacheService() async {
    var path = await cacheDirectory();
    var service = StorageCacheService(storagePath: path);
    await service.init();
    return service;
  }

  @singleton
  AppDatabase getInstance() {
    FutureOr<QueryExecutor> _openDatabase() async {
      final dbFolder = await getDatabasesPath();
      final file = File(path.join(dbFolder, 'app_database.sqlite'));
      return NativeDatabase(file);
    }

    var instance = LazyDatabase(_openDatabase);
    return AppDatabase(instance);
  }
}
