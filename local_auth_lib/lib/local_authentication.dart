library local_authentication;

import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
part './src/auth_strings.dart';
part './src/biometric_type.dart';
part './src/status.dart';

class LocalAuthentication {
  static const MethodChannel _channel = MethodChannel('com.elaunch.local_authentication');

  static Future<bool> get isDeviceSupported =>
      _channel.invokeMethod<bool>("isDeviceSupported").then((value) => value ?? false);

  static Future<bool> get canAuthenticateWithBiometrics =>
      _channel.invokeMethod<bool>("canAuthenticateWithBiometrics").then((value) => value ?? false);

  static Future<bool> get canAuthenticateWithDeviceCredential =>
      _channel.invokeMethod<bool>("canAuthenticateWithDeviceCredential").then((value) => value ?? false);

  static Future<List<BiometricsType>> get listAvailableBiometric =>
      _channel.invokeListMethod<String>("getAvailableBiometrics").then((value) =>
          value
              ?.map((e) => BiometricsType.values.firstWhere((type) => type.toString().split('.').last == e))
              .toList() ??
          <BiometricsType>[]);

  static Future<bool> stopAuthentication() =>
      _channel.invokeMethod<bool>("stopAuthentication").then((value) => value ?? false);

  static Future<bool> openSecuritySettings() =>
      _channel.invokeMethod<bool>("openSecuritySettings").then((value) => value ?? false);

  static Future<AuthenticationStatus> authenticate({
    required String localizedReason,
    bool useDeviceCredentials = false,
    bool isConfirmationRequired = false,
    bool useErrorDialogs = false,
    AuthStrings authStrings = const AuthStrings(),
  }) async {
    return _channel.invokeMethod<String>("authenticate", {
      "localizedReason": localizedReason,
      "useDeviceCredentials": useDeviceCredentials,
      "isConfirmationRequired": isConfirmationRequired,
      "useErrorDialogs": useErrorDialogs,
      ...authStrings.args,
    }).then(
      (value) => AuthenticationStatus.values.firstWhere((element) => element.toString().split('.').last == value,
          orElse: () => AuthenticationStatus.Unknown),
    );
  }
}
