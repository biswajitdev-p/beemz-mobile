import 'package:flutter/services.dart';

import 'permission_manager_platform_interface.dart';
import 'src/codec.dart';
import 'src/permission_status.dart';
import 'src/permissions.dart';
import 'src/service_status.dart';

/// An implementation of [PermissionManagerPlatform] that uses [MethodChannel]s.
class MethodChannelPermissionManager extends PermissionManagerPlatform {
  /// Checks the current status of the given [Permission].
  static const MethodChannel _methodChannel = MethodChannel('com.elaunch.permissions');

  @override
  Future<PermissionStatus> checkPermissionStatus(Permission permission) async {
    final status = await _methodChannel.invokeMethod('checkPermissionStatus', permission.value);
    return Codec.decodePermissionStatus(status);
  }

  /// Checks the current status of the service associated with the given
  /// [Permission].
  ///
  /// Notes about specific permissions:
  /// - **[Permission.phone]**
  ///   - Android:
  ///     - The method will return [ServiceStatus.notApplicable] when:
  ///       - the device lacks the TELEPHONY feature
  ///       - TelephonyManager.getPhoneType() returns PHONE_TYPE_NONE
  ///       - when no Intents can be resolved to handle the `tel:` scheme
  ///     - The method will return [ServiceStatus.disabled] when:
  ///       - the SIM card is missing
  ///   - iOS:
  ///     - The method will return [ServiceStatus.notApplicable] when:
  ///       - the native code can not find a handler for the `tel:` scheme
  ///     - The method will return [ServiceStatus.disabled] when:
  ///       - the mobile network code (MNC) is either 0 or 65535. See
  ///          https://stackoverflow.com/a/11595365 for details
  ///   - **PLEASE NOTE that this is still not a perfect indication** of the
  ///     device's capability to place & connect phone calls as it also depends
  ///     on the network condition.
  @override
  Future<ServiceStatus> checkServiceStatus(Permission permission) async {
    final status = await _methodChannel.invokeMethod('checkServiceStatus', permission.value);
    return Codec.decodeServiceStatus(status);
  }

  /// Opens the app settings page.
  ///
  /// Returns [true] if the app settings page could be opened, otherwise
  /// [false].
  @override
  Future<bool> openAppSettings() async {
    return _methodChannel.invokeMethod('openAppSettings').then((value) => value ?? false);
  }

  /// Requests the user for access to the supplied list of [Permission]s, if
  /// they have not already been granted before.
  ///
  /// Returns a [Map] containing the status per requested [Permission].
  @override
  Future<Map<Permission, PermissionStatus>> requestPermissions(List<Permission> permissions) async {
    final data = Codec.encodePermissions(permissions);
    final status = await _methodChannel.invokeMethod('requestPermissions', data);
    return Codec.decodePermissionRequestResult(Map<int, int>.from(status));
  }

  /// Checks if you should show a rationale for requesting permission.
  ///
  /// This method is only implemented on Android, calling this on iOS always
  /// returns [false].
  @override
  Future<bool> shouldShowRequestPermissionRationale(Permission permission) async {
    return _methodChannel
        .invokeMethod('shouldShowRequestPermissionRationale', permission.value)
        .then((value) => value ?? false);
  }
}
