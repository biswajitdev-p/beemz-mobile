import 'package:helpers/helpers.dart';

String getLastMessageTime(DateTime messageDate) {
  DateTime currentTime = DateTime.now();
  var lastLocalTime = messageDate;
  final difference = currentTime.difference(lastLocalTime);
  if (difference.inHours < 24) {
    if (difference.inSeconds < 60) {
      return "${difference.inSeconds} seconds ago";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} minutes ago";
    } else {
      return "${difference.inHours} hours ago";
    }
  } else if (difference.inHours >= 24 && difference.inHours < 48) {
    return "yesterday";
  } else {
    return messageDate.toLocalString("dd/MM/yy");
  }
}

String getCommentTime(DateTime messageDate) {
  DateTime currentTime = DateTime.now();
  var lastLocalTime = messageDate;
  final difference = currentTime.difference(lastLocalTime);
  if (difference.inHours < 24) {
    if (difference.inSeconds < 60) {
      return "${difference.inSeconds} seconds";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} minutes";
    } else {
      return "${difference.inHours} hours";
    }
  } else if (difference.inHours >= 24 && difference.inDays < 7) {
    return "${difference.inDays} d";
  } else if (difference.inDays > 7) {
    return "${difference.inDays ~/ 7} w";
  } else if (difference.inDays > 365) {
    var month = (currentTime.year - lastLocalTime.year) * 12 +
        currentTime.month - lastLocalTime.month;
    return "$month m";
  } else {
    var year = (currentTime.year - lastLocalTime.year);
    return "$year m";
  }
}
