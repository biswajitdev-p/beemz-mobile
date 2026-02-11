import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart' as mime;
import 'interceptors.dart';

class AuthInterceptor extends Interceptor {
  final TokenDataCallback onNewTokenData;
  final GetTokenCallback getAccessToken;

  AuthInterceptor({required this.onNewTokenData, required this.getAccessToken});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Get MIME type based on the file extension
    final mimeType = mime.lookupMimeType(options.uri.path);

    // Function to check if the MIME type is supported
    bool isSupportedMimeType(String? mimeType) {
      if (mimeType == null) return false;
      return mimeType.contains('image/') ||
          mimeType.contains('video/') ||
          mimeType.contains('audio/') ||
          mimeType.contains('text/') ||
          mimeType.contains('model/') ||
          mimeType.contains('application/');
    }

    // Check if request type is GET and MIME type is supported
    if (options.method == 'GET' && isSupportedMimeType(mimeType)) {
      // Do not add the authorization header
      handler.next(options);
    } else {
      // Add the authorization header if the token is available
      final accessToken = getAccessToken();
      if (accessToken?.isNotEmpty ?? false) {
        options.headers[HttpHeaders.authorizationHeader] =
            "Bearer $accessToken";
      }
      handler.next(options);
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final tokenData = parseTokenData(response);
    if (tokenData != null) onNewTokenData(tokenData);
    super.onResponse(response, handler);
  }
}
