import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_manager/permission_manager.dart';

import 'permission_dialog.dart';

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


  factory PermissionHelper.notification(BuildContext context) {
    return PermissionHelper(
      context: context,
      permission: Permission.notification,
      icon: Icons.notifications_outlined,
      description: "We will keep you updated with latest updates and send your account information timely through the push notifications.",
      permissionName: "descNotificationPermission",
    );
  }

  Future<bool> get hasPermission => permission.isGranted;

  Future<bool> requestPermission() async {
    bool? isContinue = await showPermissionDialog(context: context, description: description, icon: icon);
    if (isContinue == true) {
      var result = await permission.request();
      if (result == PermissionStatus.granted || result == PermissionStatus.limited) {
        return true;
      } else if (result == PermissionStatus.permanentlyDenied) {
        onPermissionDenied();
      }
    }
    return false;
  }

  Future<bool> checkPermission() async {
    var status = await permission.status;
    if (status == PermissionStatus.granted || (Platform.isIOS && status == PermissionStatus.limited)) {
      return true;
    } else if (status == PermissionStatus.permanentlyDenied || status == PermissionStatus.neverAskAgain) {
      onPermissionDenied();
      return false;
    } else {
      return requestPermission();
    }
  }

  void onPermissionDenied() {
    /*showDialog(
      context: context,
      builder: (context) => CommonDialog(
        title: AppLocalization.current.permissionDenied,
        description: AppLocalization.current.permissionDeniedDesc(permissionName),
        positiveButtonText: AppLocalization.current.btnGoToSettings,
        positiveButtonTap: () {
          Navigator.of(context).pop();
          openAppSettings();
        },
        negativeButtonText: AppLocalization.current.cancel,
      ),
    );*/
  }
}
