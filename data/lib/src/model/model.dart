import 'package:data/data.dart';
import 'package:data/data.dart';
import 'package:helpers/helpers.dart';
import 'package:json_annotation/json_annotation.dart';

part 'add_more_data.dart';
part 'chat_user.dart';
part 'event_model.dart';
part 'global_user_model.dart';
part 'group_members.dart';
part 'map_route.dart';
part 'model.g.dart';
part 'my_activity.dart';
part 'near_by_search.dart';
part 'post_contact.dart';
part 'search_user.dart';
part 'trace.dart';
part 'user.dart';
part 'socials.dart';
part 'notification.dart';
part 'report_an_issue.dart';

enum UserType { business, user }

enum UserNameType { blank, username, email, mobile, googleId, faceBookId, appleId }

// typedef JsonMap = Map<String, dynamic>;

double _parseDoubleFromString(value) {
  return value.toString().toDouble();
}

int _parseIntFromString(value) {
  return value.toString().toInt();
}

DateTime _parseUtcDateTimeToLocal(String value) {
  return value.parseUtcDateTime().toLocal();
}

String valueToString(value) => value.toString();
