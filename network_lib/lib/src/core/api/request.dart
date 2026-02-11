import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';
import 'package:uuid/uuid.dart';


typedef ResponseParser<T> = FutureOr<T> Function(dynamic responseData);

class ApiRequest<T extends Object?> {
  final RequestType requestType;
  final String path;
  Map<String, dynamic>? headers;
  Map<String, dynamic>? queryParams;
  Map<String, dynamic>? pathParams;
  Object? data;
  ResponseParser<T>? responseParser;

  ApiRequest(
    this.requestType,
    this.path, {
    this.headers,
    this.queryParams,
    this.pathParams,
    this.data,
    this.responseParser,
  });

  static const _uuid = Uuid();

  String get _path {
    String path = this.path;
    final pathParams = this.pathParams;
    if (pathParams != null) {
      pathParams.forEach((key, value) {
        path = path.replaceAll("{$key}", value.toString());
      });
    }
    return path;
  }

  String get cacheKey {
    return _uuid.v5(
      Uuid.NAMESPACE_URL,
      Uri(path: _path, queryParameters: queryParams ?? {}).toString(),
    );
  }

  FutureOr<ApiResponse<T>> fetch(
    Dio dio, {
    String? baseUrl,
    CancelToken? cancelToken,
    ProgressCallback? receiveProgress,
    ProgressCallback? sendProgress,
  }) async {
    debugPrint(baseUrl ?? dio.options.baseUrl + _path);
    final RequestOptions options = RequestOptions(
      method: requestType.name,
      path: _path,
      baseUrl: baseUrl ?? dio.options.baseUrl,
      queryParameters: {
        ...?queryParams,
        ...dio.options.queryParameters,
      },
      data: data,
      headers: {
        ...?headers,
        ...dio.options.headers,
      },
      cancelToken: cancelToken,
      onSendProgress: sendProgress,
      onReceiveProgress: receiveProgress,
    );
    if (T != dynamic &&
        !(options.responseType == ResponseType.bytes ||
            options.responseType == ResponseType.stream)) {
      options.responseType = ResponseType.json;
    }
    final response = await dio.fetch(options);
    return ApiResponse(
      statusCode: response.statusCode,
      response: response,
      data: await responseParser?.call(response.data) ?? response.data as T,
    );
  }

  //* Create new function to upload media in background
  FutureOr<ApiResponse<T>> backgroundRequest(Dio dio,
      {String? baseUrl,
      CancelToken? cancelToken,
      ProgressCallback? receiveProgress,
      ProgressCallback? sendProgress,
      required List<String> tempDirectoryFileNames,
      required String fileFiled,}) async {
    debugPrint(baseUrl ?? dio.options.baseUrl + _path);
    final RequestOptions options = RequestOptions(
      method: requestType.name,
      path: _path,
      baseUrl: baseUrl ?? dio.options.baseUrl,
      queryParameters: {
        ...?queryParams,
        ...dio.options.queryParameters,
      },
      data: data,
      headers: {
        ...?headers,
        ...dio.options.headers,
      },
      cancelToken: cancelToken,
      onSendProgress: sendProgress,
      onReceiveProgress: receiveProgress,
    );
    if (T != dynamic &&
        !(options.responseType == ResponseType.bytes ||
            options.responseType == ResponseType.stream)) {
      options.responseType = ResponseType.json;
    }
    Interceptor authInterceptor = dio.interceptors
        .where((e) => e.runtimeType == AuthInterceptor)
        .first;
     final accessToken = (authInterceptor as AuthInterceptor).getAccessToken();
      if (accessToken?.isNotEmpty ?? false) {
      options.headers[HttpHeaders.authorizationHeader] = "Bearer $accessToken";
    }
     options.headers["device"] = Platform.isAndroid?1:Platform.isIOS?2:'unknown';
     if(!Platform.isAndroid && !Platform.isIOS) {
      throw UnsupportedError("Unsupported Platform");
     }
    Map<String, String>? stringHeaders =
        options.headers.map((key, value) => MapEntry(key, value.toString()));
    List<dynamic> newData = [];

    for (var entry in tempDirectoryFileNames) {
      newData.add((fileFiled, entry));
    }
    print(
        '==>>$baseUrl  :: ::${dio.options.baseUrl}  :::${_path}:: ${options.headers}');
    print('>>${newData} ::$stringHeaders');

    final response = await FileDownloader().upload(
      MultiUploadTask(
        url: baseUrl ?? dio.options.baseUrl + _path,
        headers: stringHeaders,
        httpRequestMethod: 'POST',
        files: newData,
        baseDirectory: BaseDirectory.applicationDocuments,
        updates: Updates.statusAndProgress,
      ),
      onProgress: (p0) {},
    );
    // ignore: prefer_typing_uninitialized_variables
    var responsBody;
    var tempResponse = jsonDecode(response.responseBody ?? '');
    if (tempResponse is Map<String, dynamic> &&
        tempResponse.isNotEmpty &&
        tempResponse.containsKey('mac') &&
        tempResponse.containsKey('value')) {
          Interceptor encryptionInterceptor= dio.interceptors.where((e)=>e.runtimeType==EncryptionInterceptor).first;
      var decrypted = (encryptionInterceptor as EncryptionInterceptor).decryption
          .decrypt(CipherData(
              mac: tempResponse["mac"], value: tempResponse["value"]));
      var decryptedData = jsonDecode(decrypted);
      responsBody = decryptedData;
    }
     print('--->>${response.status}  :: ${response.responseBody}');
    return ApiResponse(
      statusCode: response.responseStatusCode,
      response: Response(
          requestOptions: options,
          data: responsBody?? tempResponse,
          statusCode: response.responseStatusCode),
      data: await responseParser?.call(responsBody?? tempResponse) ?? (responsBody?? tempResponse) as T,
    );
  }

  execute() {}
}
