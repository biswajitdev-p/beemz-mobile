part of 'model.dart';

@JsonSerializable(fieldRename: FieldRename.none)
class Event {
  @JsonKey(name: '_id')
  String? sId;
  String? userId;
  String? userName;
  String? userImage;
  int? averageTrust;
  String? address;
  Location? location;
  List<String> image;
  String? name;
  String? description;
  List<String>? inviteId;
  String? startDate;
  String? startTime;

  // String? endDate;
  // String? endTime;
  int? duration;
  int? visibility;
  double rating;
  int? isBlockEvent;
  int? status;
  String? cancelledReason;
  String? createdAt;

  Event(
      {this.sId,
      this.userId,
      this.address,
      this.location,
      this.image = const [],
      this.userName,
      this.name,
      this.description,
      this.inviteId,
      this.startDate,
      this.startTime,
      //this.endDate,
      //this.endTime,
      this.rating = 0.0,
      this.duration,
      this.visibility,
      this.isBlockEvent,
      this.status,
      this.cancelledReason,
      this.createdAt});

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventInvitationData {
  @JsonKey(name: '_id')
  String? invitationId;
  String? userId;
  String? eventId;
  String? invitedUserId;
  String? inviteUserName;

  EventInvitationData({
    this.invitationId,
    this.userId,
    this.eventId,
    this.invitedUserId,
    this.inviteUserName,
  });

  factory EventInvitationData.fromJson(Map<String, dynamic> json) => _$EventInvitationDataFromJson(json);

  Map<String, dynamic> toJson() => _$EventInvitationDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventModel {
  @JsonKey(name: '_id')
  String? eId;
  String? userId;
  String? userName;
  String? businessId;
  String? businessName;
  Permissions? permission;
  @JsonKey(name: 'trust')
  int? averageTrust;
  String? userImage;
  String? businessImage;
  List<String>? inviteId;
  String? title;
  String? description;
  List<String>? image;
  final List<VideoResponse>? video;
  final List<EventAddress> addresses;
  String? colorCode;
  String? eventDate;
  String? time;
  int? noOfGuest;
  @JsonKey(name: 'isGuestShow')
  int isGuestShow;
  final String eventUtcTime;
  final String startDateTime;
  final String endDateTime;
  final List<EventDateTimeData> eventDates;
  int? duration;
  int visibility;
  @JsonKey(name: 'rvspUserCount')
  int rsvpUserCount;
  @JsonKey(name: 'interstedUserCount')
  int interestedUserCount;
  @JsonKey(name: 'curratDate')
  String currentServerDate;
  @JsonKey(name: 'eventInvitations')
  List<EventInvitationData> eventInvitations;
  String invitedUserId;
  int invitedStatus;
  int isCancle;
  String? cancelledReason;
  int isDelete;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? friendStatus;
  @JsonKey(name: '__v')
  int? iV;
  final bool privateSwitch;
  final bool linkListCheckBox;
  final bool followListCheckBox;
  int? isFollow;
  int? isFollowBusiness;
  bool isLoading;
  int isCheckIn;
  String? rsvpDate;
  int? businessIsApprove;

  EventModel({
    this.eId,
    this.userId,
    this.userName,
    this.permission,
    this.averageTrust,
    this.userImage,
    this.businessImage,
    this.friendStatus,
    this.businessId,
    this.businessName,
    this.inviteId,
    this.title,
    this.description,
    this.image,
    this.video,
    this.colorCode,
    this.eventDate,
    this.eventUtcTime = "",
    this.startDateTime = "",
    this.endDateTime = "",
    this.eventDates = const [],
    this.eventInvitations = const [],
    this.time,
    this.noOfGuest,
    this.isGuestShow = 1,
    this.duration,
    this.visibility = 0,
    this.rsvpUserCount = 0,
    this.interestedUserCount = 0,
    this.invitedUserId = "",
    this.currentServerDate = "",
    this.invitedStatus = 0,
    this.isCancle = 0,
    this.cancelledReason,
    this.isDelete = 0,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.addresses = const [],
    this.privateSwitch = false,
    this.linkListCheckBox = true,
    this.followListCheckBox = true,
    this.isLoading = false,
    this.isFollow,
    this.isFollowBusiness = 0,
    this.isCheckIn = 0,
    this.rsvpDate,
    this.businessIsApprove=0,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) => _$EventModelFromJson(json);

  Map<String, dynamic> toJson() => _$EventModelToJson(this);

  EventModel copyWith({
    String? eId,
    String? userId,
    String? userName,
    String? businessId,
    String? businessName,
    String? eventUtcTime,
    Permissions? permission,
    int? averageTrust,
    String? userImage,
    String? businessImage,
    List<String>? inviteId,
    String? title,
    String? description,
    List<String>? image,
    List<VideoResponse>? video,
    List<EventAddress>? addresses,
    String? colorCode,
    String? eventDate,
    String? time,
    int? noOfGuest,
    String? startDateTime,
    String? endDateTime,
    List<EventDateTimeData>? eventDates,
    List<EventInvitationData>? eventInvitations,
    int? duration,
    int? visibility,
    int? rsvpUserCount,
    int? interestedUserCount,
    String? invitedUserId,
    int? invitedStatus,
    int? isCancle,
    int? isGuestShow,
    String? cancelledReason,
    int? isDelete,
    int? status,
    String? createdAt,
    String? updatedAt,
    int? friendStatus,
    int? iV,
    bool? privateSwitch,
    bool? linkListCheckBox,
    bool? followListCheckBox,
    bool? isLoading,
    int? isFollow,
    int? isFollowBusiness,
    int? isCheckIn,
    String? rsvpDate,
    int? businessIsApprove,
  }) {
    return EventModel(
      eId: eId ?? this.eId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      businessId: businessId ?? this.businessId,
      isGuestShow: isGuestShow ?? this.isGuestShow,
      businessName: businessName ?? this.businessName,
        eventUtcTime: eventUtcTime ?? this.eventUtcTime,
      permission: permission ?? this.permission,
      averageTrust: averageTrust ?? this.averageTrust,
      userImage: userImage ?? this.userImage,
      businessImage: businessImage ?? this.businessImage,
      inviteId: inviteId ?? this.inviteId,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
      video: video ?? this.video,
      addresses: addresses ?? this.addresses,
      colorCode: colorCode ?? this.colorCode,
      eventDate: eventDate ?? this.eventDate,
      time: time ?? this.time,
      noOfGuest: noOfGuest ?? this.noOfGuest,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      eventDates: eventDates ?? this.eventDates,
      eventInvitations: eventInvitations ?? this.eventInvitations,
      duration: duration ?? this.duration,
      visibility: visibility ?? this.visibility,
      rsvpUserCount: rsvpUserCount ?? this.rsvpUserCount,
      interestedUserCount: interestedUserCount ?? this.interestedUserCount,
      invitedUserId: invitedUserId ?? this.invitedUserId,
      invitedStatus: invitedStatus ?? this.invitedStatus,
      isCancle: isCancle ?? this.isCancle,
      cancelledReason: cancelledReason ?? this.cancelledReason,
      isDelete: isDelete ?? this.isDelete,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      friendStatus: friendStatus ?? this.friendStatus,
      iV: iV ?? this.iV,
      privateSwitch: privateSwitch ?? this.privateSwitch,
      linkListCheckBox: linkListCheckBox ?? this.linkListCheckBox,
      followListCheckBox: followListCheckBox ?? this.followListCheckBox,
      isLoading: isLoading ?? this.isLoading,
      isFollow: isFollow ?? this.isFollow,
      isFollowBusiness: isFollowBusiness ?? this.isFollowBusiness,
      isCheckIn: isCheckIn ?? this.isCheckIn,
      rsvpDate: rsvpDate ?? this.rsvpDate,
        businessIsApprove:businessIsApprove??this.businessIsApprove
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventAddress {
  @JsonKey(name: '_id')
  String? id;
  String? userId;
  String? physicalAddress;
  String? eventId;
  int? distance;
  LocationData? location;
  String? createdAt;
  String? updatedAt;
  @JsonKey(name: '__v')
  int? iV;

  EventAddress({
    this.id,
    this.userId,
    this.physicalAddress,
    this.eventId,
    this.distance,
    this.location,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  factory EventAddress.fromJson(Map<String, dynamic> json) => _$EventAddressFromJson(json);

  Map<String, dynamic> toJson() => _$EventAddressToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventLinkAndFollowData {
  @JsonKey(name: "_id")
  String? id;
  String? toUser;
  String? fromUser;
  String? recipient;
  String? requester;
  String? fullName;
  String? userName;
  String? userImage;
  int? isInvitations;
  final PermissionData? permission;
  String? createdAt;

  EventLinkAndFollowData(
      {this.id,
      this.toUser,
      this.fromUser,
      this.recipient,
      this.requester,
      this.fullName,
      this.userName,
      this.userImage,
      this.isInvitations,
      this.permission,
      this.createdAt});

  factory EventLinkAndFollowData.fromJson(Map<String, dynamic> json) => _$EventLinkAndFollowDataFromJson(json);

  Map<String, dynamic> toJson() => _$EventLinkAndFollowDataToJson(this);

  EventLinkAndFollowData copyWith({
    String? id,
    String? toUser,
    String? fromUser,
    String? recipient,
    String? requester,
    String? fullName,
    String? userName,
    String? userImage,
    int? isInvitations,
    PermissionData? permission,
    String? createdAt,
  }) {
    return EventLinkAndFollowData(
      id: id ?? this.id,
      toUser: toUser ?? this.toUser,
      fromUser: fromUser ?? this.fromUser,
      recipient: recipient ?? this.recipient,
      requester: requester ?? this.requester,
      fullName: fullName ?? this.fullName,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      isInvitations: isInvitations ?? this.isInvitations,
      permission: permission ?? this.permission,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventInviteDetail {
  @JsonKey(name: "_id")
  String? id;
  String? eventId;
  int? status;
  Location? location;
  String? physicalAddress;
  String? checkInTime;
  String? rejectReason;

  EventInviteDetail(this.id, this.eventId, this.status, this.location, this.physicalAddress, this.checkInTime, this.rejectReason);

  factory EventInviteDetail.fromJson(Map<String, dynamic> json) => _$EventInviteDetailFromJson(json);

  Map<String, dynamic> toJson() => _$EventInviteDetailToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventMemberList {
  @JsonKey(name: "_id")
  String? id;
  String? invitedUserId;
  String? fullName;
  String? userName;
  String? checkInTime;
  String? image;
  int? status;
  String? rejectReason;

  EventMemberList(this.id, this.invitedUserId, this.fullName, this.userName, this.checkInTime, this.image, this.status,this.rejectReason);

  factory EventMemberList.fromJson(Map<String, dynamic> json) => _$EventMemberListFromJson(json);

  Map<String, dynamic> toJson() => _$EventMemberListToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventInvitedUser {
  @JsonKey(name: "_id")
  final String? id;
  final String? userId;
  final String? fullName;
  final String? userName;
  final String? image;
  final PermissionData? permissions;
  final String? eventTitle;
  final String? eventId;
  final int? status;
  final List<String>? eventImage;
  final List<VideoResponse>? eventVideo;

  const EventInvitedUser(
      {this.id,
      this.userId,
      this.fullName,
      this.userName,
      this.image,
      this.permissions,
      this.eventTitle,
      this.eventId,
      this.status,
      this.eventImage = const [],
      this.eventVideo = const []});

  factory EventInvitedUser.fromJson(Map<String, dynamic> json) => _$EventInvitedUserFromJson(json);

  Map<String, dynamic> toJson() => _$EventInvitedUserToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AllEventData {
  @JsonKey(name: '_id')
  String? eId;
  String? userId;
  String? invitedUserId;
  String? userName;
  String? profilePic;
  String? businessId;
  String? businessName;
  String? physicalAddress;
  LocationData? location;
  double distance;
  List<String>? inviteId;
  String? title;
  String? description;
  List<String>? image;
  final List<VideoResponse>? video;
  String? colorCode;
  String? eventDate;
  String? time;
  int duration;
  String? userImage;
  int? noOfGuest;
  int visibility;
  @JsonKey(name: 'isCancle')
  int isCancel;
  String? cancelledReason;
  int isDelete;
  int status;
  final String startDateTime;
  final String endDateTime;
  final List<EventDateTimeData> eventDates;
  String? createdAt;
  String? updatedAt;
  @JsonKey(name: '__v')
  int? iV;
  int trust;
  int invitedStatus;
  @JsonKey(name: 'interstedUserCount')
  int interestedUserCount;
  @JsonKey(name: 'rvspUserCount')
  int rsvpUserCount;
  Permissions? permission;
  dynamic followUser;
  dynamic followBusinessUser;
  dynamic linkUser;
  bool isLoading;
  bool isLast;
  String? rsvpDate;

  AllEventData(
      {this.eId,
      this.userId,
      this.invitedUserId,
      this.userName,
      this.profilePic,
      this.businessId,
      this.businessName,
      this.physicalAddress,
      this.location,
      this.distance = 0.0,
      this.inviteId,
      this.startDateTime = "",
      this.endDateTime = "",
      this.eventDates = const [],
      this.title,
      this.description,
      this.image,
      this.video,
      this.colorCode,
      this.eventDate,
      this.time,
      this.duration = 3,
      this.userImage,
      this.noOfGuest,
      required this.visibility,
      this.isCancel = 0,
      this.cancelledReason,
      required this.isDelete,
      this.status = 0,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.trust = 0,
      this.invitedStatus = -1,
      this.interestedUserCount = 0,
      this.rsvpUserCount = 0,
      this.permission,
      this.followUser,
      this.followBusinessUser,
      this.linkUser,
      this.isLoading = false,
      this.isLast = false,
      this.rsvpDate});

  factory AllEventData.fromJson(Map<String, dynamic> json) => _$AllEventDataFromJson(json);

  Map<String, dynamic> toJson() => _$AllEventDataToJson(this);

  AllEventData copyWith({
    String? eId,
    String? userId,
    String? invitedUserId,
    String? userName,
    String? profilePic,
    String? businessId,
    String? businessName,
    String? physicalAddress,
    LocationData? location,
    double? distance,
    List<String>? inviteId,
    String? title,
    String? description,
    List<String>? image,
    List<VideoResponse>? video,
    String? colorCode,
    String? eventDate,
    String? time,
    int? duration,
    String? userImage,
    int? noOfGuest,
    int? visibility,
    int? isCancel,
    String? cancelledReason,
    int? isDelete,
    int? status,
    String? startDateTime,
    String? endDateTime,
    List<EventDateTimeData>? eventDates,
    String? createdAt,
    String? updatedAt,
    int? iV,
    int? trust,
    int? invitedStatus,
    int? interestedUserCount,
    int? rsvpUserCount,
    Permissions? permission,
    dynamic? followUser,
    dynamic? followBusinessUser,
    dynamic? linkUser,
    bool? isLoading,
    bool? isLast,
    String? rsvpDate,
  }) {
    return AllEventData(
        eId: eId ?? this.eId,
        userId: userId ?? this.userId,
        invitedUserId: invitedUserId ?? this.invitedUserId,
        userName: userName ?? this.userName,
        profilePic: profilePic ?? this.profilePic,
        businessId: businessId ?? this.businessId,
        businessName: businessName ?? this.businessName,
        physicalAddress: physicalAddress ?? this.physicalAddress,
        location: location ?? this.location,
        distance: distance ?? this.distance,
        inviteId: inviteId ?? this.inviteId,
        title: title ?? this.title,
        description: description ?? this.description,
        image: image ?? this.image,
        video: video ?? this.video,
        colorCode: colorCode ?? this.colorCode,
        eventDate: eventDate ?? this.eventDate,
        time: time ?? this.time,
        duration: duration ?? this.duration,
        userImage: userImage ?? this.userImage,
        noOfGuest: noOfGuest ?? this.noOfGuest,
        visibility: visibility ?? this.visibility,
        isCancel: isCancel ?? this.isCancel,
        cancelledReason: cancelledReason ?? this.cancelledReason,
        isDelete: isDelete ?? this.isDelete,
        status: status ?? this.status,
        startDateTime: startDateTime ?? this.startDateTime,
        endDateTime: endDateTime ?? this.endDateTime,
        eventDates: eventDates ?? this.eventDates,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        iV: iV ?? this.iV,
        trust: trust ?? this.trust,
        invitedStatus: invitedStatus ?? this.invitedStatus,
        interestedUserCount: interestedUserCount ?? this.interestedUserCount,
        rsvpUserCount: rsvpUserCount ?? this.rsvpUserCount,
        permission: permission ?? this.permission,
        followUser: followUser ?? this.followUser,
        followBusinessUser: followBusinessUser ?? this.followBusinessUser,
        linkUser: linkUser ?? this.linkUser,
        isLoading: isLoading ?? this.isLoading,
        isLast: isLast ?? this.isLast,
        rsvpDate: rsvpDate ?? this.rsvpDate);
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventDateTimeData {
  String date;
  String? startUtc;
  String? start;
  String? endUtc;
  String? end;
  String? timeZone;

  EventDateTimeData({
    required this.date,
    this.startUtc = "",
    this.start = "",
    this.endUtc = "",
    this.end = "",
    this.timeZone = "",
  });

  factory EventDateTimeData.fromJson(Map<String, dynamic> json) => _$EventDateTimeDataFromJson(json);

  Map<String, dynamic> toJson() => _$EventDateTimeDataToJson(this);

  EventDateTimeData copyWith({
    String? date,
    String? startUtc,
    String? endUtc,
    String? start,
    String? end,
    String? timeZone,
  }) {
    return EventDateTimeData(
      date: date ?? this.date,
      start: start ?? this.start,
      end: end ?? this.end,
      startUtc: startUtc ?? this.startUtc,
      endUtc: endUtc ?? this.endUtc,
      timeZone: timeZone ?? this.timeZone,
    );
  }
}
