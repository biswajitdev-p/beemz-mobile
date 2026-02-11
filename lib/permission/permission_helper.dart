import 'dart:io';

import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:permission_manager/permission_manager.dart';

import '../generated/l10n.dart';
import '../widgets/widgets.dart';

class PermissionHelper {
  final BuildContext context;
  final Permission permission;
  final String permissionName;
  final IconData icon;
  final String description;

  const PermissionHelper({
    required this.context,
    required this.icon,
    required this.permissionName,
    required this.permission,
    required this.description,
  });

  factory PermissionHelper.contact(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.contacts,
      icon: Icons.contacts,
      description: S.of(context).descContactPermission,
      permissionName: S.of(context).permissionContact,
    );
  }

  factory PermissionHelper.camera(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.photos,
      icon: Icons.camera_alt,
      description: S.current.descCameraPermission,
      permissionName: S.current.permissionCamera,
    );
  }

  factory PermissionHelper.storage(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.storage,
      icon: Icons.sd_storage,
      description: S.current.descStoragePermission,
      permissionName: S.current.permissionStorage,
    );
  }

  factory PermissionHelper.photos(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.photos,
      icon: Icons.photo_library,
      description: S.current.descPhotosPermission,
      permissionName: S.current.permissionPhotos,
    );
  }

  factory PermissionHelper.location(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.location,
      icon: Icons.location_on,
      description: S.current.descLocationPermission,
      permissionName: S.current.permissionLocation,
    );
  }

 factory PermissionHelper.locationAlways(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.locationAlways,
      icon: Icons.location_on,
      description: S.current.descAlwaysLocationPermission,
      permissionName: S.current.permissionLocationAlways,
    );
  }

  // factory PermissionHelper.microphone(BuildContext context) {
  //   return PermissionHelper(
  //     context: context,
  //     permission: Permission.microphone,
  //     icon: Icons.mic,
  //     description: S.current.microphonePermissionDesc,
  //     permissionName: S.current.permissionMicrophone,
  //   );
  // }

  Future<bool> get hasPermission => permission.isGranted;

  Future<bool> requestPermission() async {
    /*var isContinue = await showPermissionsDialog(
      context: context,
      description: description,
      icon: icon,
    );
    if (isContinue == true) {
      var result = await permission.request();
      if (result == PermissionStatus.granted || result == PermissionStatus.limited) {
        return true;
      } else if (result == PermissionStatus.permanentlyDenied) {
        onPermissionDenied();
      }
    }*/
    var result = await permission.request();
    if (result == PermissionStatus.granted || result == PermissionStatus.limited) {
      return true;
    } else if (result == PermissionStatus.permanentlyDenied) {
      onPermissionDenied();
    }
    return false;
  }

  Future<bool> checkPermission({showDeniedDialog = true,isFromAlwaysLocation = false}) async {
    var status = await permission.status;
    if (status == PermissionStatus.granted || (Platform.isIOS && status == PermissionStatus.limited)) {
      return true;
    } else if (status == PermissionStatus.permanentlyDenied || status == PermissionStatus.neverAskAgain) {
      if (showDeniedDialog) {
        onPermissionDenied();
      } else if (isFromAlwaysLocation) {
        onAlwaysLocationPermissionDenied();
      }
      return false;
    } else {
      return requestPermission();
    }
  }

  Future<bool> checkPermissionGranted() async {
    var status = await permission.status;
   // Log.debug("GetLocationPermissionStatus: $status");
    if (status == PermissionStatus.granted || (Platform.isIOS && status == PermissionStatus.limited)) {
      return true;
    } else if (status == PermissionStatus.permanentlyDenied || status == PermissionStatus.neverAskAgain) {
      return false;
    } else {
      return false;
    }
  }

  void onPermissionDenied() {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: S.current.titlePermissionDenied,
        subTitle: S.current.descPermissionDenied(permissionName),
        positiveButton: AppDialogButton(
          label: S.current.btnGoToSettings,
          onPressed: () {
            Navigator.of(context).pop();
            openAppSettings();
          },
        ),
        negativeButton: AppDialogButton(label: S.current.btnCancel, onPressed: null),
      ),
    );
  }

  void onAlwaysLocationPermissionDenied() {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: S.of(context).locationLogsAndTrustSystem,
        subTitle: S.of(context).descLocaitonLogs,
        positiveButton: AppDialogButton(
          label: S.current.btnGoToSettings,
          onPressed: () {
            Navigator.of(context).pop();
            openAppSettings();
          },
        ),
        negativeButton: AppDialogButton(label: S.current.btnCancel, onPressed: null),
      ),
    );
  }
}
