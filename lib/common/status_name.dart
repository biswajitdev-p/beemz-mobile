import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/video_view_player.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';

// import 'package:dart_emoji/dart_emoji.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:flutter_emoji/flutter_emoji.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:linkify/linkify.dart';
import 'package:open_filex/open_filex.dart';
import 'package:resources/resources.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart' as url_launch;
import 'package:url_launcher/url_launcher_string.dart';

String getStatusName(int status) {
  // Log.debug("GetStatusCode: $status");
  var statusName = "";
  if (status == 0 || status == 4) {
    statusName = "link";
  } else if (status == 1 || status == 2) {
    statusName = "requested";
  } else if (status == 3) {
    statusName = "linked";
  }
  /*else if (status == 4) {
    statusName = "rejected";
  }*/
  return statusName;
}

getChatButtonForList({
  required bool isContactPermission,
  required bool isPublic,
  required int contact,
  required int friendStatus,
  EdgeInsetsGeometry? margin,
  double? height,
  double? iconHeight,
  double? width,
  Color? color,
  Color? iconColor,
}) {
  if ((isContactPermission && contact == 1) ||
      (isPublic) ||
      friendStatus == 3) {
    return Container(
      margin: margin ?? const EdgeInsetsDirectional.all(8),
      height: height ?? 30,
      width: width ?? 30,
      decoration: BoxDecoration(
        color: color ?? AppColor.lightCard,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Center(
        child: AppImage.asset(
          AppImages.chat,
          height: iconHeight ?? 24,
          color: iconColor ?? AppColor.textPrimaryDark,
        ),
      ),
    );
  } else {
    return const SizedBox.shrink();
  }
}

getNavigateButtonForList({
  required bool isBeemzOnly,
  required bool isNotSharing,
  required bool isPublic,
  required bool isLinkedContact,
  required bool isNavigation,
  required int friendStatus,
  required int contact,
  EdgeInsetsGeometry? margin,
  double? height,
  double? iconHeight,
  double? width,
  BoxFit? fit,
  Decoration? decoration,
  Color? color,
  Color? iconColor,
}) {
  // if (((isLinkedContact && friendStatus == 3/* && contact == 1*/) || isPublic) && !isBeemzOnly && !isNotSharing) {
  if ((isPublic || (isLinkedContact && friendStatus == 3)) &&
      !isBeemzOnly &&
      isNavigation &&
      !isNotSharing) {
    return Container(
      margin: margin ?? const EdgeInsetsDirectional.all(8),
      height: height ?? 30,
      width: width ?? 30,
      decoration: decoration ??
          BoxDecoration(
            color: color ?? AppColor.lightCard,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
      child: Center(
        child: AppImage.asset(
          AppImages.navigation,
          fit: fit ?? BoxFit.scaleDown,
          height: iconHeight ?? 24,
          color: iconColor ?? AppColor.textPrimaryDark,
        ),
      ),
    );
  } else {
    return const SizedBox.shrink();
  }
}

getRideButtonForList({
  required BuildContext buildContext,
  required bool isBeemzOnly,
  required bool isPublic,
  required bool isNotSharing,
  required int contact,
  required bool isLinkedContact,
  required int friendStatus,
  EdgeInsetsGeometry? margin,
  double? height,
  double? iconHeight,
  double? width,
  BoxFit? fit,
  Color? color,
  Color? bgColor,
  Decoration? decoration,
}) {
  if ((isPublic || (isLinkedContact && friendStatus == 3)) &&
      !isBeemzOnly &&
      !isNotSharing) {
    return Container(
      margin: margin ?? const EdgeInsetsDirectional.all(8),
      height: height ?? 30,
      width: width ?? 30,
      decoration: decoration ??
          BoxDecoration(
            color: bgColor ?? AppColor.lightCard,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
      child: Center(
        child: AppImage.asset(
          AppImages.bottomRide,
          fit: fit ?? BoxFit.scaleDown,
          height: iconHeight ?? 24,
          color: color ?? buildContext.colorScheme.primary,
        ),
      ),
    );
  } else {
    return const SizedBox.shrink();
  }
}

String checkMobileNumber(String mobile) {
  var number = mobile;
  if (number.startsWith("0")) {
    final RegExp regexp = RegExp(r'^0+(?=.)');
    number = number.replaceAll(regexp, '');
  }
  return number;
}

String getEmployeeStatusName(int status) {
  //Log.debug("GetStatusCode: $status");
  var statusName = "";
  if (status == 0 || status == 3) {
    statusName = "link";
  } else if (status == 1) {
    statusName = "requested";
  } else if (status == 2) {
    // statusName = "linked";
    statusName = "added";
  }
  /* else if (status == 3) {
    statusName = "rejected";
  }*/
  return statusName;
}

getVerificationStatus({required int status, String from = "gjvh"}) {
  switch (status) {
    case 0:

      ///Pending
      return "your $from status is pending";
    case 1:

      ///Pending
      return "your $from status is pending";
    case 2:

      ///Rejected
      return "your $from status is rejected";
    case 3:

      ///Verify
      return "your $from status is verified";
  }
}

getTrustVerificationColor({required int status}) {
  switch (status) {
    case 0:

      ///Pending
      return AppColor.orange;
    case 1:

      ///Pending
      return AppColor.orange;
    case 2:

      ///Rejected
      return AppColor.red;
    case 3:

      ///Verify
      return AppColor.green;
  }
}

void inviteUser(String name, {String sms = ""}) {
  print("i am in the  inviteuasserrrrrrrrrr");
  var msg = sms.isEmpty
      ? "you have been invited to connect on beɘmz with @$name, https://api.beemxyz.com"
      : sms;
  print(msg);
  Share.share(
    'connect with beɘmz',
    subject: msg,
  );
}

Future<void> sendSms(String mobile, String name, {String sms = ""}) async {
  String char = Platform.isAndroid ? '?' : '&';
  var msg = sms.isEmpty
      ? "you have been invited to connect on beɘmz with @$name, https://api.beemxyz.com"
      : sms;
  final Uri launchUri = Uri(
    scheme: 'sms',
    path: "$mobile${char}body=$msg",
  );
  await launchUrl(launchUri.toString());
}

Future<void> sendEmail(String emailId, String name) async {
  final Email email = Email(
    body:
        'you have been invited to connect on beɘmz with @$name, https://api.beemxyz.com',
    subject: 'connect with beɘmz',
    recipients: [emailId],
    isHTML: false,
  );
  await FlutterEmailSender.send(email);
}

Future<void> sendBusinessEmail(String emailId, String name) async {
  final Email email = Email(
    body: 'hello, \n I am $name',
    subject: 'business enquiry',
    recipients: [emailId],
    isHTML: false,
  );
  await FlutterEmailSender.send(email);
}

Future<void> cancelRequestEmail(
    {String id = "", bool isFromBusiness = false, String mobile = ""}) async {
  if (mobile.isNullOrEmpty) {
    final Email email = Email(
      body: isFromBusiness
          ? "I want to cancel my business account delete request for this email is $id.\n\n\n\n\n\n Do not change email"
          : 'I want to cancel my personal account delete request for this email is $id.\n\n\n\n\n\n Do not change email',
      subject: 'delete request cancel',
      recipients: ["support@beemxyz.com"],
      isHTML: false,
    );
    await FlutterEmailSender.send(email);
  } else {
    final Email email = Email(
      body: isFromBusiness
          ? "I want to cancel my business account delete request for this mobile number is $mobile.\n\n\n\n\n\n Do not change mobile number"
          : 'I want to cancel my personal account delete request for this mobile number is $mobile.\n\n\n\n\n\n Do not change mobile number',
      subject: 'delete request cancel',
      recipients: ["support@beemxyz.com"],
      isHTML: false,
    );
    await FlutterEmailSender.send(email);
  }
}

bool isValidTimeRange(String startDateTime, String endDateTime) {
  if (startDateTime.isNotEmpty && endDateTime.isNotEmpty) {
    var startOutputDate = getConvertTime(startDateTime);
    var endOutputDate = getConvertTime(endDateTime);

    // Log.debug("GetStartTime: $startOutputDate, GetEndTime: $endOutputDate,");

    TimeOfDay startTime = TimeOfDay(
        hour: int.parse(startOutputDate.split(":")[0]),
        minute: int.parse(startOutputDate.split(":")[1]));
    TimeOfDay endTime = TimeOfDay(
        hour: int.parse(endOutputDate.split(":")[0]),
        minute: int.parse(endOutputDate.split(":")[1]));

    TimeOfDay now = TimeOfDay.now();

    return ((now.hour > startTime.hour) ||
            (now.hour == startTime.hour && now.minute >= startTime.minute)) &&
        ((now.hour < endTime.hour) ||
            (now.hour == endTime.hour && now.minute <= endTime.minute));
  } else {
    return false;
  }
}

bool isTodayAvailable(List<String> workDays) {
  var today = DateTime.now();
  var dayName = DateFormat('EE').format(today);

  if (workDays.isNotEmpty) {
    if (dayName.length > 2) {
      dayName = dayName.substring(0, 2);
      //  Log.debug("GetTodayName:$dayName");
      return workDays.contains(dayName);
    } else {
      //  Log.debug("GetTodayNameElse:${DateFormat('EEE').format(today)}");
      return workDays.contains(dayName);
    }
  } else {
    return false;
  }
}

/*bool isBusinessOpen(List<String> workDays) {
  var today = DateTime.now();
  var dayName = DateFormat('EE').format(today);

  if (workDays.isNotEmpty) {
    if (dayName.length > 2) {
      dayName = dayName.substring(0, 2);
      Log.debug("GetTodayName:$dayName");
      return workDays.contains(dayName);
    } else {
      Log.debug("GetTodayNameElse:${DateFormat('EEE').format(today)}");
      return workDays.contains(dayName);
    }
  } else {
    return false;
  }
}*/

String getConvertTime(String dateTime, {String format = "HH:mm"}) {
  var outputFormat = DateFormat(format);
  DateTime startParseDate =
      DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(dateTime, true);
  var startInputDate = DateTime.parse(startParseDate.toLocal().toString());
  var startOutputDate = outputFormat.format(startInputDate);
  return startOutputDate;
}

bool isValidLocationPermission({
  required bool isPublic,
  required bool isLinkedContact,
  required int friendStatus,
  required int contact,
  required bool isWhileUsingApp,
  required bool isNotShared,
}) {
  // return (isPublic || (isLinkedContact && friendStatus == 3 && contact == 1) || isWhileUsingApp) && !isNotShared;
  return (isPublic || (isLinkedContact && friendStatus == 3)) &&
      !isWhileUsingApp &&
      !isNotShared;
}

bool isFileLarge(String path, {int maxMb = 10}) {
  try {
    int sizeInBytes = File(path).lengthSync();
    double sizeInMb = sizeInBytes / (1024 * 1024);
    //Log.debug("GetFileSizeInMB: $sizeInMb");
    return sizeInMb > maxMb;
  } catch (e) {
    // Log the error if necessary
    return false; // or handle the error as needed
  }
}

bool isFileSupported(String path) {
  return (path.split("/").last.split(".").length) > 1;
}

void showLargeFileMessage(BuildContext context, {int maxMb = 5}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("attachment size should be up to $maxMb mb")),
  );
}

void showUnsupportedFileMsg(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("attachment not supported")),
  );
}

void openFile(String localDocsPath) {
  OpenFilex.open(localDocsPath);
}

String getUserName(InboxDetails inboxDetails) {
  //Log.success("INBOXX ${inboxDetails.toJson()}");

  if (inboxDetails.type == ConvType.user.index + 1) {
    return inboxDetails.user?.name ?? "";
  } else if (inboxDetails.type == ConvType.group.index + 1) {
    return inboxDetails.groupData?.name ?? "";
  } else if (inboxDetails.type == ConvType.business.index + 1) {
    if (inboxDetails.receiverId != null) {
      return inboxDetails.receiverId == Singletons.I.pref.userData?.id
          ? "${inboxDetails.user?.name}@${inboxDetails.business?.name}"
          : "${inboxDetails.employee?.first.name}@${inboxDetails.business?.name}";
    } else {
      return (Singletons.I.pref.userData?.id == inboxDetails.user?.id
          ? "${inboxDetails.business?.name}"
          : "${inboxDetails.user?.name}@${inboxDetails.business?.name}");
    }
  }
  return "";
}

getUserImage(InboxDetails inboxDetail, {double size = 46}) {
  switch (inboxDetail.type) {
    case 1:
      return inboxDetail.user?.image?.isNullOrEmpty ?? true
          ? AppImage.circleAsset(
              AppImages.userPlaceholder,
              size: size,
              fit: BoxFit.cover,
            )
          : AppImage.circleNetwork(
              Singletons.I.environment.config.imageUrl +
                  (inboxDetail.user?.image ?? ""),
              size: size,
              fit: BoxFit.cover,
            );

    case 2:
      return inboxDetail.business?.image?.isNullOrEmpty ?? true
          ? AppImage.circleAsset(
              AppImages.userPlaceholder,
              size: size,
              fit: BoxFit.cover,
            )
          : AppImage.circleNetwork(
              Singletons.I.environment.config.imageUrl +
                  (inboxDetail.business?.image ?? ""),
              size: size,
              fit: BoxFit.cover,
            );
    case 3:
      return inboxDetail.groupData?.image?.isNullOrEmpty ?? true
          ? AppImage.circleAsset(
              AppImages.userPlaceholder,
              size: size,
              fit: BoxFit.cover,
            )
          : AppImage.circleNetwork(
              Singletons.I.environment.config.imageUrl +
                  (inboxDetail.groupData?.image ?? ""),
              size: size,
              fit: BoxFit.cover,
            );
  }
}

// Future<bool> checkFileExistsOrNot(Message message) async {
//   var filePath = "";
//   if (message.msgType == MessageType.image.index + 1) {
//     if (message.convType == ConvType.group.index + 1) {
//       GroupTextMessageData groupTextMessageData =
//           GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
//       ImageData imageData =
//           ImageData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
//       filePath = imageData.imageLocalPath;
//     } else {
//       ImageData imageData =
//           ImageData.fromJson(jsonDecode(message.message ?? ""));
//       filePath = imageData.imageLocalPath;
//     }
//     /*ImageData imageData = ImageData.fromJson(jsonDecode(message.message ?? ""));
//     filePath = imageData.imageLocalPath;*/
//   } else if (message.msgType == MessageType.audio.index + 1) {
//     if (message.convType == ConvType.group.index + 1) {
//       GroupTextMessageData groupTextMessageData =
//           GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
//       AudioData audioData =
//           AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
//       filePath = audioData.audioLocalPath;
//     } else {
//       AudioData audioData =
//           AudioData.fromJson(jsonDecode(message.message ?? ""));
//       filePath = audioData.audioLocalPath;
//     }
//     /*AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
//     filePath = audioData.audioLocalPath;*/
//   } else if (message.msgType == MessageType.voice.index + 1) {
//     if (message.convType == ConvType.group.index + 1) {
//       GroupTextMessageData groupTextMessageData =
//           GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
//       AudioData audioData =
//           AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
//       filePath = audioData.audioLocalPath;
//     } else {
//       AudioData audioData =
//           AudioData.fromJson(jsonDecode(message.message ?? ""));
//       filePath = audioData.audioLocalPath;
//     }
//     /*AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
//     filePath = audioData.audioLocalPath;*/
//   } else if (message.msgType == MessageType.video.index + 1) {
//     if (message.convType == ConvType.group.index + 1) {
//       GroupTextMessageData groupTextMessageData =
//           GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
//       VideoData videoData =
//           VideoData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
//       filePath = videoData.videoLocalPath;
//     } else {
//       VideoData videoData =
//           VideoData.fromJson(jsonDecode(message.message ?? ""));
//       filePath = videoData.videoLocalPath;
//     }
//     /*VideoData videoData = VideoData.fromJson(jsonDecode(message.message ?? ""));
//     filePath = videoData.videoLocalPath;*/
//   } else if (message.msgType == MessageType.document.index + 1) {
//     if (message.convType == ConvType.group.index + 1) {
//       GroupTextMessageData groupTextMessageData =
//           GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
//       DocumentData documentData =
//           DocumentData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
//       filePath = documentData.docsLocalPath;
//     } else {
//       DocumentData documentData =
//           DocumentData.fromJson(jsonDecode(message.message ?? ""));
//       filePath = documentData.docsLocalPath;
//     }
//     /*DocumentData documentData = DocumentData.fromJson(jsonDecode(message.message ?? ""));
//     filePath = documentData.docsLocalPath;*/
//   }
//   return await File(filePath).exists();
// }

Future<bool> checkFileExistsOrNot(Message message) async {
  List<String> filePaths = [];
  if (message.msgType == MessageType.image.index + 1) {
    List<ImageData> imageList = [];
    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      imageList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
          .map((data) => ImageData.fromJson(data))
          .toList();
    } else {
      imageList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => ImageData.fromJson(data))
          .toList();
    }
    if (imageList.isNotEmpty) {
      for (var image in imageList) {
        print('=====>>>${image.imageLocalPath} ::${image.imageServerPath}');
        filePaths.add(image.imageLocalPath);
      }
    }
    /*ImageData imageData = ImageData.fromJson(jsonDecode(message.message ?? ""));
    filePath = imageData.imageLocalPath;*/
  } else if (message.msgType == MessageType.audio.index + 1) {
    List<AudioData> audioList = [];
    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      audioList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
          .map((data) => AudioData.fromJson(data))
          .toList();
    } else {
      audioList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => AudioData.fromJson(data))
          .toList();
    }
    if (audioList.isNotEmpty) {
      for (var audio in audioList) {
        filePaths.add(audio.audioLocalPath);
      }
    }
    /*AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
    filePath = audioData.audioLocalPath;*/
  } else if (message.msgType == MessageType.voice.index + 1) {
    // if (message.convType == ConvType.group.index + 1) {
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
    //   AudioData audioData =
    //       AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    //   filePaths.add(audioData.audioLocalPath);
    // } else {
    //   AudioData audioData =
    //       AudioData.fromJson(jsonDecode(message.message ?? ""));
    //   filePaths.add(audioData.audioLocalPath);
    // }
    List<AudioData> audioList = [];
    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      audioList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
          .map((data) => AudioData.fromJson(data))
          .toList();
    } else {
      audioList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => AudioData.fromJson(data))
          .toList();
    }
    if (audioList.isNotEmpty) {
      for (var audio in audioList) {
        filePaths.add(audio.audioLocalPath);
      }
    }
    /*AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
    filePath = audioData.audioLocalPath;*/
  } else if (message.msgType == MessageType.video.index + 1) {
    List<VideoData> videoList;
    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      videoList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
          .map((data) => VideoData.fromJson(data))
          .toList();
    } else {
      videoList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => VideoData.fromJson(data))
          .toList();
    }
    if (videoList.isNotEmpty) {
      for (var video in videoList) {
        filePaths.add(video.videoLocalPath);
      }
    }
    /*VideoData videoData = VideoData.fromJson(jsonDecode(message.message ?? ""));
    filePath = videoData.videoLocalPath;*/
  } else if (message.msgType == MessageType.document.index + 1) {
    List<DocumentData> documentList;

    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      documentList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
          .map((data) => DocumentData.fromJson(data))
          .toList();
    } else {
      documentList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => DocumentData.fromJson(data))
          .toList();
    }
    if (documentList.isNotEmpty) {
      for (var doc in documentList) {
        filePaths.add(doc.docsLocalPath);
      }
    }
    /*DocumentData documentData = DocumentData.fromJson(jsonDecode(message.message ?? ""));
    filePath = documentData.docsLocalPath;*/
  }
  return await checkIfAllFilesExist(filePaths);
}

Future<bool> checkIfAllFilesExist(List<String> filePaths) async {
  for (String path in filePaths) {
    final file = File(path);
    if (!await file.exists()) {
      return false; // Return false if any file does not exist
    }
  }
  return true; // Return true if all files exist
}

Future<void> callOnNumber(String mobile) async {
  if (!mobile.toString().isNullOrEmpty) {
    //  Log.debug("CallOnNumber");
    await launchUrl("tel://${mobile.replaceAll(" ", "")}");
  }
}

Future<bool> isNumberExist(
    {required BuildContext context, required String mobile}) async {
  var index = Singletons.I.pref.phoneContactData?.phoneContactList
      .indexWhere((element) => element.mobile == mobile);
  // Log.debug("CheckNumberExistOrNot: $index");
  return index == -1;
}

Future<void> launchUrlBrowser(String url) async {
  if (!url.toString().isNullOrEmpty) {
    await launchUrl(url);
  }
}

Future<bool> checkOnlyEmoji(String message) async {
  // return true;
  // return EmojiUtil.hasOnlyEmojis(message);
  //Log.debug("CheckIsEmoji: $message, ${EmojiParser().hasEmoji(message)}");
  return EmojiParser().hasEmoji(message);
}

List<TextSpan> getTextWithEmoji(String s, BuildContext context, bool isReceived,
    {bool isReply = false}) {
  List<TextSpan> textSpan = [];
  for (final char in Characters(s)) {
    textSpan.add(
      TextSpan(
        text: char,
        style: isReceived
            ? Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: isReply ? AppColor.black : context.colorScheme.onPrimary,
                // fontSize: EmojiUtil.hasOnlyEmojis(char) ? 18 : 12)
                fontSize: EmojiParser().hasEmoji(char) ? 18 : 12)
            : Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: isReply ? AppColor.black : AppColor.primary,
                fontSize: EmojiParser().hasEmoji(char) ? 18 : 12),
      ),
    );
  }
  return textSpan;
}

bool isContainsEmoji(String s, {bool isReply = false}) {
  var index = -1;
  for (final char in Characters(s)) {
    if (index == -1) {
      if (EmojiParser().hasEmoji(char)) {
        index = 0;
      }
    }
  }
  return index != -1;
}

double getEmojiSize(String message) {
  if (message.length == 2) {
    return 32;
  } else if (message.length == 4) {
    return 28;
  } else if (message.length == 6) {
    return 24;
  } else {
    return 22;
  }
}

String getAddRemoveUserName(AddRemoveMemberData addRemoveMemberData) {
  if (addRemoveMemberData.type == GroupAction.someOneRemoveMe.value) {
    if (addRemoveMemberData.affectedUserId == Singletons.I.pref.userData?.id) {
      return "${addRemoveMemberData.actionUserDetail} removed you";
    } else if (addRemoveMemberData.affectedUserId !=
        Singletons.I.pref.userData?.id) {
      if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
        return "you removed ${addRemoveMemberData.affectedUserDetail}";
      } else {
        return "${addRemoveMemberData.actionUserDetail} removed ${addRemoveMemberData.affectedUserDetail}";
      }
    }
  } else if (addRemoveMemberData.type == GroupAction.someOneAddMe.value) {
    /*if (addRemoveMemberData.affectedUserId == addRemoveMemberData.actionUserId) {
      if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
        return "you joined this group";
      } else {
        return "${addRemoveMemberData.actionUserDetail} joined this group";
      }
    }
    else*/
    if (addRemoveMemberData.affectedUserId == Singletons.I.pref.userData?.id) {
      return "${addRemoveMemberData.actionUserDetail} added you";
    } else if (addRemoveMemberData.affectedUserId !=
        Singletons.I.pref.userData?.id) {
      if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
        return "you added ${addRemoveMemberData.affectedUserDetail}";
      } else {
        return "${addRemoveMemberData.actionUserDetail} added ${addRemoveMemberData.affectedUserDetail}";
      }
    }
  } else if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you left";
    } else {
      return "${addRemoveMemberData.actionUserDetail} left";
    }
  } else if (addRemoveMemberData.type == GroupAction.updateGroupInfo.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you changed group info";
    } else {
      return "${addRemoveMemberData.actionUserDetail} changed group info";
    }
  } else if (addRemoveMemberData.type == GroupAction.addAdmin.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you added ${addRemoveMemberData.affectedUserDetail} as admin ";
    } else {
      if (addRemoveMemberData.affectedUserId ==
          Singletons.I.pref.userData?.id) {
        return "${addRemoveMemberData.actionUserDetail} added you as admin ";
      } else {
        return "${addRemoveMemberData.actionUserDetail} added ${addRemoveMemberData.affectedUserDetail} as admin ";
      }
    }
  } else if (addRemoveMemberData.type == GroupAction.removeAdmin.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you removed ${addRemoveMemberData.affectedUserDetail} as admin ";
    } else {
      if (addRemoveMemberData.affectedUserId ==
          Singletons.I.pref.userData?.id) {
        return "${addRemoveMemberData.actionUserDetail} removed you as admin ";
      } else {
        return "${addRemoveMemberData.actionUserDetail} removed ${addRemoveMemberData.affectedUserDetail} as admin ";
      }
    }
  } else if (addRemoveMemberData.type == GroupAction.deleteGroup.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "group has been deleted by you";
    } else {
      return "group has been deleted by ${addRemoveMemberData.actionUserDetail}";
    }
  } else if (addRemoveMemberData.type == GroupAction.createOrAdd.value) {
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you created group ${"${addRemoveMemberData.message}"}";
    } else {
      return "${addRemoveMemberData.actionUserDetail} created group ${addRemoveMemberData.message} \n\n ${addRemoveMemberData.actionUserDetail} added you";
    }
  } else if (addRemoveMemberData.type == GroupAction.normalMessage.value) {
    return "${addRemoveMemberData.message}";
  } else if (addRemoveMemberData.type == GroupAction.joinMember.value) {
    print('=========><><><>>.. Join member');
    if (addRemoveMemberData.actionUserId == Singletons.I.pref.userData?.id) {
      return "you joined this group";
    } else {
      return "${addRemoveMemberData.actionUserDetail} joined this group";
    }
  } else if (addRemoveMemberData.type ==
      GroupAction.inActiveGroupBySystemAdmin.value) {
    return "group has been inactive by ${addRemoveMemberData.actionUserDetail}";
  } else if (addRemoveMemberData.type ==
      GroupAction.activeGroupBySystemAdmin.value) {
    return "group has been active by ${addRemoveMemberData.actionUserDetail}";
  }
  return "";
}

double calculateDistance(lat1, lon1, lat2, lon2, [String name = ""]) {
  var p = 0.017453292519943295;
  var c = cos;
  var a = 0.5 -
      c((lat2 - lat1) * p) / 2 +
      c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
  return 12742 * asin(sqrt(a));
}

Future<void> getAndSaveGeoTag({
  required double latitude,
  required double longitude,
}) async {
  List<Placemark> placemarks =
      await placemarkFromCoordinates(latitude, longitude);
  if (placemarks.isNotEmpty) {
    if (!(Singletons.I.pref.userData?.permissions?.location.notShared ??
        false)) {
      Singletons.I.pref.geoTag = GeoTag(
        location: LocationData(
          type: "Point",
          coordinates: [longitude, latitude],
        ),
        name:
            "${placemarks.first.locality}, ${placemarks.first.administrativeArea}, ${placemarks.first.isoCountryCode}",
      );
    } else {
      Singletons.I.pref.removeGeoTag = true;
    }
  }
}

void showVideoSelection(
  BuildContext context, {
  required void Function(bool isGallery) onGallery,
  required void Function(bool isCamera) onCamera,
}) {
  showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.hardEdge,
          backgroundColor: AppColor.white,
          elevation: 8,
          insetPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 8),
            constraints:
                const BoxConstraints(maxHeight: AdaptiveBreakpoints.small),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(S.of(context).titleSelectVideoSource,
                    style: context.textTheme.labelLarge,
                    textAlign: TextAlign.center),
                const Gap(16),
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    onGallery(true);
                  },
                  title: Text(S.current.sourceGallery),
                  leading: Icon(Icons.photo,
                      color: context.colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    onCamera(true);
                  },
                  title: Text(S.of(context).sourceCamera),
                  leading: Icon(Icons.camera,
                      color: context.colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                InkWell(
                  onTap: Navigator.of(context).pop,
                  splashColor: context.colorScheme.error.withOpacity(0.1),
                  highlightColor: context.colorScheme.error.withOpacity(0.05),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      S.of(context).btnCancel,
                      style: context.textTheme.labelLarge
                          ?.copyWith(color: context.colorScheme.error),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
}

int getUnReadNotificationCount({required Notifications notificationList}) {
  var unReadCount = notificationList.notificationData
      ?.where((element) =>
          element.chatData?.type != NotificationType.PERSONAL_MESSAGE.value &&
          element.chatData?.type != NotificationType.GROUP_MESSAGE.value &&
          element.chatData?.type != NotificationType.BUSINESS_MESSAGE.value &&
          element.chatData?.type !=
              NotificationType.TRACE_USER_LIVE_LOCATION.value &&
          element.chatData?.type !=
              NotificationType.TRACE_USER_WANT_LIVE_LOCATION.value)
      .length;
  return notificationList.count ?? 0;
}

Duration parseDuration(String s) {
  int hours = 0;
  int minutes = 0;
  int micros;
  List<String> parts = s.split(':');
  if (parts.length > 2) {
    hours = int.parse(parts[parts.length - 3]);
  }
  if (parts.length > 1) {
    minutes = int.parse(parts[parts.length - 2]);
  }
  micros = (double.parse(parts[parts.length - 1]) * 1000000).round();
  return Duration(hours: hours, minutes: minutes, microseconds: micros);
}

String getRemainDays(Duration difference) {
  var daysCount = 30 - difference.inDays;
  if (daysCount > 1) {
    return "$daysCount days";
  } else {
    return "1 day";
  }
}

String getRemainHours(Duration difference) {
  var hoursCount = 24 - difference.inHours;
  if (hoursCount > 1) {
    return "$hoursCount hours";
  } else {
    return "1 hour";
  }
}

String getStatusForName(int status) {
  print(
      "${status}sttttttttttttttttttttttttgetStatusForNamegetStatusForNamegetStatusForNamegetStatusForNamettttttttttttttttttttttttttttttttttttttttttttttttttt");
  //Log.debug("GetStatusCode: $status");
  var statusName = "";
  if (status == 0) {
    statusName = "follow";
  } else {
    statusName = "following";
  }
  return statusName;
}

String getStatusForInvite(int status) {
  switch (status) {
    case -1:
      return S.current.textInvite;
    case 0:
      return S.current.invited;
    case 1:
      return S.current.txtAccepted;
    case 2:
      return S.current.txtRejected;
    case 3:
      return S.current.textRsvp;
    case 4:
      return S.current.textInterested;
    case 5:
      return S.current.textNotinterested;
    default:
      return S.current.textInvite;
  }
}

Color getTextColorForInvite(int status) {
  switch (status) {
    case -1:
      return const Color(0xFFFFFFFF);
    case 0:
      return const Color(0xFF6200EE).withOpacity(0.8);
    case 1:
      return AppColor.colorGreen;
    case 2:
      return AppColor.error;
    case 3:
      return const Color(0xFF6200EE).withOpacity(0.8);
    case 4:
      return AppColor.colorGreen;
    case 5:
      return AppColor.error;
    default:
      return const Color(0xFFFFFFFF);
  }
}

Color getBackgroundColorForInvite(int status) {
  switch (status) {
    case -1:
      return const Color(0xFF6200EE);
    case 0:
      return const Color(0xFF6200EE).withOpacity(0.1);
    case 1:
      return AppColor.colorGreen.withOpacity(0.2);
    case 2:
      return AppColor.error.withOpacity(0.1);
    case 3:
      return const Color(0xFF6200EE).withOpacity(0.1);
    case 4:
      return AppColor.colorGreen.withOpacity(0.2);
    default:
      return const Color(0xFFFFFFFF);
  }
}

getLeaveStatusColor(int requestStatus) {
  switch (requestStatus) {
    case 0:
      return AppColor.lightYellow;
    case 1:
      return AppColor.colorGreen;
    case 2:
      return AppColor.error;
    case 3:
      return AppColor.textPrimaryLight;
  }
}

getLeaveStatusTitle(int requestStatus) {
  switch (requestStatus) {
    case 0:
      return EmployeeUnavailability.pending.name;
    case 1:
      // return EmployeeUnavailability.accept.name;
      return "accepted";
    case 2:
      // return EmployeeUnavailability.reject.name;
      return "rejected";
    case 3:
      // return EmployeeUnavailability.cancel.name;
      return "cancelled";
  }
}

String getLeaveDate(String date) {
  return DateFormat('dd-MM-yyyy').format(DateTime.parse(date));
}

bool isSameLeaveDate(String startDate, String endDate) {
  return DateFormat('dd-MM-yyyy').format(DateTime.parse(startDate)) ==
      DateFormat('dd-MM-yyyy').format(DateTime.parse(endDate));
}

Color fromHex(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

String setNotificationCount(int count) {
  // Log.debug("GetUnreadCountFromCommon: $count");
  if (count > 99) {
    return "99+";
  } else {
    return count.toString().padLeft(2, '0');
  }
}

commonEventButton(
  BuildContext context, {
  required String colorCode,
  required String icon,
  double? height,
  double? iconHeight,
  double? rightMargin,
  double? width,
  bool isFromMap = false,
}) {
  return Container(
    margin: EdgeInsets.only(top: 4, right: rightMargin ?? 8),
    height: height ?? 26,
    width: width ?? 26,
    decoration: BoxDecoration(
      color: isFromMap
          ? AppColor.lightCard
          : (colorCode).isNotEmpty
              ? fromHex(colorCode)
              : context.colorScheme.primary,
      borderRadius: const BorderRadius.all(Radius.circular(8)),
    ),
    child: Center(
      child: AppImage.asset(
        icon,
        fit: BoxFit.cover,
        height: iconHeight ?? 16,
        color: isFromMap ? context.colorScheme.primary : AppColor.lightCard,
      ),
    ),
  );
}

getFormattedDate(String time, {isFromUtc = false}) {
  if (isFromUtc) {
    DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse((time), true);
    var localTime = DateFormat('h:mm a').format(
        DateFormat("yyyy-MM-dd HH:mm:ss")
            .parse(dateTime.toLocal().toString(), true));
    return localTime;
  } else {
    return DateFormat("h:mm a").format(DateFormat("HH:mm:ss").parse(time));
  }
}

String getKmAwayOnMap(BuildContext context,
    {required double latitude, required double longitude}) {
  if ((Singletons.I.pref.userData?.permissions?.location.notShared ?? false)) {
    return S.of(context).noLocationAvailable;
  } else {
    if (latitude != 0 && longitude != 0) {
      double distance = calculateDistance(
        Singletons.I.pref.currentLocation?.latitude ?? 0,
        Singletons.I.pref.currentLocation?.longitude ?? 0,
        latitude,
        longitude,
      );

      return S.of(context).textKmAway((distance).round());
    } else {
      return S.of(context).noLocationAvailable;
    }
    // return S.of(context).textKmAway((peopleData.distance / (peopleData.isGoogle ? 1000 : 1)).round());
  }
}

Widget commonPhotosVideoView({
  required BuildContext context,
  List<PhotosVideoData> photosVideosList = const [],
  /*required VoidCallback onImageTap,
  required VoidCallback onVideoTap,*/
}) {
  return GridView(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1,
    ),
    padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
    children: [
      ...photosVideosList.mapIndexed<Widget>(
        (element, index) => Stack(
          fit: StackFit.expand,
          children: [
            Stack(alignment: Alignment.center, children: [
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 100,
                  width: 100,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: context.colorScheme.surfaceVariant),
                  ),
                  child: (photosVideosList[index].image ?? "").isNotEmpty
                      ? InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OpenImage(
                                    userImage:
                                        photosVideosList[index].image ?? ""),
                              ),
                            );
                          },
                          child: AppImage.network(
                            Singletons.I.environment.config.imageUrl +
                                (photosVideosList[index].image ?? ""),
                            fit: BoxFit.cover,
                            radius: 8,
                          ),
                        )
                      : AppImage.network(
                          Singletons.I.environment.config.imageUrl +
                              (photosVideosList[index].thumb ?? ""),
                          fit: BoxFit.cover,
                          radius: 8,
                        ),
                ),
              ),

              ///Video play icon
              if ((photosVideosList[index].image ?? "").isEmpty &&
                  (photosVideosList[index].video ?? "").isNotEmpty) ...[
                InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OpenVideoView(
                            userVideo: VideoResponse(
                              thumbnail: photosVideosList[index].thumb ?? "",
                              video: photosVideosList[index].video ?? "",
                            ),
                            baseUrlPath:
                                Singletons.I.environment.config.imageUrl,
                          ),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      maxRadius: 12,
                      child: AppImage.asset(
                        AppImages.playIcon,
                        height: 8,
                      ),
                    ))
                /*Positioned(
                  top: 35,
                  right: 35,
                  bottom: 35,
                  left: 35,
                  child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OpenVideoView(
                              userVideo: VideoResponse(
                                thumbnail: photosVideosList[index].thumb ?? "",
                                video: photosVideosList[index].video ?? "",
                              ),
                              baseUrlPath: Singletons.I.environment.config.imageUrl,
                            ),
                          ),
                        );
                      },
                      child: const CircleAvatar(
                        child: AppImage.asset(
                          AppImages.playIcon,
                          height: 12,
                        ),
                      )),
                ),*/
              ],
            ]),
          ],
        ),
      ),
    ],
  );
}

openLink(LinkableElement link) async {
  if (await url_launch.canLaunchUrl(Uri.parse(link.url))) {
    url_launch.launchUrl(Uri.parse(link.url),
        mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch $link';
  }
}

bool isBannerImageShow(
    int bannerImgPermission, int friendStatus, int followStatus) {
  return (bannerImgPermission == PhotoVideoPermission.public.value ||
      (bannerImgPermission == PhotoVideoPermission.linkAndFollowList.value &&
          (friendStatus == 3 && followStatus == 1)) ||
      (bannerImgPermission == PhotoVideoPermission.linkList.value &&
          friendStatus == 3) ||
      (bannerImgPermission == PhotoVideoPermission.followList.value &&
          followStatus == 1));
}

bool isProfileImageShow(
    {required int profileImgPermission,
    required int friendStatus,
    required int followStatus}) {
  return (profileImgPermission == PhotoVideoPermission.public.value ||
      (profileImgPermission == PhotoVideoPermission.linkAndFollowList.value &&
          (friendStatus == 3 && followStatus == 1)) ||
      (profileImgPermission == PhotoVideoPermission.linkList.value &&
          friendStatus == 3) ||
      (profileImgPermission == PhotoVideoPermission.followList.value &&
          followStatus == 1));
}

bool isRsvpDateCheck({required String rsvpDate}) {
  if (rsvpDate.isNotEmpty) {
    // Log.debug("CheckRSVPDate: $rsvpDate");
    if ((DateTime.now().day <= DateTime.parse(rsvpDate).day) &&
        (DateTime.now().month <= DateTime.parse(rsvpDate).month)) {
      return false;
    }
  }
  return true;
}

/*bool isRsvpDateCheck({required String rsvpDate}) {
  Duration? diff;
  if (rsvpDate.isNotEmpty) diff = DateTime.parse(rsvpDate).toLocal().difference(DateTime.now());

  return diff != null && diff.isNegative;
}*/

String getDayNameFromId(BusinessWorkingHours hoursData) {
  switch (hoursData.id) {
    case 1:
      return "sunday";
    case 2:
      return "monday";
    case 3:
      return "tuesday";
    case 4:
      return "wednesday";
    case 5:
      return "thursday";
    case 6:
      return "friday";
    case 7:
      return "saturday";
    default:
      return "";
  }
}

BusinessWorkingHours? getBusinessWorkingStatus(
    List<BusinessWorkingHours> workingBusinessDays) {
  var today = DateTime.now();
  var dayName = DateFormat('EEE').format(today).toLowerCase();
  //Log.debug("GetTodayName: $dayName");

  workingBusinessDays.forEach((element) {
    // Log.debug("GetBusinessHoursData: ${getDayNameFromId(element)}, ${getDayNameFromId(element).contains(dayName)}");
  });

  var index = workingBusinessDays
      .indexWhere((element) => getDayNameFromId(element).contains(dayName));
  if (index != -1) {
    return workingBusinessDays[index];
  } else {
    return null;
  }
}

bool isEventExpire(String endDateTime, {String endUtcDateTime = ""}) {
  DateTime endDate = DateFormat("yyyy-MM-dd HH:mm:ss").parse(
      endUtcDateTime.isNotEmpty ? endUtcDateTime : endDateTime,
      endUtcDateTime.isNotEmpty);
  var endInputDate = DateTime.parse(endDate.toString());
  var eventDuration = endInputDate.difference(DateTime.now());
  /*DateTime eventDate = DateTime.parse(endDateTime);
  Duration eventDuration = eventDate.difference(DateTime.now().toUtc());*/
  // Log.debug("endDateTime eventDuration:$endDateTime :${eventDuration.isNegative} : ${eventDuration.inHours} : ${eventDuration.inMinutes}");
  return eventDuration.isNegative;
}

bool checkIsEmployeeOrNot(
    {required LocationsEmployees? employeeData,
    required bool isDesignationShow,
    required int designationShowType,
    required LatLng employeeLocation}) {
  // Log.debug("GetEmployeeData: ${employeeData?.toJson()}");
  if (!isDesignationShow) {
    return false;
  } else if (employeeData == null) {
    return false;
  } else {
    if (designationShowType == EmployeeDesignation.always.value) {
      return ((employeeData.businessLocationName ?? "").isNotEmpty ||
          (employeeData.designation ?? "").isNotEmpty);
    } else if (designationShowType == EmployeeDesignation.workingHours.value) {
      if (employeeData.workDays.isNotEmpty) {
        return isValidTimeRange(employeeData.workHour?.startTime ?? "",
                employeeData.workHour?.endTime ?? "") &&
            isTodayAvailable(employeeData.workDays ?? []);
      } else {
        return isValidTimeRange(employeeData.workHour?.startTime ?? "",
            employeeData.workHour?.endTime ?? "");
      }
    } else if (designationShowType == EmployeeDesignation.distance.value) {
      var isValidDistance = false;
      if (employeeData.businessLocation != null) {
        isValidDistance = calculateDistance(
              employeeData.businessLocation?.coordinates.last,
              employeeData.businessLocation?.coordinates.first,
              employeeLocation.latitude,
              employeeLocation.longitude,
            ) <=
            1;
      }
      return isValidDistance;
    } else if (designationShowType ==
        EmployeeDesignation.hoursAndDistance.value) {
      var isValidDistance = false;
      if (employeeData.businessLocation != null) {
        isValidDistance = calculateDistance(
              employeeData.businessLocation?.coordinates.last,
              employeeData.businessLocation?.coordinates.first,
              employeeLocation.latitude,
              employeeLocation.longitude,
            ) <=
            1;
      }
      if (employeeData.workDays.isNotEmpty) {
        return isValidTimeRange(employeeData.workHour?.startTime ?? "",
                employeeData.workHour?.endTime ?? "") &&
            isTodayAvailable(employeeData.workDays ?? []) &&
            isValidDistance;
      } else {
        return isValidTimeRange(employeeData.workHour?.startTime ?? "",
                employeeData.workHour?.endTime ?? "") &&
            isValidDistance;
      }
    } else {
      return false;
    }
  }
}

String getEventLocalTime({required String eventUtcTime}) {
  DateTime dateTime =
      DateFormat("yyyy-MM-dd HH:mm:ss").parse((eventUtcTime), true);
  var time = DateFormat('h:mm a').format(DateFormat("yyyy-MM-dd HH:mm:ss")
      .parse(dateTime.toLocal().toString(), true));
  return time;
}

joinGroupConversation(
    {required String eventId,
    required void Function(InboxDetails? data) onSuccess}) async {
  var database = Singletons.I.database;
  var pref = Singletons.I.pref;
  var socket = Singletons.I.socket;
  var hasConversation1 =
      database.getGroupConversation(pref.userData?.id, eventId);
  //Log.debug("GetConversation: ${hasConversation1.get()}");
  var conversationData = await hasConversation1.get();
  // handleLoader(true);

  // if (hasConversation == null) {
  if (conversationData.isEmpty) {
    socket.emitWithAck("createGroupConversation", data: {
      "userId": pref.userData?.id,
      "groupId": eventId,
      "isJoin": true,
      // "chatCategory": "${event.title} enquiry",
    }, handler: (data) async {
      // Log.debug("EventDetails.createGroupConversation: $data");

      data["senderId"] = pref.userData?.id;
      data["groupData"] = Group.fromJson(data["groupData"]);
      if (data["members"] != null) {
        data["members"] =
            (data["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }
      if (data["admins"] != null) {
        data["admins"] =
            (data["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }
      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.chatId ?? ""]);

      var inbox = await database.getGroupInboxData(pref.userData!.id!, eventId);
      // Log.success("INBOX DETAILS ${inbox?.toJson()}");
      onSuccess(inbox);
      /*handleLoader(false);
      Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);*/
    });
  } else {
    var inbox = await database.getGroupInboxData(pref.userData!.id!, eventId);
    // Log.success("INBOX DETAILS ${inbox?.toJson()}");
    onSuccess(inbox);
    /*handleLoader(false);
    Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);*/
  }
}

String getBusinessUserImage(InboxDetails inboxDetail) {
  if (inboxDetail.receiverId != null) {
    return inboxDetail.receiverId == Singletons.I.pref.userData?.id
        ? Singletons.I.environment.config.imageUrl +
            (inboxDetail.user?.image ?? "")
        : Singletons.I.environment.config.imageUrl +
            (inboxDetail.business?.image ?? "");
  } else {
    return (Singletons.I.pref.userData?.id == inboxDetail.user?.id)
        ? Singletons.I.environment.config.imageUrl +
            (inboxDetail.business?.image ?? "")
        : Singletons.I.environment.config.imageUrl +
            (inboxDetail.user?.image ?? "");
  }
}
