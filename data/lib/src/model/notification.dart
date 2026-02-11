part of 'model.dart';

@JsonSerializable()
class Notifications {
  @JsonKey(name: "data")
  List<NotificationData>? notificationData;
  int? count;

  Notifications({this.notificationData, this.count});

  factory Notifications.fromJson(Map<String, dynamic> json) => _$NotificationsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsToJson(this);
}

@JsonSerializable()
class NotificationData {
  @JsonKey(name: "notificationId")
  String? notificationId;
  @JsonKey(name: "userId")
  String? userId;
  Notification? notification;
  @JsonKey(name: "isRead")
  bool isRead;
  @JsonKey(name: 'data')
  DataObject? chatData;
  @JsonKey(name: 'userInfo')
  UserInfo? userInfo;
  @JsonKey(name: 'senderInfo')
  SenderInfo? senderInfo;
  @JsonKey(name: 'businessInfo')
  BusinessInfo? businessInfo;
  @JsonKey(name: 'eventInfo')
  EventInfo? eventInfo;

  NotificationData({
    this.notificationId,
    this.userId,
    this.notification,
    this.isRead = false,
    this.chatData,
    this.userInfo,
    this.eventInfo,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) => _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}

@JsonSerializable()
class NotificationObject {
  String? notificationId;
  String? userId;
  Notification? notification;
  bool? isRead;

  NotificationObject({this.notificationId, this.userId, this.notification, this.isRead});

  factory NotificationObject.fromJson(Map<String, dynamic> json) => _$NotificationObjectFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationObjectToJson(this);
}

@JsonSerializable()
class Notification {
  String? title;
  String? body;

  Notification({this.title, this.body});

  factory Notification.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationToJson(this);
}

@JsonSerializable()
class DataObject {
  String? employeeId;
  String? businessId;
  @JsonKey(name: 'senderId')
  String? senderId;
  String? type;
  String? stringify;
  @JsonKey(name: 'postId')
  String? postId;
  @JsonKey(name: 'eventId')
  String? eventId;

  DataObject({
    this.employeeId,
    this.businessId,
    this.senderId,
    this.type,
    this.stringify,
    this.postId,
  });

  factory DataObject.fromJson(Map<String, dynamic> json) => _$DataObjectFromJson(json);

  Map<String, dynamic> toJson() => _$DataObjectToJson(this);
}

@JsonSerializable()
class UserInfo {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "userId")
  String? userId;
  String? name;
  String? image;
  @JsonKey(name: "createdAt")
  String? createdAt;

  UserInfo({
    this.id,
    this.userId,
    this.name,
    this.image,
    this.createdAt,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => _$UserInfoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoToJson(this);
}

@JsonSerializable()
class SenderInfo {
  @JsonKey(name: "userId")
  String? userId;
  String? name;
  String? image;

  SenderInfo({
    this.userId,
    this.name,
    this.image,
  });

  factory SenderInfo.fromJson(Map<String, dynamic> json) => _$SenderInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SenderInfoToJson(this);
}


@JsonSerializable()
class BusinessInfo {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "userId")
  String? userId;
  String? name;
  String? image;

  BusinessInfo({
    this.id,
    this.userId,
    this.name,
    this.image,
  });

  factory BusinessInfo.fromJson(Map<String, dynamic> json) => _$BusinessInfoFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessInfoToJson(this);
}

@JsonSerializable()
class EventInfo {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "title")
  String? title;
  String? video;
  String? image;

  EventInfo({
    this.id,
    this.title,
    this.video,
    this.image,
  });

  factory EventInfo.fromJson(Map<String, dynamic> json) => _$EventInfoFromJson(json);

  Map<String, dynamic> toJson() => _$EventInfoToJson(this);
}

@JsonSerializable()
class NotificationCountData {
  @JsonKey(name: "_id")
  String? id;
  int? count;

  NotificationCountData({
    this.id,
    this.count,
  });

  factory NotificationCountData.fromJson(Map<String, dynamic> json) => _$NotificationCountDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationCountDataToJson(this);
}


@JsonSerializable()
class CountObject{
  String type;
  int count;

  CountObject({
    required this.type,
    required this.count,
  });

  factory CountObject.fromJson(Map<String, dynamic> json) => _$CountObjectFromJson(json);

  Map<String, dynamic> toJson() => _$CountObjectToJson(this);
}

