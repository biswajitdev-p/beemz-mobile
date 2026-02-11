import 'dart:io';

import 'package:core/core.dart' as core;
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:network/network.dart';

@module
abstract class NetworkModule {
  int get _deviceType {
    if (Platform.isAndroid) {
      return 1;
    } else if (Platform.isIOS) {
      return 2;
    } else {
      throw UnsupportedError("Unsupported Platform");
    }
  }

  @singleton
  Dio getDioInstance(
      {required AppPref pref, required core.Environment environment}) {
    var config = environment.config;
    void onNewTokenData(TokenData data) {
      pref.userToken = data.accessToken;
      pref.refreshToken = data.refreshToken;
    }

    var options = BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: const Duration(milliseconds: 60000),
      receiveTimeout: const Duration(milliseconds: 60000),
      sendTimeout: const Duration(milliseconds: 60000),
      headers: {
        Headers.contentTypeHeader: Headers.jsonContentType,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    );

    var dio = Dio(options);
    final refreshDio = Dio(options);

    LoggingInterceptor loggingInterceptor = LoggingInterceptor();
    EncryptionInterceptor encryptionInterceptor = EncryptionInterceptor(
      encryptionKey: config.encryptionKey,
      encryptionIv: config.encryptionIv,
      decryptionKey: config.decryptionKey,
      decryptionIv: config.decryptionIv,
      logEnabled: environment.config.isLogEnabled,
    );
    /*RefreshTokenInterceptor refreshTokenInterceptor = RefreshTokenInterceptor(
        refreshTokenUrl: "${environment.config.baseUrl}user/refreshToken",
        onNewTokenData: onNewTokenData,
        logEnabled: environment.config.isLogEnabled,
        getRefreshToken: () => pref.refreshToken,
        getHeadersCallback: () => {"device": _deviceType});*/

    RefreshTokenInterceptor refreshTokenInterceptor = RefreshTokenInterceptor(
      refreshTokenUrl: "${environment.config.baseUrl}user/refreshToken",
      getRefreshToken: () => pref.refreshToken,
      onNewTokenData: onNewTokenData,
      refreshDio: refreshDio,
    );

    dio.interceptors.addAll([
      AuthInterceptor(
        onNewTokenData: onNewTokenData,
        getAccessToken: () => pref.userToken,
      ),
      InterceptorsWrapper(onRequest: (options, handler) {
        options.headers["device"] = _deviceType;
        handler.next(options);
      }),
      loggingInterceptor,
      encryptionInterceptor,
      refreshTokenInterceptor,
    ]);
    return dio;
  }

  @Named("DioIp")
  @singleton
  Dio getDioInstanceIp(
      {required AppPref pref, required core.Environment environment}) {
    var config = environment.config;

    void onNewTokenData(TokenData data) {
      pref.userToken = data.accessToken;
      pref.refreshToken = data.refreshToken;
    }

    LoggingInterceptor loggingInterceptor = LoggingInterceptor();

    var options = BaseOptions(
      baseUrl: config.baseUrlIP,
      connectTimeout: const Duration(milliseconds: 60000),
      receiveTimeout: const Duration(milliseconds: 60000),
      sendTimeout: const Duration(milliseconds: (60000 * 5)),
      headers: {
        Headers.contentTypeHeader: Headers.jsonContentType,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    );

    final dio = Dio(options);
    final refreshDio = Dio(options);

    EncryptionInterceptor encryptionInterceptor = EncryptionInterceptor(
      encryptionKey: config.encryptionKey,
      encryptionIv: config.encryptionIv,
      decryptionKey: config.decryptionKey,
      decryptionIv: config.decryptionIv,
    );
    refreshDio.interceptors.addAll([
      if (environment.config.isLogEnabled) loggingInterceptor,
      encryptionInterceptor,
    ]);
    /*RefreshTokenInterceptor refreshTokenInterceptor = RefreshTokenInterceptor(
        refreshTokenUrl: "${environment.config.baseUrlIP}user/refreshToken",
        onNewTokenData: onNewTokenData,
        getRefreshToken: () => pref.refreshToken,
        getHeadersCallback: () => {"device": _deviceType});*/

    RefreshTokenInterceptor refreshTokenInterceptor = RefreshTokenInterceptor(
      refreshTokenUrl: "${environment.config.baseUrlIP}user/refreshToken",
      getRefreshToken: () => pref.refreshToken,
      onNewTokenData: onNewTokenData,
      refreshDio: refreshDio,
    );

    dio.interceptors.addAll([
      AuthInterceptor(
        onNewTokenData: onNewTokenData,
        getAccessToken: () => pref.userToken,
      ),
      InterceptorsWrapper(onRequest: (options, handler) {
        options.headers["device"] = _deviceType;
        handler.next(options);
      }),
      loggingInterceptor,
      encryptionInterceptor,
      refreshTokenInterceptor,
    ]);
    return dio;
  }

  @singleton
  WebSocket getSocketInstance({required core.Environment environment}) {
    return WebSocket(environment.config.socketUrl);
  }
}
