import 'dart:io' as io;
import 'package:dio/dio.dart';
import '../core/exception.dart';
import 'interceptors.dart';

class RefreshTokenInterceptor extends QueuedInterceptor with LogMixin {
  final Dio _refreshDio;
  final String refreshTokenUrl;
  final TokenDataCallback onNewTokenData;
  final GetTokenCallback getRefreshToken;

  RefreshTokenInterceptor({
    required this.refreshTokenUrl,
    required this.onNewTokenData,
    required this.getRefreshToken,
    required Dio refreshDio,
  }) : _refreshDio = refreshDio;

  @override
  Future<void> onError(DioError err, ErrorInterceptorHandler handler) async {
    if (err.type == DioErrorType.badResponse && err.response?.statusCode == 401) {
      try {
        await _refreshToken();
        return handler.reject(DioError(
          type: DioErrorType.unknown,
          requestOptions: err.requestOptions,
          error: TokenExpiredException(),
        ));
      } on DioError catch (dioError) {
        return handler.next(dioError);
      } catch (error) {
        return handler.reject(DioError(type: DioErrorType.unknown, requestOptions: err.requestOptions, error: error));
      }
    }
    handler.next(err);
  }

  Future<void> _refreshToken() async {
    try {
      Response response = await _refreshDio.get(
        refreshTokenUrl,
        options: Options(headers: {io.HttpHeaders.authorizationHeader: "Bearer ${getRefreshToken()}"}),
      );
      final tokenData = parseTokenData(response);
      if (tokenData == null) {
        throw ApiException(message: '[accessToken] and [refreshToken] should be provided in cookie');
      } else {
        onNewTokenData(tokenData);
      }
    } on DioError catch (error) {
      if (error.type == DioErrorType.badResponse && error.response?.statusCode == 422) return;
      rethrow;
    }
  }
}
