import 'dart:async';
import 'dart:io' as io;
import 'package:dio/dio.dart';
import '../interceptors/interceptors.dart';
import 'api/request.dart';
import 'api/response.dart';
import 'api/type.dart';
import 'cache/cache_service.dart';
import 'cache/cached_response.dart';
import 'event.dart';
import 'exception.dart';

abstract class BaseRepository with LogMixin {
  final Dio dio;
  final CacheService? cacheService;

  BaseRepository({required this.dio, this.cacheService});

  String? get baseUrl => null;

  Duration get cacheValidity => const Duration(minutes: 7);

  //* Added extra parameter to identify the background request [Note : background request logic work if there is single formdata filed key otherwise request might throw exception]
  Stream<DataEvent<T>> processApi<T>(
    ApiRequest<T> request, {
    bool fromCache = true,
    bool isBackgroundRequest = false,
    List<String> tempDirectoryFileNames = const [],
     String fileFiled = '',
  }) async* {
    yield const LoadingEvent(true);
    if (cacheService != null && fromCache) {
      yield* _getResponseFromCache(request);
    }
    yield* _getResponseFromNetwork(request,
        isBackgroundRequest: isBackgroundRequest,
        tempDirectoryFileNames: tempDirectoryFileNames,fileFiled: fileFiled);
  }

  Stream<DataEvent<T>> _getResponseFromCache<T>(ApiRequest<T> request) async* {
    if (request.requestType != RequestType.get) return;
    try {
      var cache = await cacheService?.get(request.cacheKey);
      if (cache == null) return;
      if (!cache.createAt.isAfter(DateTime.now().add(cacheValidity))) {
        cacheService?.remove(request.cacheKey);
        return;
      }
      var data = await request.responseParser?.call(cache.data) ?? cache.data;
      yield const LoadingEvent(false);
      yield SuccessEvent(data, isCache: true);
    } catch (error, stackTrace) {
      printError(error);
      printError(stackTrace);
    }
  }

  //* Added background upload support
  Stream<DataEvent<T>> _getResponseFromNetwork<T>(
    ApiRequest<T> request, {
    CancelToken? cancelToken,
    ProgressCallback? receiveProgress,
    ProgressCallback? sendProgress,
    bool isBackgroundRequest = false,
    List<String> tempDirectoryFileNames = const [],
    String fileFiled ='',
  }) async* {
    try {
      ApiResponse<T> response;
      if (isBackgroundRequest && tempDirectoryFileNames.isNotEmpty && fileFiled.isNotEmpty) {
        response = await request.backgroundRequest(
          dio,
          baseUrl: baseUrl,
          cancelToken: cancelToken,
          receiveProgress: receiveProgress,
          sendProgress: sendProgress,
          tempDirectoryFileNames: tempDirectoryFileNames,
          fileFiled: fileFiled
        );
      } else {
        response = await request.fetch(
          dio,
          baseUrl: baseUrl,
          cancelToken: cancelToken,
          receiveProgress: receiveProgress,
          sendProgress: sendProgress,
        );
      }

      yield const LoadingEvent(false);
      yield SuccessEvent(response.data, statusCode: response.statusCode);
      // print(request.path);
      // print(request);
      //  print(response.data);
      //TODO: check why caching is not working
      // _saveCacheResponse(request, response);
    } on DioError catch (dioError) {
      yield const LoadingEvent(false);
      if (dioError.error is TokenExpiredException) {
        yield* processApi(request);
      } else if (dioError.error is io.SocketException ||
          dioError.error is io.HttpException) {
        yield FailureEvent(
            InternetConnectionException(message: dioError.error.toString()));
      } else {
        print("${dioError} dioErrordioErrordioErrordioErrordioError");
        var apiException = handleDioError(dioError);
        if (apiException != null) yield FailureEvent(apiException);
      }
    } on io.SocketException catch (error, stacktrace) {
      yield const LoadingEvent(false);
      yield FailureEvent(InternetConnectionException(message: error.message));
      printError(error);
      printError(stacktrace);
    } on io.HttpException catch (error, stacktrace) {
      yield const LoadingEvent(false);
      yield FailureEvent(InternetConnectionException(message: error.message));
      printError(error);
      printError(stacktrace);
    } catch (error, stacktrace) {
      yield const LoadingEvent(false);
      printError(error);
      printError(stacktrace);
    }
  }

  Future<void> _saveCacheResponse(
      ApiRequest request, ApiResponse response) async {
    if (request.requestType != RequestType.get) return;
    cacheService?.set(request.cacheKey,
        CachedResponse(data: response.response.data, createAt: DateTime.now()));
  }

  ApiException? handleDioError(DioError dioError) {
    switch (dioError.type) {
      case DioErrorType.connectionTimeout:
      case DioErrorType.sendTimeout:
      case DioErrorType.receiveTimeout:
        return const TimeoutException();
      case DioErrorType.badResponse:
        if (dioError.response?.statusCode == io.HttpStatus.unauthorized) {
          return const UnauthorizedException();
        } else if (dioError.response?.data != null) {
          return _handleResponseError(dioError);
        }
        break;
      case DioErrorType.unknown:
        throw dioError;
      case DioErrorType.cancel:
        break;
      case DioErrorType.badCertificate:
        break;
      case DioErrorType.connectionError:
        break;
    }
    return null;
  }

  ApiResponseException _handleResponseError(DioError dioError) {
    String? message;
    Map<String, dynamic>? error;
    final responseData = dioError.response?.data;
    if (responseData is Map<String, dynamic>) {
      if (responseData['message'] is String) message = responseData['message'];
      if (responseData['error'] is Map<String, dynamic>) {
        error = responseData['error'];
      }
    }
    return ApiResponseException(
        statusCode: dioError.response?.statusCode ?? -1,
        message: message,
        error: error);
  }
}
