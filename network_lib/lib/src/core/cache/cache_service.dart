import 'cached_response.dart';

abstract class CacheService {
  Future<void> init();

  Future<CachedResponse?> get(String key);

  Future<void> set(String? key, CachedResponse data);

  Future<void> remove(String key);

  Future<void> clear();

  Future<void> close();
}
