import 'dart:async';
import 'dart:convert';

import 'package:hive/hive.dart';

import 'cache_service.dart';
import 'cached_response.dart';

class StorageCacheService extends CacheService {
  final String? storageKey;
  final String? storagePath;
  late final LazyBox<Map<dynamic, dynamic>> _hiveBox;

  StorageCacheService({this.storageKey, this.storagePath});

  @override
  Future<void> init() async {
    _hiveBox = await Hive.openLazyBox(storageKey ?? 'storage_cache_service', path: storagePath);
  }

  @override
  Future<CachedResponse?> get(String key) {
    return _hiveBox.get(key).then((value) {
      if (value != null) {
        return CachedResponse(
          data: jsonDecode(value['data']),
          createAt: DateTime.fromMillisecondsSinceEpoch(value['createdAt'] ?? 0),
        );
      }
      return null;
    });
  }

  @override
  Future<void> set(String? key, CachedResponse data) {
    return _hiveBox.put(key, {
      'data': jsonEncode(data.data),
      'createdAt': data.createAt.millisecondsSinceEpoch,
    });
  }

  @override
  Future<void> remove(String key) {
    return _hiveBox.delete(key);
  }

  @override
  Future<void> clear() {
    return _hiveBox.clear();
  }

  @override
  Future<void> close() {
    return _hiveBox.close();
  }
}
