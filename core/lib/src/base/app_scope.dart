import 'dart:async' as async;

import 'package:core/src/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:network/network.dart';

part 'scope/error_handler.dart';

part 'scope/loader.dart';

abstract class ApplicationScope {
  static const Object _token = Object();

  static R? runZoned<R>(
    R Function() body, {
    required ErrorHandler errorHandler,
    // Loader Function()? loader,
    ConnectivityHelper? connectivityHelper,
  }) {
    // loader,
    current = _ApplicationScopeOverrides(
        errorHandler, connectivityHelper ?? ConnectivityHelper());
    return async.runZoned(body, zoneValues: {_token: current});
  }

  static late ApplicationScope current;

  ErrorHandler get errorHandler;

  // Loader Function() get loader => () => LoadingDialog();

  ConnectivityHelper get connectivityHelper;
}

class _ApplicationScopeOverrides extends ApplicationScope {
  final ErrorHandler _errorHandler;
  // final Loader Function()? _loader;
  @override
  final ConnectivityHelper connectivityHelper;
// this._loader,
  _ApplicationScopeOverrides(this._errorHandler, this.connectivityHelper);

  @override
  ErrorHandler get errorHandler => _errorHandler;

  // @override
  // Loader Function() get loader => _loader ?? super.loader;
}
