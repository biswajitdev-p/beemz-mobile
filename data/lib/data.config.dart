// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:core/core.dart' as _i6;
import 'package:data/data.dart' as _i3;
import 'package:data/src/module/database_module.dart' as _i15;
import 'package:data/src/module/network_module.dart' as _i17;
import 'package:data/src/module/preference_module.dart' as _i16;
import 'package:data/src/repository/auth_repository.dart' as _i13;
import 'package:data/src/repository/chat_repository.dart' as _i14;
import 'package:data/src/repository/event_repository.dart' as _i7;
import 'package:data/src/repository/link_list_repository.dart' as _i9;
import 'package:data/src/repository/product_repository.dart' as _i10;
import 'package:data/src/repository/socials_repository.dart' as _i11;
import 'package:data/src/repository/user_repository.dart' as _i12;
import 'package:dio/dio.dart' as _i5;
import 'package:dio/src/dio.dart' as _i8;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:network/network.dart' as _i4;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i1.GetIt> $intiDependencies(
  _i1.GetIt getIt, {
  String? environment,
  _i2.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i2.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final databaseModule = _$DatabaseModule();
  final preferenceModule = _$PreferenceModule();
  final networkModule = _$NetworkModule();
  gh.singleton<_i3.AppDatabase>(() => databaseModule.getInstance());
  await gh.singletonAsync<_i3.AppPref>(
    () => preferenceModule.getPreference(),
    preResolve: true,
  );
  await gh.singletonAsync<_i4.CacheService>(
    () => databaseModule.getCacheService(),
    preResolve: true,
  );
  gh.singleton<_i5.Dio>(() => networkModule.getDioInstance(
        pref: gh<_i3.AppPref>(),
        environment: gh<_i6.Environment>(),
      ));
  gh.singleton<_i5.Dio>(
    () => networkModule.getDioInstanceIp(
      pref: gh<_i3.AppPref>(),
      environment: gh<_i6.Environment>(),
    ),
    instanceName: 'DioIp',
  );
  gh.lazySingleton<_i7.EventListRepository>(
      () => _i7.EventListRepository(dio: gh<_i8.Dio>()));
  gh.lazySingleton<_i9.LinkListRepository>(
      () => _i9.LinkListRepository(dio: gh<_i8.Dio>()));
  gh.lazySingleton<_i10.ProductRepository>(() => _i10.ProductRepository(
        dio: gh<_i5.Dio>(),
        cacheService: gh<_i4.CacheService>(),
      ));
  gh.lazySingleton<_i11.SocialsRepository>(() => _i11.SocialsRepository(
        dio: gh<_i5.Dio>(),
        cacheService: gh<_i4.CacheService>(),
      ));
  gh.lazySingleton<_i12.UserRepository>(
      () => _i12.UserRepository(dio: gh<_i5.Dio>()));
  gh.singleton<_i3.WebSocket>(() =>
      networkModule.getSocketInstance(environment: gh<_i6.Environment>()));
  gh.lazySingleton<_i13.AuthRepository>(
      () => _i13.AuthRepository(dio: gh<_i5.Dio>()));
  gh.lazySingleton<_i14.ChatRepository>(
      () => _i14.ChatRepository(dio: gh<_i5.Dio>()));
  return getIt;
}

class _$DatabaseModule extends _i15.DatabaseModule {}

class _$PreferenceModule extends _i16.PreferenceModule {}

class _$NetworkModule extends _i17.NetworkModule {}
