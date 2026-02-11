import 'dart:io';

import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:url_launcher/url_launcher.dart' as url_launcher;

const emailPatten = r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

const urlLinkValidation =
    r'^((?:.|\n)?)((http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)?[a-z0-9]+([\-\.]{1}[a-z0-9]+)([-A-Z0-9.]+)(/[-A-Z0-9+&@#/%=|!:,.;])?(\?[A-Z0-9+&@#/%=|!:‌​,.;]*)?)';

const namePattern = r'^[a-z A-Z,.\-]+$';

const minAge = 10;

const kGoogleApiKey = "AIzaSyBOTcaeAABR8NtYCcepFLddJWfcwXH3hmo";

Future<String> tempDirectory() async {
  final directory = await path_provider.getTemporaryDirectory();
  final _localPath = directory.path;
  final dirToSave = Directory(_localPath);
  bool hasExisted = await dirToSave.exists();
  if (!hasExisted) dirToSave.create();
  return dirToSave.path;
}

Future<String> downloadDirectory() async {
  final directory = Platform.isAndroid ? await path_provider.getExternalStorageDirectory() : await path_provider.getApplicationDocumentsDirectory();
  final _localPath = directory!.path;
  final dirToSave = Directory(_localPath);
  bool hasExisted = await dirToSave.exists();
  if (!hasExisted) dirToSave.create();
  return dirToSave.path;
}

Future<bool> launchUrl(String url) async {
  var canLaunch = await url_launcher.canLaunchUrl(Uri.parse(url));
  if (canLaunch) url_launcher.canLaunchUrl(Uri.parse(url));
  return canLaunch;
}

String convertTime(String time) {
  return DateFormat.jm().format(DateFormat.Hms().parse(time));
}

String convert24Time(
    DateTime time,
    ) {
  return DateFormat.jm().format(time);
}

String convertToServerTime(DateTime time) {
  return DateFormat.Hms().format(time);
}

String formatTimestamp(int timestamp) {
  var format = DateFormat('d MMM yyyy');
  var date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);
//  print("date ->${date}");
  return format.format(date);
}

String timeStepToLocal(int timestamp) {
 // print("timestamp ->${timestamp}");
  var format = DateFormat('yyyy-MM-dd HH:mm:ss');
  var date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  return format.format(date);
}

String readTimestamp(int timestamp) {
  var now = DateTime.now();
  var format = DateFormat('d MMM yyyy');
  var date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  var diff = date.difference(now).inDays;
  var time = '';
  if (diff <= 1 || diff > 0 && diff == 0 || diff > 0 && diff == 0 || diff > 0 && diff == 0) {
    time = format.format(date);
  } else {
    if (diff == 1) {
      time = diff.toString() + 'DAY AGO';
    } else {
      time = diff.toString() + 'DAYS AGO';
    }
  }
  return diff.toString();
}

String convertToServerDate(String date) {
  return DateFormat(serverDateFormat).format(DateFormat(localDateFormat).parse(date));
}

String convertToDisplayDate(String date) {
  return DateFormat(localDateFormat).format(DateFormat(serverDateFormat).parse(date));
}

DateTime convertStringToDateTime(String date) {
  return DateFormat(serverDateFormat).parse(date);
}

class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    if (newValue.text.startsWith(' ')) {
      final String trimedText = newValue.text.trimLeft();

      return TextEditingValue(
        text: trimedText,
        selection: TextSelection(
          baseOffset: trimedText.length,
          extentOffset: trimedText.length,
        ),
      );
    }

    return newValue;
  }
}
