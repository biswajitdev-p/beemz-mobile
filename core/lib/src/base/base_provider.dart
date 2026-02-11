import 'dart:async';
import 'dart:io';

import 'package:core/src/base/app_scope.dart';
import 'package:core/src/base/mixin/mixin.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:network/network.dart';

class BaseProvider extends ChangeNotifier
    with StreamSubscriptionMixin, ApiHelperMixin {
  final BuildContext context;

  bool isClosed = false;

  ErrorHandler get errorHandler => ApplicationScope.current.errorHandler;

  // final Loader loader = ApplicationScope.current.loader();

  ConnectivityHelper get connectivityHelper =>
      ApplicationScope.current.connectivityHelper;

  BaseProvider(this.context) {
    Timer.run(onCreate);
  }

  @protected
  @mustCallSuper
  void onCreate() {}

  @override
  void dispose() {
    isClosed = true;
    cancelSubscriptions();
    super.dispose();
  }

  @protected
  @override
  void handleLoader(bool isLoading) {
    if (isLoading) {
      // loader.show(context);
    } else {
      // loader.dismiss(context);
    }
  }

  @mustCallSuper
  @protected
  Future<void> processData<T>(
    Stream<DataEvent<T>> stream, {
    bool showLoading = true,
    bool showErrorMsg = true,
    required void Function(T data) onSuccess,
    void Function(bool isLoading)? onLoading,
    void Function(ApiException exception)? onFailure,
  }) async {
    if (!connectivityHelper.hasInternet)
      onApiExceptions(InternetConnectionException());
    await for (var event in stream) {
      if (!isClosed) {
        processDataEvents<T>(
          event,
          onSuccess: onSuccess,
          showErrorMsg: showErrorMsg,
          onLoading: onLoading,
          onFailure: onFailure,
          showLoading: showLoading,
        );
      }
    }
  }

  @protected
  @override
  void onUnauthorized() {
    errorHandler.onUserUnauthorized(context);
  }

  @override
  void showErrorMessage(String message) {
    if (Platform.isAndroid) {    
         ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        padding: const EdgeInsetsDirectional.all(8),
      ),
    );
    } else if (Platform.isIOS) {
void showUploadSnackbar(BuildContext context) {
      final snackBar = SnackBar(
        content: Text(message),
        padding: const EdgeInsetsDirectional.all(8),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
    }
    

   
  }

  @override
  void showErrorDialog(String error) {
    errorHandler.showError(context, error);
  }

  @protected
  @override
  void onApiExceptions(ApiException exception) {
    errorHandler.onApiException(context, exception);
  }
}
