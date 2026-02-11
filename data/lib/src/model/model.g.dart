// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddMoreData _$AddMoreDataFromJson(Map<String, dynamic> json) => AddMoreData(
      name: json['name'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
    );

Map<String, dynamic> _$AddMoreDataToJson(AddMoreData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'items': instance.items?.map((e) => e.toJson()).toList(),
      'id': instance.id,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      id: json['id'] as String?,
      name: json['name'] as String?,
      isSelected: json['is_selected'] as bool? ?? false,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'is_selected': instance.isSelected,
    };

ChatUser _$ChatUserFromJson(Map<String, dynamic> json) => ChatUser(
      id: json['_id'] as String,
      name: json['name'] as String,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ChatUserToJson(ChatUser instance) => <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

Business _$BusinessFromJson(Map<String, dynamic> json) => Business(
      id: json['_id'] as String,
      name: json['name'] as String,
      businessLocationName: json['business_location_name'] as String?,
      image: json['image'] as String?,
      isAllowEditMsg: (json['isAllowEditMsg'] as num?)?.toInt() ?? 0,
      isAllowDeleteMsg: (json['isAllowDeleteMsg'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BusinessToJson(Business instance) => <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'business_location_name': instance.businessLocationName,
      'image': instance.image,
      'isAllowEditMsg': instance.isAllowEditMsg,
      'isAllowDeleteMsg': instance.isAllowDeleteMsg,
    };

Group _$GroupFromJson(Map<String, dynamic> json) => Group(
      id: json['_id'] as String,
      name: json['name'] as String,
      userId: json['userId'] as String?,
      image: json['image'] as String?,
      description: json['description'] as String?,
      geoTag: json['geoTag'] == null
          ? null
          : GeoTag.fromJson(json['geoTag'] as Map<String, dynamic>),
      private: json['private'] as bool? ?? false,
      isEvent: json['isEvent'] as bool? ?? false,
    );

Map<String, dynamic> _$GroupToJson(Group instance) => <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'userId': instance.userId,
      'description': instance.description,
      'geoTag': instance.geoTag?.toJson(),
      'private': instance.private,
      'isEvent': instance.isEvent,
    };

BlockUser _$BlockUserFromJson(Map<String, dynamic> json) => BlockUser(
      id: json['_id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$BlockUserToJson(BlockUser instance) => <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'createdAt': instance.createdAt,
    };

InboxDetails _$InboxDetailsFromJson(Map<String, dynamic> json) => InboxDetails(
      id: json['id'] as String?,
      senderId: json['senderId'] as String?,
      receiverId: json['receiverId'] as String?,
      chatCategory: json['chatCategory'] as String?,
      clearedAt:
          InboxDetails._intToDateTime((json['clearedAt'] as num?)?.toInt()),
      pin: InboxDetails._boolFromInt((json['pin'] as num?)?.toInt()),
      mute: InboxDetails._boolFromInt((json['mute'] as num?)?.toInt()),
      deleted: InboxDetails._boolFromInt((json['deleted'] as num?)?.toInt()),
      active: InboxDetails._boolFromInt((json['active'] as num?)?.toInt()),
      online: InboxDetails._boolFromInt((json['online'] as num?)?.toInt()),
      typing: json['typing'] as bool? ?? false,
      typingBy: json['typingBy'] as String? ?? '',
      
      user: json['user'] == null
          ? null
          : ChatUser.fromJson(json['user'] as Map<String, dynamic>),
      employee: (json['employee'] as List<dynamic>?)
          ?.map((e) => ChatUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      admins: (json['admins'] as List<dynamic>?)
          ?.map((e) => ChatUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => ChatUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      business: json['business'] == null
          ? null
          : Business.fromJson(json['business'] as Map<String, dynamic>),
      groupData: json['groupData'] == null
          ? null
          : Group.fromJson(json['groupData'] as Map<String, dynamic>),
      type: (json['type'] as num?)?.toInt() ?? 1,
      createdAt:
          InboxDetails._intToDateTime((json['createdAt'] as num?)?.toInt()),
      updatedAt:
          InboxDetails._intToDateTime((json['updatedAt'] as num?)?.toInt()),
      mId: json['mId'] as String?,
      reaction: json['reaction'] as String?,
      chatId: json['chatId'] as String? ?? '',
      businessId: json['businessId'] as String? ?? '',
      businessUserId: json['businessUserId'] as String? ?? '',
      businessAddressId: json['businessAddressId'] as String? ?? '',
      groupId: json['groupId'] as String? ?? '',
      message: json['message'] as String?,
      userName: json['userName'] as String?,
      msgType: (json['msgType'] as num?)?.toInt(),
      convType: (json['convType'] as num?)?.toInt(),
      readStatus: (json['readStatus'] as num?)?.toInt(),
      deletedStatus: (json['deletedStatus'] as num?)?.toInt(),
      messageDate:
          InboxDetails._intToDateTime((json['messageDate'] as num?)?.toInt()),
      unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
      isSelect: (json['isSelect'] as num?)?.toInt() ?? 0,
      messageSenderId: json['messageSenderId'] as String?,
      status: (json['status'] as num?)?.toInt(),
      isDeletedGroup: json['isDeletedGroup'] as bool? ?? false,
      blockedByMe: (json['blockedByMe'] as num?)?.toInt() ?? 0,
      blockedByThem: (json['blockedByThem'] as num?)?.toInt() ?? 0,
      archive: (json['archive'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InboxDetailsToJson(InboxDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'receiverId': instance.receiverId,
      'chatCategory': instance.chatCategory,
      'clearedAt': instance.clearedAt?.toIso8601String(),
      'pin': InboxDetails._boolToInt(instance.pin),
      'mute': InboxDetails._boolToInt(instance.mute),
      'deleted': InboxDetails._boolToInt(instance.deleted),
      'active': InboxDetails._boolToInt(instance.active),
      'online': InboxDetails._boolToInt(instance.online),
      'typing': instance.typing,
      'typingBy': instance.typingBy,
      'unreadCount': instance.unreadCount,
      'isSelect': instance.isSelect,
      'type': instance.type,
      'chatId': instance.chatId,
      'businessId': instance.businessId,
      'businessUserId': instance.businessUserId,
      'businessAddressId': instance.businessAddressId,
      'groupId': instance.groupId,
      'user': instance.user?.toJson(),
      'employee': instance.employee?.map((e) => e.toJson()).toList(),
      'admins': instance.admins?.map((e) => e.toJson()).toList(),
      'members': instance.members?.map((e) => e.toJson()).toList(),
      'business': instance.business?.toJson(),
      'groupData': instance.groupData?.toJson(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'messageDate': instance.messageDate?.toIso8601String(),
      'blockedByMe': instance.blockedByMe,
      'blockedByThem': instance.blockedByThem,
      'reaction': instance.reaction,
      'mId': instance.mId,
      'message': instance.message,
      'userName': instance.userName,
      'msgType': instance.msgType,
      'convType': instance.convType,
      'readStatus': instance.readStatus,
      'deletedStatus': instance.deletedStatus,
      'messageSenderId': instance.messageSenderId,
      'status': instance.status,
      'archive': instance.archive,
      'isDeletedGroup': instance.isDeletedGroup,
    };

Event _$EventFromJson(Map<String, dynamic> json) => Event(
      sId: json['_id'] as String?,
      userId: json['userId'] as String?,
      address: json['address'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      userName: json['userName'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      inviteId: (json['inviteId'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      startDate: json['startDate'] as String?,
      startTime: json['startTime'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      duration: (json['duration'] as num?)?.toInt(),
      visibility: (json['visibility'] as num?)?.toInt(),
      isBlockEvent: (json['isBlockEvent'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      cancelledReason: json['cancelledReason'] as String?,
      createdAt: json['createdAt'] as String?,
    )
      ..userImage = json['userImage'] as String?
      ..averageTrust = (json['averageTrust'] as num?)?.toInt();

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
      '_id': instance.sId,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'averageTrust': instance.averageTrust,
      'address': instance.address,
      'location': instance.location?.toJson(),
      'image': instance.image,
      'name': instance.name,
      'description': instance.description,
      'inviteId': instance.inviteId,
      'startDate': instance.startDate,
      'startTime': instance.startTime,
      'duration': instance.duration,
      'visibility': instance.visibility,
      'rating': instance.rating,
      'isBlockEvent': instance.isBlockEvent,
      'status': instance.status,
      'cancelledReason': instance.cancelledReason,
      'createdAt': instance.createdAt,
    };

EventInvitationData _$EventInvitationDataFromJson(Map<String, dynamic> json) =>
    EventInvitationData(
      invitationId: json['_id'] as String?,
      userId: json['userId'] as String?,
      eventId: json['eventId'] as String?,
      invitedUserId: json['invitedUserId'] as String?,
      inviteUserName: json['inviteUserName'] as String?,
    );

Map<String, dynamic> _$EventInvitationDataToJson(
        EventInvitationData instance) =>
    <String, dynamic>{
      '_id': instance.invitationId,
      'userId': instance.userId,
      'eventId': instance.eventId,
      'invitedUserId': instance.invitedUserId,
      'inviteUserName': instance.inviteUserName,
    };

EventModel _$EventModelFromJson(Map<String, dynamic> json) => EventModel(
      eId: json['_id'] as String?,
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      permission: json['permission'] == null
          ? null
          : Permissions.fromJson(json['permission'] as Map<String, dynamic>),
      averageTrust: (json['trust'] as num?)?.toInt(),
      userImage: json['userImage'] as String?,
      businessImage: json['businessImage'] as String?,
      friendStatus: (json['friendStatus'] as num?)?.toInt(),
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      inviteId: (json['inviteId'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
      video: (json['video'] as List<dynamic>?)
          ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      colorCode: json['colorCode'] as String?,
      eventDate: json['eventDate'] as String?,
      eventUtcTime: json['eventUtcTime'] as String? ?? "",
      startDateTime: json['startDateTime'] as String? ?? "",
      endDateTime: json['endDateTime'] as String? ?? "",
      eventDates: (json['eventDates'] as List<dynamic>?)
              ?.map(
                  (e) => EventDateTimeData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      eventInvitations: (json['eventInvitations'] as List<dynamic>?)
              ?.map((e) =>
                  EventInvitationData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      time: json['time'] as String?,
      noOfGuest: (json['noOfGuest'] as num?)?.toInt(),
      isGuestShow: (json['isGuestShow'] as num?)?.toInt() ?? 1,
      duration: (json['duration'] as num?)?.toInt(),
      visibility: (json['visibility'] as num?)?.toInt() ?? 0,
      rsvpUserCount: (json['rvspUserCount'] as num?)?.toInt() ?? 0,
      interestedUserCount: (json['interstedUserCount'] as num?)?.toInt() ?? 0,
      invitedUserId: json['invitedUserId'] as String? ?? "",
      currentServerDate: json['curratDate'] as String? ?? "",
      invitedStatus: (json['invitedStatus'] as num?)?.toInt() ?? 0,
      isCancle: (json['isCancle'] as num?)?.toInt() ?? 0,
      cancelledReason: json['cancelledReason'] as String?,
      isDelete: (json['isDelete'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['__v'] as num?)?.toInt(),
      addresses: (json['addresses'] as List<dynamic>?)
              ?.map((e) => EventAddress.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      privateSwitch: json['privateSwitch'] as bool? ?? false,
      linkListCheckBox: json['linkListCheckBox'] as bool? ?? true,
      followListCheckBox: json['followListCheckBox'] as bool? ?? true,
      isLoading: json['isLoading'] as bool? ?? false,
      isFollow: (json['isFollow'] as num?)?.toInt(),
      isFollowBusiness: (json['isFollowBusiness'] as num?)?.toInt() ?? 0,
      isCheckIn: (json['isCheckIn'] as num?)?.toInt() ?? 0,
      rsvpDate: json['rsvpDate'] as String?,
      businessIsApprove: (json['businessIsApprove'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$EventModelToJson(EventModel instance) =>
    <String, dynamic>{
      '_id': instance.eId,
      'userId': instance.userId,
      'userName': instance.userName,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'permission': instance.permission?.toJson(),
      'trust': instance.averageTrust,
      'userImage': instance.userImage,
      'businessImage': instance.businessImage,
      'inviteId': instance.inviteId,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'video': instance.video?.map((e) => e.toJson()).toList(),
      'addresses': instance.addresses.map((e) => e.toJson()).toList(),
      'colorCode': instance.colorCode,
      'eventDate': instance.eventDate,
      'time': instance.time,
      'noOfGuest': instance.noOfGuest,
      'isGuestShow': instance.isGuestShow,
      'eventUtcTime': instance.eventUtcTime,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'eventDates': instance.eventDates.map((e) => e.toJson()).toList(),
      'duration': instance.duration,
      'visibility': instance.visibility,
      'rvspUserCount': instance.rsvpUserCount,
      'interstedUserCount': instance.interestedUserCount,
      'curratDate': instance.currentServerDate,
      'eventInvitations':
          instance.eventInvitations.map((e) => e.toJson()).toList(),
      'invitedUserId': instance.invitedUserId,
      'invitedStatus': instance.invitedStatus,
      'isCancle': instance.isCancle,
      'cancelledReason': instance.cancelledReason,
      'isDelete': instance.isDelete,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'friendStatus': instance.friendStatus,
      '__v': instance.iV,
      'privateSwitch': instance.privateSwitch,
      'linkListCheckBox': instance.linkListCheckBox,
      'followListCheckBox': instance.followListCheckBox,
      'isFollow': instance.isFollow,
      'isFollowBusiness': instance.isFollowBusiness,
      'isLoading': instance.isLoading,
      'isCheckIn': instance.isCheckIn,
      'rsvpDate': instance.rsvpDate,
      'businessIsApprove': instance.businessIsApprove,
    };

EventAddress _$EventAddressFromJson(Map<String, dynamic> json) => EventAddress(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      eventId: json['eventId'] as String?,
      distance: (json['distance'] as num?)?.toInt(),
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EventAddressToJson(EventAddress instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'physicalAddress': instance.physicalAddress,
      'eventId': instance.eventId,
      'distance': instance.distance,
      'location': instance.location?.toJson(),
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.iV,
    };

EventLinkAndFollowData _$EventLinkAndFollowDataFromJson(
        Map<String, dynamic> json) =>
    EventLinkAndFollowData(
      id: json['_id'] as String?,
      toUser: json['toUser'] as String?,
      fromUser: json['fromUser'] as String?,
      recipient: json['recipient'] as String?,
      requester: json['requester'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      userImage: json['userImage'] as String?,
      isInvitations: (json['isInvitations'] as num?)?.toInt(),
      permission: json['permission'] == null
          ? null
          : PermissionData.fromJson(json['permission'] as Map<String, dynamic>),
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$EventLinkAndFollowDataToJson(
        EventLinkAndFollowData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'toUser': instance.toUser,
      'fromUser': instance.fromUser,
      'recipient': instance.recipient,
      'requester': instance.requester,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'isInvitations': instance.isInvitations,
      'permission': instance.permission?.toJson(),
      'createdAt': instance.createdAt,
    };

EventInviteDetail _$EventInviteDetailFromJson(Map<String, dynamic> json) =>
    EventInviteDetail(
      json['_id'] as String?,
      json['eventId'] as String?,
      (json['status'] as num?)?.toInt(),
      json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      json['physicalAddress'] as String?,
      json['checkInTime'] as String?,
      json['rejectReason'] as String?,
    );

Map<String, dynamic> _$EventInviteDetailToJson(EventInviteDetail instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'eventId': instance.eventId,
      'status': instance.status,
      'location': instance.location?.toJson(),
      'physicalAddress': instance.physicalAddress,
      'checkInTime': instance.checkInTime,
      'rejectReason': instance.rejectReason,
    };

EventMemberList _$EventMemberListFromJson(Map<String, dynamic> json) =>
    EventMemberList(
      json['_id'] as String?,
      json['invitedUserId'] as String?,
      json['fullName'] as String?,
      json['userName'] as String?,
      json['checkInTime'] as String?,
      json['image'] as String?,
      (json['status'] as num?)?.toInt(),
      json['rejectReason'] as String?,
    );

Map<String, dynamic> _$EventMemberListToJson(EventMemberList instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'invitedUserId': instance.invitedUserId,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'checkInTime': instance.checkInTime,
      'image': instance.image,
      'status': instance.status,
      'rejectReason': instance.rejectReason,
    };

EventInvitedUser _$EventInvitedUserFromJson(Map<String, dynamic> json) =>
    EventInvitedUser(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      image: json['image'] as String?,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      eventTitle: json['eventTitle'] as String?,
      eventId: json['eventId'] as String?,
      status: (json['status'] as num?)?.toInt(),
      eventImage: (json['eventImage'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      eventVideo: (json['eventVideo'] as List<dynamic>?)
              ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$EventInvitedUserToJson(EventInvitedUser instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'image': instance.image,
      'permissions': instance.permissions?.toJson(),
      'eventTitle': instance.eventTitle,
      'eventId': instance.eventId,
      'status': instance.status,
      'eventImage': instance.eventImage,
      'eventVideo': instance.eventVideo?.map((e) => e.toJson()).toList(),
    };

AllEventData _$AllEventDataFromJson(Map<String, dynamic> json) => AllEventData(
      eId: json['_id'] as String?,
      userId: json['userId'] as String?,
      invitedUserId: json['invitedUserId'] as String?,
      userName: json['userName'] as String?,
      profilePic: json['profilePic'] as String?,
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      inviteId: (json['inviteId'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      startDateTime: json['startDateTime'] as String? ?? "",
      endDateTime: json['endDateTime'] as String? ?? "",
      eventDates: (json['eventDates'] as List<dynamic>?)
              ?.map(
                  (e) => EventDateTimeData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      title: json['title'] as String?,
      description: json['description'] as String?,
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
      video: (json['video'] as List<dynamic>?)
          ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      colorCode: json['colorCode'] as String?,
      eventDate: json['eventDate'] as String?,
      time: json['time'] as String?,
      duration: (json['duration'] as num?)?.toInt() ?? 3,
      userImage: json['userImage'] as String?,
      noOfGuest: (json['noOfGuest'] as num?)?.toInt(),
      visibility: (json['visibility'] as num).toInt(),
      isCancel: (json['isCancle'] as num?)?.toInt() ?? 0,
      cancelledReason: json['cancelledReason'] as String?,
      isDelete: (json['isDelete'] as num).toInt(),
      status: (json['status'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['__v'] as num?)?.toInt(),
      trust: (json['trust'] as num?)?.toInt() ?? 0,
      invitedStatus: (json['invitedStatus'] as num?)?.toInt() ?? -1,
      interestedUserCount: (json['interstedUserCount'] as num?)?.toInt() ?? 0,
      rsvpUserCount: (json['rvspUserCount'] as num?)?.toInt() ?? 0,
      permission: json['permission'] == null
          ? null
          : Permissions.fromJson(json['permission'] as Map<String, dynamic>),
      followUser: json['followUser'],
      followBusinessUser: json['followBusinessUser'],
      linkUser: json['linkUser'],
      isLoading: json['isLoading'] as bool? ?? false,
      isLast: json['isLast'] as bool? ?? false,
      rsvpDate: json['rsvpDate'] as String?,
    );

Map<String, dynamic> _$AllEventDataToJson(AllEventData instance) =>
    <String, dynamic>{
      '_id': instance.eId,
      'userId': instance.userId,
      'invitedUserId': instance.invitedUserId,
      'userName': instance.userName,
      'profilePic': instance.profilePic,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'physicalAddress': instance.physicalAddress,
      'location': instance.location?.toJson(),
      'distance': instance.distance,
      'inviteId': instance.inviteId,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'video': instance.video?.map((e) => e.toJson()).toList(),
      'colorCode': instance.colorCode,
      'eventDate': instance.eventDate,
      'time': instance.time,
      'duration': instance.duration,
      'userImage': instance.userImage,
      'noOfGuest': instance.noOfGuest,
      'visibility': instance.visibility,
      'isCancle': instance.isCancel,
      'cancelledReason': instance.cancelledReason,
      'isDelete': instance.isDelete,
      'status': instance.status,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'eventDates': instance.eventDates.map((e) => e.toJson()).toList(),
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.iV,
      'trust': instance.trust,
      'invitedStatus': instance.invitedStatus,
      'interstedUserCount': instance.interestedUserCount,
      'rvspUserCount': instance.rsvpUserCount,
      'permission': instance.permission?.toJson(),
      'followUser': instance.followUser,
      'followBusinessUser': instance.followBusinessUser,
      'linkUser': instance.linkUser,
      'isLoading': instance.isLoading,
      'isLast': instance.isLast,
      'rsvpDate': instance.rsvpDate,
    };

EventDateTimeData _$EventDateTimeDataFromJson(Map<String, dynamic> json) =>
    EventDateTimeData(
      date: json['date'] as String,
      startUtc: json['startUtc'] as String? ?? "",
      start: json['start'] as String? ?? "",
      endUtc: json['endUtc'] as String? ?? "",
      end: json['end'] as String? ?? "",
      timeZone: json['timeZone'] as String? ?? "",
    );

Map<String, dynamic> _$EventDateTimeDataToJson(EventDateTimeData instance) =>
    <String, dynamic>{
      'date': instance.date,
      'startUtc': instance.startUtc,
      'start': instance.start,
      'endUtc': instance.endUtc,
      'end': instance.end,
      'timeZone': instance.timeZone,
    };

GlobalUser _$GlobalUserFromJson(Map<String, dynamic> json) => GlobalUser(
      userId: json['userId'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      status: (json['status'] as num?)?.toInt(),
      address: json['address'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      userStatus: json['userStatus'] as String?,
      profilePic: json['profilePic'] as String?,
      contact: (json['contact'] as num?)?.toInt(),
      online: json['online'] as bool? ?? false,
      trustLevel: (json['trustLevel'] as num?)?.toInt() ?? 0,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      chatPermission: json['chatPermission'] == null
          ? null
          : ChatPermission.fromJson(
              json['chatPermission'] as Map<String, dynamic>),
      locationPermission: json['locationPermission'] == null
          ? null
          : LocationPermissionRequest.fromJson(
              json['locationPermission'] as Map<String, dynamic>),
      visibility: json['visibility'] == null
          ? null
          : VisibilityPermission.fromJson(
              json['visibility'] as Map<String, dynamic>),
      employee: json['employee'] == null
          ? null
          : LocationsEmployees.fromJson(
              json['employee'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GlobalUserToJson(GlobalUser instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'profilePic': instance.profilePic,
      'address': instance.address,
      'email': instance.email,
      'mobile': instance.mobile,
      'userStatus': instance.userStatus,
      'status': instance.status,
      'contact': instance.contact,
      'trustLevel': instance.trustLevel,
      'isProfileComplete': instance.isProfileComplete,
      'distance': instance.distance,
      'online': instance.online,
      'location': instance.location?.toJson(),
      'chatPermission': instance.chatPermission?.toJson(),
      'locationPermission': instance.locationPermission?.toJson(),
      'visibility': instance.visibility?.toJson(),
      'employee': instance.employee?.toJson(),
    };

GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) => GroupMember(
      sId: json['_id'] as String?,
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => Members.fromJson(e as Map<String, dynamic>))
          .toList(),
      admins: (json['admins'] as List<dynamic>?)
          ?.map((e) => Members.fromJson(e as Map<String, dynamic>))
          .toList(),
      isEvent: json['isEvent'] as bool? ?? false,
    );

Map<String, dynamic> _$GroupMemberToJson(GroupMember instance) =>
    <String, dynamic>{
      '_id': instance.sId,
      'members': instance.members?.map((e) => e.toJson()).toList(),
      'isEvent': instance.isEvent,
      'admins': instance.admins?.map((e) => e.toJson()).toList(),
    };

Members _$MembersFromJson(Map<String, dynamic> json) => Members(
      sId: json['_id'] as String?,
      userId: json['user_id'] as String?,
      name: json['name'] as String?,
      userName: json['userName'] as String?,
      image: json['image'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['__v'] as num?)?.toInt(),
      isAdmin: json['is_admin'] as bool? ?? false,
    );

Map<String, dynamic> _$MembersToJson(Members instance) => <String, dynamic>{
      '_id': instance.sId,
      'user_id': instance.userId,
      'userName': instance.userName,
      'name': instance.name,
      'image': instance.image,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.iV,
      'is_admin': instance.isAdmin,
    };

Admins _$AdminsFromJson(Map<String, dynamic> json) => Admins(
      sId: json['_id'] as String?,
      userId: json['user_id'] as String?,
      name: json['name'] as String?,
      userName: json['userName'] as String?,
      image: json['image'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdminsToJson(Admins instance) => <String, dynamic>{
      '_id': instance.sId,
      'user_id': instance.userId,
      'userName': instance.userName,
      'name': instance.name,
      'image': instance.image,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.iV,
    };

GroupMembers _$GroupMembersFromJson(Map<String, dynamic> json) => GroupMembers(
      sId: json['_id'] as String?,
      chatId: json['chatId'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      description: json['description'] as String?,
      private: json['private'] as bool?,
      members:
          (json['members'] as List<dynamic>?)?.map((e) => e as String).toList(),
      admins:
          (json['admins'] as List<dynamic>?)?.map((e) => e as String).toList(),
      createdBy: json['createdBy'] == null
          ? null
          : CreatedBy.fromJson(json['createdBy'] as Map<String, dynamic>),
      addressData: json['addressData'] == null
          ? null
          : AddressData.fromJson(json['addressData'] as Map<String, dynamic>),
      isGroup: json['isGroup'] as bool?,
      distance: (json['distance'] as num?)?.toDouble(),
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GroupMembersToJson(GroupMembers instance) =>
    <String, dynamic>{
      '_id': instance.sId,
      'chatId': instance.chatId,
      'name': instance.name,
      'image': instance.image,
      'description': instance.description,
      'private': instance.private,
      'members': instance.members,
      'admins': instance.admins,
      'createdBy': instance.createdBy?.toJson(),
      'addressData': instance.addressData?.toJson(),
      'location': instance.location?.toJson(),
      'isGroup': instance.isGroup,
      'distance': instance.distance,
    };

CreatedBy _$CreatedByFromJson(Map<String, dynamic> json) => CreatedBy(
      id: json['id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$CreatedByToJson(CreatedBy instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

AddressData _$AddressDataFromJson(Map<String, dynamic> json) => AddressData(
      name: json['name'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$AddressDataToJson(AddressData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
    };

AddEditGroupData _$AddEditGroupDataFromJson(Map<String, dynamic> json) =>
    AddEditGroupData(
      title: json['title'] as String,
      description: json['description'] as String,
      address: json['address'] as String? ?? "",
      image: json['image'] as String? ?? "",
      geoTag: json['geoTag'] == null
          ? null
          : GeoTag.fromJson(json['geoTag'] as Map<String, dynamic>),
      isPrivate: json['isPrivate'] as bool? ?? false,
    );

Map<String, dynamic> _$AddEditGroupDataToJson(AddEditGroupData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'address': instance.address,
      'image': instance.image,
      'geoTag': instance.geoTag?.toJson(),
      'isPrivate': instance.isPrivate,
    };

MapRoute _$MapRouteFromJson(Map<String, dynamic> json) => MapRoute(
      geocodedWaypoints: (json['geocoded_waypoints'] as List<dynamic>?)
          ?.map((e) => GeocodedWaypoints.fromJson(e as Map<String, dynamic>))
          .toList(),
      routes: (json['routes'] as List<dynamic>?)
          ?.map((e) => Routes.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$MapRouteToJson(MapRoute instance) => <String, dynamic>{
      'geocoded_waypoints':
          instance.geocodedWaypoints?.map((e) => e.toJson()).toList(),
      'routes': instance.routes?.map((e) => e.toJson()).toList(),
      'status': instance.status,
    };

GeocodedWaypoints _$GeocodedWaypointsFromJson(Map<String, dynamic> json) =>
    GeocodedWaypoints(
      geocoderStatus: json['geocoder_status'] as String?,
      placeId: json['place_id'] as String?,
      types:
          (json['types'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$GeocodedWaypointsToJson(GeocodedWaypoints instance) =>
    <String, dynamic>{
      'geocoder_status': instance.geocoderStatus,
      'place_id': instance.placeId,
      'types': instance.types,
    };

Routes _$RoutesFromJson(Map<String, dynamic> json) => Routes(
      bounds: json['bounds'] == null
          ? null
          : Bounds.fromJson(json['bounds'] as Map<String, dynamic>),
      copyrights: json['copyrights'] as String?,
      legs: (json['legs'] as List<dynamic>?)
          ?.map((e) => Legs.fromJson(e as Map<String, dynamic>))
          .toList(),
      overviewPolyline: json['overview_polyline'] == null
          ? null
          : Polylines.fromJson(
              json['overview_polyline'] as Map<String, dynamic>),
      summary: json['summary'] as String?,
      warnings: json['warnings'] as List<dynamic>?,
      waypointOrder: json['waypoint_order'] as List<dynamic>?,
    );

Map<String, dynamic> _$RoutesToJson(Routes instance) => <String, dynamic>{
      'bounds': instance.bounds?.toJson(),
      'copyrights': instance.copyrights,
      'legs': instance.legs?.map((e) => e.toJson()).toList(),
      'overview_polyline': instance.overviewPolyline?.toJson(),
      'summary': instance.summary,
      'warnings': instance.warnings,
      'waypoint_order': instance.waypointOrder,
    };

Bounds _$BoundsFromJson(Map<String, dynamic> json) => Bounds(
      northeast: json['northeast'] == null
          ? null
          : Northeast.fromJson(json['northeast'] as Map<String, dynamic>),
      southwest: json['southwest'] == null
          ? null
          : Northeast.fromJson(json['southwest'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BoundsToJson(Bounds instance) => <String, dynamic>{
      'northeast': instance.northeast?.toJson(),
      'southwest': instance.southwest?.toJson(),
    };

Northeast _$NortheastFromJson(Map<String, dynamic> json) => Northeast(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$NortheastToJson(Northeast instance) => <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };

Legs _$LegsFromJson(Map<String, dynamic> json) => Legs(
      distance: json['distance'] == null
          ? null
          : Distance.fromJson(json['distance'] as Map<String, dynamic>),
      duration: json['duration'] == null
          ? null
          : Distance.fromJson(json['duration'] as Map<String, dynamic>),
      endAddress: json['end_address'] as String?,
      endLocation: json['end_location'] == null
          ? null
          : Northeast.fromJson(json['end_location'] as Map<String, dynamic>),
      startAddress: json['start_address'] as String?,
      startLocation: json['start_location'] == null
          ? null
          : Northeast.fromJson(json['start_location'] as Map<String, dynamic>),
      steps: (json['steps'] as List<dynamic>?)
          ?.map((e) => Steps.fromJson(e as Map<String, dynamic>))
          .toList(),
      trafficSpeedEntry: json['traffic_speed_entry'] as List<dynamic>?,
      viaWaypoint: json['via_waypoint'] as List<dynamic>?,
    );

Map<String, dynamic> _$LegsToJson(Legs instance) => <String, dynamic>{
      'distance': instance.distance?.toJson(),
      'duration': instance.duration?.toJson(),
      'end_address': instance.endAddress,
      'end_location': instance.endLocation?.toJson(),
      'start_address': instance.startAddress,
      'start_location': instance.startLocation?.toJson(),
      'steps': instance.steps?.map((e) => e.toJson()).toList(),
      'traffic_speed_entry': instance.trafficSpeedEntry,
      'via_waypoint': instance.viaWaypoint,
    };

Distance _$DistanceFromJson(Map<String, dynamic> json) => Distance(
      text: json['text'] as String?,
      value: (json['value'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DistanceToJson(Distance instance) => <String, dynamic>{
      'text': instance.text,
      'value': instance.value,
    };

Steps _$StepsFromJson(Map<String, dynamic> json) => Steps(
      distance: json['distance'] == null
          ? null
          : Distance.fromJson(json['distance'] as Map<String, dynamic>),
      duration: json['duration'] == null
          ? null
          : Distance.fromJson(json['duration'] as Map<String, dynamic>),
      endLocation: json['end_location'] == null
          ? null
          : Northeast.fromJson(json['end_location'] as Map<String, dynamic>),
      htmlInstructions: json['html_instructions'] as String?,
      polyline: json['polyline'] == null
          ? null
          : Polylines.fromJson(json['polyline'] as Map<String, dynamic>),
      startLocation: json['start_location'] == null
          ? null
          : Northeast.fromJson(json['start_location'] as Map<String, dynamic>),
      travelMode: json['travel_mode'] as String?,
      maneuver: json['maneuver'] as String?,
    );

Map<String, dynamic> _$StepsToJson(Steps instance) => <String, dynamic>{
      'distance': instance.distance?.toJson(),
      'duration': instance.duration?.toJson(),
      'end_location': instance.endLocation?.toJson(),
      'html_instructions': instance.htmlInstructions,
      'polyline': instance.polyline?.toJson(),
      'start_location': instance.startLocation?.toJson(),
      'travel_mode': instance.travelMode,
      'maneuver': instance.maneuver,
    };

Polylines _$PolylinesFromJson(Map<String, dynamic> json) => Polylines(
      points: json['points'] as String?,
    );

Map<String, dynamic> _$PolylinesToJson(Polylines instance) => <String, dynamic>{
      'points': instance.points,
    };

DistanceMatrixResponse _$DistanceMatrixResponseFromJson(
        Map<String, dynamic> json) =>
    DistanceMatrixResponse(
      rows: (json['rows'] as List<dynamic>?)
          ?.map((e) => Rows.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DistanceMatrixResponseToJson(
        DistanceMatrixResponse instance) =>
    <String, dynamic>{
      'rows': instance.rows?.map((e) => e.toJson()).toList(),
    };

Rows _$RowsFromJson(Map<String, dynamic> json) => Rows(
      elements: (json['elements'] as List<dynamic>?)
          ?.map((e) => Elements.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RowsToJson(Rows instance) => <String, dynamic>{
      'elements': instance.elements?.map((e) => e.toJson()).toList(),
    };

Elements _$ElementsFromJson(Map<String, dynamic> json) => Elements(
      distance: json['distance'] == null
          ? null
          : Distance.fromJson(json['distance'] as Map<String, dynamic>),
      duration: json['duration'] == null
          ? null
          : Distance.fromJson(json['duration'] as Map<String, dynamic>),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$ElementsToJson(Elements instance) => <String, dynamic>{
      'distance': instance.distance?.toJson(),
      'duration': instance.duration?.toJson(),
      'status': instance.status,
    };

MyActivity _$MyActivityFromJson(Map<String, dynamic> json) => MyActivity(
      id: json['id'] as String?,
      locations: json['location'] == null
          ? null
          : ActivityLocation.fromJson(json['location'] as Map<String, dynamic>),
      distance: (json['distance'] as num?)?.toDouble(),
      createdAt: json['createdAt'] as String?,
      formattedDate: json['formattedDate'] as String?,
      formattedTime: json['formattedTime'] as String?,
    );

Map<String, dynamic> _$MyActivityToJson(MyActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'location': instance.locations?.toJson(),
      'distance': instance.distance,
      'createdAt': instance.createdAt,
      'formattedDate': instance.formattedDate,
      'formattedTime': instance.formattedTime,
    };

ActivityLocation _$ActivityLocationFromJson(Map<String, dynamic> json) =>
    ActivityLocation(
      type: json['type'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$ActivityLocationToJson(ActivityLocation instance) =>
    <String, dynamic>{
      'address': instance.address,
      'type': instance.type,
      'location': instance.location?.toJson(),
    };

NearBySearch _$NearBySearchFromJson(Map<String, dynamic> json) => NearBySearch(
      htmlAttributions: json['html_attributions'] as List<dynamic>?,
      nextPageToken: json['next_page_token'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => Results.fromJson(e as Map<String, dynamic>))
          .toList(),
      candidates: (json['candidates'] as List<dynamic>?)
          ?.map((e) => Results.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NearBySearchToJson(NearBySearch instance) =>
    <String, dynamic>{
      'html_attributions': instance.htmlAttributions,
      'next_page_token': instance.nextPageToken,
      'results': instance.results?.map((e) => e.toJson()).toList(),
      'candidates': instance.candidates?.map((e) => e.toJson()).toList(),
    };

Results _$ResultsFromJson(Map<String, dynamic> json) => Results(
      businessStatus: json['business_status'] as String?,
      geometry: json['geometry'] == null
          ? null
          : Geometry.fromJson(json['geometry'] as Map<String, dynamic>),
      icon: json['icon'] as String?,
      iconBackgroundColor: json['icon_background_color'] as String?,
      iconMaskBaseUri: json['icon_mask_base_uri'] as String?,
      name: json['name'] as String?,
      openingHours: json['opening_hours'] == null
          ? null
          : OpeningHours.fromJson(
              json['opening_hours'] as Map<String, dynamic>),
      photos: (json['photos'] as List<dynamic>?)
          ?.map((e) => Photos.fromJson(e as Map<String, dynamic>))
          .toList(),
      placeId: json['place_id'] as String?,
      plusCode: json['plus_code'] == null
          ? null
          : PlusCode.fromJson(json['plus_code'] as Map<String, dynamic>),
      rating: (json['rating'] as num?)?.toDouble(),
      distance: (json['distance'] as num?)?.toDouble(),
      reference: json['reference'] as String?,
      scope: json['scope'] as String?,
      types:
          (json['types'] as List<dynamic>?)?.map((e) => e as String).toList(),
      userRatingsTotal: (json['user_ratings_total'] as num?)?.toInt(),
      vicinity: json['vicinity'] as String?,
    );

Map<String, dynamic> _$ResultsToJson(Results instance) => <String, dynamic>{
      'business_status': instance.businessStatus,
      'geometry': instance.geometry?.toJson(),
      'icon': instance.icon,
      'icon_background_color': instance.iconBackgroundColor,
      'icon_mask_base_uri': instance.iconMaskBaseUri,
      'name': instance.name,
      'opening_hours': instance.openingHours?.toJson(),
      'photos': instance.photos?.map((e) => e.toJson()).toList(),
      'place_id': instance.placeId,
      'plus_code': instance.plusCode?.toJson(),
      'rating': instance.rating,
      'distance': instance.distance,
      'reference': instance.reference,
      'scope': instance.scope,
      'types': instance.types,
      'user_ratings_total': instance.userRatingsTotal,
      'vicinity': instance.vicinity,
    };

Geometry _$GeometryFromJson(Map<String, dynamic> json) => Geometry(
      location: json['location'] == null
          ? null
          : Locations.fromJson(json['location'] as Map<String, dynamic>),
      viewport: json['viewport'] == null
          ? null
          : Viewport.fromJson(json['viewport'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GeometryToJson(Geometry instance) => <String, dynamic>{
      'location': instance.location?.toJson(),
      'viewport': instance.viewport?.toJson(),
    };

Locations _$LocationsFromJson(Map<String, dynamic> json) => Locations(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LocationsToJson(Locations instance) => <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };

Viewport _$ViewportFromJson(Map<String, dynamic> json) => Viewport(
      northeast: json['northeast'] == null
          ? null
          : Locations.fromJson(json['northeast'] as Map<String, dynamic>),
      southwest: json['southwest'] == null
          ? null
          : Locations.fromJson(json['southwest'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ViewportToJson(Viewport instance) => <String, dynamic>{
      'northeast': instance.northeast?.toJson(),
      'southwest': instance.southwest?.toJson(),
    };

OpeningHours _$OpeningHoursFromJson(Map<String, dynamic> json) => OpeningHours(
      openNow: json['open_now'] as bool?,
    );

Map<String, dynamic> _$OpeningHoursToJson(OpeningHours instance) =>
    <String, dynamic>{
      'open_now': instance.openNow,
    };

Photos _$PhotosFromJson(Map<String, dynamic> json) => Photos(
      height: (json['height'] as num?)?.toInt(),
      htmlAttributions: (json['html_attributions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      photoReference: json['photo_reference'] as String?,
      width: (json['width'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PhotosToJson(Photos instance) => <String, dynamic>{
      'height': instance.height,
      'html_attributions': instance.htmlAttributions,
      'photo_reference': instance.photoReference,
      'width': instance.width,
    };

PlusCode _$PlusCodeFromJson(Map<String, dynamic> json) => PlusCode(
      compoundCode: json['compound_code'] as String?,
      globalCode: json['global_code'] as String?,
    );

Map<String, dynamic> _$PlusCodeToJson(PlusCode instance) => <String, dynamic>{
      'compound_code': instance.compoundCode,
      'global_code': instance.globalCode,
    };

SearchUser _$SearchUserFromJson(Map<String, dynamic> json) => SearchUser(
      document: json['document'] == null
          ? null
          : Document.fromJson(json['document'] as Map<String, dynamic>),
      optionalMobile: json['optionalMobile'] == null
          ? null
          : OptionalMobile.fromJson(
              json['optionalMobile'] as Map<String, dynamic>),
      image: json['image'] == null
          ? null
          : Images.fromJson(json['image'] as Map<String, dynamic>),
      averageRating: json['averageRating'] == null
          ? null
          : AverageRating.fromJson(
              json['averageRating'] as Map<String, dynamic>),
      trustLevel: json['trustLevel'] == null
          ? null
          : TrustLevel.fromJson(json['trustLevel'] as Map<String, dynamic>),
      sId: json['_id'] as String?,
      userId: json['userId'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
      status: (json['status'] as num?)?.toInt(),
      device: (json['device'] as num?)?.toInt(),
      isVerify: (json['isVerify'] as num?)?.toInt(),
      isNewUser: (json['isNewUser'] as num?)?.toInt() ?? 0,
      isRequestSent: json['isRequestSent'] as bool? ?? false,
      userTrace: (json['userTrace'] as num?)?.toInt(),
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt(),
      reference: (json['reference'] as List<dynamic>?)
          ?.map((e) => References.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastLogin: json['lastLogin'] as String?,
      contacts: json['contacts'] as List<dynamic>?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['i_v'] as num?)?.toInt(),
      averageTrust: (json['averageTrust'] as num?)?.toInt(),
      address: json['address'] == null
          ? null
          : HomeAddress.fromJson(json['address'] as Map<String, dynamic>),
      bio: json['bio'] as String?,
      mobile: json['mobile'] as String?,
      userName: json['userName'] as String?,
      userStatus: json['userStatus'] as String?,
      employee: json['employee'] == null
          ? null
          : Employee.fromJson(json['employee'] as Map<String, dynamic>),
      permissions: json['permissions'] == null
          ? null
          : Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchUserToJson(SearchUser instance) =>
    <String, dynamic>{
      'document': instance.document?.toJson(),
      'optionalMobile': instance.optionalMobile?.toJson(),
      'image': instance.image?.toJson(),
      'averageRating': instance.averageRating?.toJson(),
      'trustLevel': instance.trustLevel?.toJson(),
      '_id': instance.sId,
      'userId': instance.userId,
      'fullName': instance.fullName,
      'email': instance.email,
      'password': instance.password,
      'status': instance.status,
      'device': instance.device,
      'isVerify': instance.isVerify,
      'userTrace': instance.userTrace,
      'isProfileComplete': instance.isProfileComplete,
      'reference': instance.reference?.map((e) => e.toJson()).toList(),
      'lastLogin': instance.lastLogin,
      'contacts': instance.contacts,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'i_v': instance.iV,
      'averageTrust': instance.averageTrust,
      'address': instance.address?.toJson(),
      'bio': instance.bio,
      'mobile': instance.mobile,
      'userName': instance.userName,
      'userStatus': instance.userStatus,
      'employee': instance.employee?.toJson(),
      'permissions': instance.permissions?.toJson(),
      'isNewUser': instance.isNewUser,
      'isRequestSent': instance.isRequestSent,
    };

HomeAddress _$HomeAddressFromJson(Map<String, dynamic> json) => HomeAddress(
      location: json['location'] == null
          ? null
          : Locations.fromJson(json['location'] as Map<String, dynamic>),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$HomeAddressToJson(HomeAddress instance) =>
    <String, dynamic>{
      'location': instance.location?.toJson(),
      'name': instance.name,
    };

OptionalMobile _$OptionalMobileFromJson(Map<String, dynamic> json) =>
    OptionalMobile(
      secondary: json['secondary'] as String?,
      alternative: json['alternative'] as String?,
    );

Map<String, dynamic> _$OptionalMobileToJson(OptionalMobile instance) =>
    <String, dynamic>{
      'secondary': instance.secondary,
      'alternative': instance.alternative,
    };

Images _$ImagesFromJson(Map<String, dynamic> json) => Images(
      profilePic: json['profilePic'] as String?,
    );

Map<String, dynamic> _$ImagesToJson(Images instance) => <String, dynamic>{
      'profilePic': instance.profilePic,
    };

Employee _$EmployeeFromJson(Map<String, dynamic> json) => Employee(
      workHours: json['workHours'] == null
          ? null
          : WorkHours.fromJson(json['workHours'] as Map<String, dynamic>),
      sId: json['_id'] as String?,
      businessId: json['businessId'] as String?,
      employeeId: json['employeeId'] as String?,
      designation: json['designation'] as String?,
    );

Map<String, dynamic> _$EmployeeToJson(Employee instance) => <String, dynamic>{
      'workHours': instance.workHours?.toJson(),
      '_id': instance.sId,
      'businessId': instance.businessId,
      'employeeId': instance.employeeId,
      'designation': instance.designation,
    };

WorkHours _$WorkHoursFromJson(Map<String, dynamic> json) => WorkHours(
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
    );

Map<String, dynamic> _$WorkHoursToJson(WorkHours instance) => <String, dynamic>{
      'startTime': instance.startTime,
      'endTime': instance.endTime,
    };

References _$ReferencesFromJson(Map<String, dynamic> json) => References(
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      id: json['id'] as String?,
      isEndorsed: (json['isEndorsed'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReferencesToJson(References instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'id': instance.id,
      'isEndorsed': instance.isEndorsed,
    };

TrackUser _$TrackUserFromJson(Map<String, dynamic> json) => TrackUser(
      sId: json['_id'] as String?,
      userId: json['userId'] as String?,
      traceUserId: json['traceUserId'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      address: json['address'] == null
          ? null
          : TrackAddress.fromJson(json['address'] as Map<String, dynamic>),
      status: (json['status'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      image: json['image'] as String?,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      formattedDate: json['formatted_date'] as String?,
    );

Map<String, dynamic> _$TrackUserToJson(TrackUser instance) => <String, dynamic>{
      '_id': instance.sId,
      'userId': instance.userId,
      'traceUserId': instance.traceUserId,
      'image': instance.image,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'address': instance.address?.toJson(),
      'status': instance.status,
      'createdAt': instance.createdAt,
      'formatted_date': instance.formattedDate,
      'permissions': instance.permissions?.toJson(),
    };

TrackAddress _$TrackAddressFromJson(Map<String, dynamic> json) => TrackAddress(
      name: json['name'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TrackAddressToJson(TrackAddress instance) =>
    <String, dynamic>{
      'name': instance.name,
      'location': instance.location?.toJson(),
    };

ForgotPassword _$ForgotPasswordFromJson(Map<String, dynamic> json) =>
    ForgotPassword(
      email: json['email'] as String,
      type: (json['type'] as num).toInt(),
    );

Map<String, dynamic> _$ForgotPasswordToJson(ForgotPassword instance) =>
    <String, dynamic>{
      'email': instance.email,
      'type': instance.type,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['_id'] as String,
      firstName: json['first_name'] as String,
      image: json['image'] as String? ?? "",
      email: json['email'] as String,
      country: json['country'] as String?,
      ratingCount: (json['rating_count'] as num?)?.toInt(),
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      '_id': instance.id,
      'first_name': instance.firstName,
      'image': instance.image,
      'email': instance.email,
      'country': instance.country,
      'rating_count': instance.ratingCount,
      'average_rating': instance.averageRating,
      'createdAt': instance.createdAt,
    };

SocialsData _$SocialsDataFromJson(Map<String, dynamic> json) => SocialsData(
      id: json['_id'] as String?,
      repost: json['repost'] == null
          ? null
          : RepostSocialsData.fromJson(json['repost'] as Map<String, dynamic>),
      userId: json['userId'] as String?,
      businessId: json['businessId'] as String?,
      repostId: json['repostId'] as String?,
      userName: json['userName'] as String?,
      businessName: json['businessName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      userImage: json['userImage'] as String?,
      businessImage: json['businessImage'] as String?,
      trust: (json['trust'] as num?)?.toDouble(),
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
      video: (json['video'] as List<dynamic>?)
          ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      address: (json['address'] as List<dynamic>?)
          ?.map((e) => SocialAddressData.fromJson(e as Map<String, dynamic>))
          .toList(),
      visibility: (json['visibility'] as num?)?.toInt(),
      isBlockPost: (json['isBlockPost'] as num?)?.toInt(),
      isDelete: (json['isDelete'] as num?)?.toInt(),
      isComment: (json['isComment'] as num?)?.toInt(),
      isDeleteMonth: (json['isDeleteMonth'] as num?)?.toInt(),
      linkList: (json['linkList'] as num?)?.toInt(),
      followList: (json['followList'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      isLike: (json['isLike'] as num?)?.toInt(),
      totalLikes: (json['totalLikes'] as num?)?.toInt(),
      totalComments: (json['totalComments'] as num?)?.toInt(),
      repostCount: (json['repostCount'] as num?)?.toInt() ?? 0,
      commentCount: (json['commentCount'] as num?)?.toInt() ?? 0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      isFollow: (json['isFollow'] as num?)?.toInt(),
      isFollowBusiness: (json['isFollowBusiness'] as num?)?.toInt() ?? 0,
      isLoading: json['isLoading'] as bool? ?? false,
      isLast: json['isLast'] as bool? ?? false,
      businessIsApprove: (json['businessIsApprove'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SocialsDataToJson(SocialsData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'repost': instance.repost?.toJson(),
      'userId': instance.userId,
      'businessId': instance.businessId,
      'repostId': instance.repostId,
      'userName': instance.userName,
      'businessName': instance.businessName,
      'userImage': instance.userImage,
      'businessImage': instance.businessImage,
      'trust': instance.trust,
      'image': instance.image,
      'video': instance.video?.map((e) => e.toJson()).toList(),
      'address': instance.address?.map((e) => e.toJson()).toList(),
      'physicalAddress': instance.physicalAddress,
      'location': instance.location?.toJson(),
      'visibility': instance.visibility,
      'isBlockPost': instance.isBlockPost,
      'isDelete': instance.isDelete,
      'isComment': instance.isComment,
      'isDeleteMonth': instance.isDeleteMonth,
      'linkList': instance.linkList,
      'followList': instance.followList,
      'createdAt': instance.createdAt,
      'isLike': instance.isLike,
      'totalLikes': instance.totalLikes,
      'totalComments': instance.totalComments,
      'repostCount': instance.repostCount,
      'commentCount': instance.commentCount,
      'viewCount': instance.viewCount,
      'distance': instance.distance,
      'title': instance.title,
      'description': instance.description,
      'isFollow': instance.isFollow,
      'isFollowBusiness': instance.isFollowBusiness,
      'isLoading': instance.isLoading,
      'isLast': instance.isLast,
      'businessIsApprove': instance.businessIsApprove,
    };

LikeUserData _$LikeUserDataFromJson(Map<String, dynamic> json) => LikeUserData(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      userImage: json['userImage'] as String?,
      postId: json['postId'] as String?,
      isFollow: (json['isFollow'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LikeUserDataToJson(LikeUserData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'postId': instance.postId,
      'isFollow': instance.isFollow,
    };

RepostSocialsData _$RepostSocialsDataFromJson(Map<String, dynamic> json) =>
    RepostSocialsData(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
      video: (json['video'] as List<dynamic>?)
          ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      repostAddress: (json['repostAddress'] as List<dynamic>?)
          ?.map((e) => SocialAddressData.fromJson(e as Map<String, dynamic>))
          .toList(),
      visibility: (json['visibility'] as num?)?.toInt(),
      repostCreatedAt: json['repostCreatedAt'] as String?,
      fullName: json['fullName'] as String?,
      userImage: json['userImage'] as String?,
      averageTrust: (json['averageTrust'] as num?)?.toDouble(),
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$RepostSocialsDataToJson(RepostSocialsData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'video': instance.video?.map((e) => e.toJson()).toList(),
      'repostAddress': instance.repostAddress?.map((e) => e.toJson()).toList(),
      'visibility': instance.visibility,
      'repostCreatedAt': instance.repostCreatedAt,
      'fullName': instance.fullName,
      'userImage': instance.userImage,
      'averageTrust': instance.averageTrust,
      'userId': instance.userId,
    };

SocialAddressData _$SocialAddressDataFromJson(Map<String, dynamic> json) =>
    SocialAddressData(
      name: json['name'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SocialAddressDataToJson(SocialAddressData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'physicalAddress': instance.physicalAddress,
      'location': instance.location?.toJson(),
    };

CommentData _$CommentDataFromJson(Map<String, dynamic> json) => CommentData(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      userImage: json['userImage'] as String?,
      postId: json['postId'] as String?,
      comment: json['comment'] as String?,
      isDeleteAdmin: (json['isDeleteAdmin'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      replyList: (json['replyList'] as List<dynamic>?)
              ?.map((e) => CommentData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      trust: (json['trust'] as num?)?.toDouble(),
      commentCount: (json['commentCount'] as num?)?.toInt(),
      isHighLight: json['isHighLight'] as bool?,
      commentLikeCount: (json['commentLikeCount'] as num?)?.toInt() ?? 0,
      isCommentLike: (json['isCommentLike'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CommentDataToJson(CommentData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'postId': instance.postId,
      'comment': instance.comment,
      'isDeleteAdmin': instance.isDeleteAdmin,
      'createdAt': instance.createdAt,
      'replyList': instance.replyList.map((e) => e.toJson()).toList(),
      'trust': instance.trust,
      'commentCount': instance.commentCount,
      'isHighLight': instance.isHighLight,
      'commentLikeCount': instance.commentLikeCount,
      'isCommentLike': instance.isCommentLike,
    };

FollowData _$FollowDataFromJson(Map<String, dynamic> json) => FollowData(
      id: json['_id'] as String?,
      toUser: json['toUser'] as String?,
      fromUser: json['fromUser'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      userImage: json['userImage'] as String?,
      userStatus: json['userStatus'] as String?,
      status: (json['status'] as num?)?.toInt(),
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      permission: json['permission'] == null
          ? null
          : PermissionData.fromJson(json['permission'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : TrackAddress.fromJson(json['address'] as Map<String, dynamic>),
      isLoginUser: json['isLoginUser'] as bool? ?? false,
      endorsed: (json['endorsed'] as num?)?.toInt() ?? 0,
      isRequestSent: json['isRequestSent'] as bool? ?? false,
      friendStatus: (json['friendStatus'] as num?)?.toInt() ?? 0,
      businessName: json['businessName'] as String? ?? '',
      type: json['type'] as String?,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FollowDataToJson(FollowData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'toUser': instance.toUser,
      'fromUser': instance.fromUser,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'type': instance.type,
      'userImage': instance.userImage,
      'userStatus': instance.userStatus,
      'status': instance.status,
      'contact': instance.contact,
      'isLoginUser': instance.isLoginUser,
      'permission': instance.permission?.toJson(),
      'address': instance.address?.toJson(),
      'isProfileComplete': instance.isProfileComplete,
      'endorsed': instance.endorsed,
      'isRequestSent': instance.isRequestSent,
      'friendStatus': instance.friendStatus,
      'businessName': instance.businessName,
    };

Notifications _$NotificationsFromJson(Map<String, dynamic> json) =>
    Notifications(
      notificationData: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationData.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NotificationsToJson(Notifications instance) =>
    <String, dynamic>{
      'data': instance.notificationData?.map((e) => e.toJson()).toList(),
      'count': instance.count,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      notificationId: json['notificationId'] as String?,
      userId: json['userId'] as String?,
      notification: json['notification'] == null
          ? null
          : Notification.fromJson(json['notification'] as Map<String, dynamic>),
      isRead: json['isRead'] as bool? ?? false,
      chatData: json['data'] == null
          ? null
          : DataObject.fromJson(json['data'] as Map<String, dynamic>),
      userInfo: json['userInfo'] == null
          ? null
          : UserInfo.fromJson(json['userInfo'] as Map<String, dynamic>),
      eventInfo: json['eventInfo'] == null
          ? null
          : EventInfo.fromJson(json['eventInfo'] as Map<String, dynamic>),
    )
      ..senderInfo = json['senderInfo'] == null
          ? null
          : SenderInfo.fromJson(json['senderInfo'] as Map<String, dynamic>)
      ..businessInfo = json['businessInfo'] == null
          ? null
          : BusinessInfo.fromJson(json['businessInfo'] as Map<String, dynamic>);

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'notificationId': instance.notificationId,
      'userId': instance.userId,
      'notification': instance.notification?.toJson(),
      'isRead': instance.isRead,
      'data': instance.chatData?.toJson(),
      'userInfo': instance.userInfo?.toJson(),
      'senderInfo': instance.senderInfo?.toJson(),
      'businessInfo': instance.businessInfo?.toJson(),
      'eventInfo': instance.eventInfo?.toJson(),
    };

NotificationObject _$NotificationObjectFromJson(Map<String, dynamic> json) =>
    NotificationObject(
      notificationId: json['notification_id'] as String?,
      userId: json['user_id'] as String?,
      notification: json['notification'] == null
          ? null
          : Notification.fromJson(json['notification'] as Map<String, dynamic>),
      isRead: json['is_read'] as bool?,
    );

Map<String, dynamic> _$NotificationObjectToJson(NotificationObject instance) =>
    <String, dynamic>{
      'notification_id': instance.notificationId,
      'user_id': instance.userId,
      'notification': instance.notification?.toJson(),
      'is_read': instance.isRead,
    };

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
      title: json['title'] as String?,
      body: json['body'] as String?,
    );

Map<String, dynamic> _$NotificationToJson(Notification instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
    };

DataObject _$DataObjectFromJson(Map<String, dynamic> json) => DataObject(
      employeeId: json['employee_id'] as String?,
      businessId: json['business_id'] as String?,
      senderId: json['senderId'] as String?,
      type: json['type'] as String?,
      stringify: json['stringify'] as String?,
      postId: json['postId'] as String?,
    )..eventId = json['eventId'] as String?;

Map<String, dynamic> _$DataObjectToJson(DataObject instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'business_id': instance.businessId,
      'senderId': instance.senderId,
      'type': instance.type,
      'stringify': instance.stringify,
      'postId': instance.postId,
      'eventId': instance.eventId,
    };

UserInfo _$UserInfoFromJson(Map<String, dynamic> json) => UserInfo(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$UserInfoToJson(UserInfo instance) => <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'image': instance.image,
      'createdAt': instance.createdAt,
    };

SenderInfo _$SenderInfoFromJson(Map<String, dynamic> json) => SenderInfo(
      userId: json['userId'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$SenderInfoToJson(SenderInfo instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'name': instance.name,
      'image': instance.image,
    };

BusinessInfo _$BusinessInfoFromJson(Map<String, dynamic> json) => BusinessInfo(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$BusinessInfoToJson(BusinessInfo instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'image': instance.image,
    };

EventInfo _$EventInfoFromJson(Map<String, dynamic> json) => EventInfo(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      video: json['video'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$EventInfoToJson(EventInfo instance) => <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'video': instance.video,
      'image': instance.image,
    };

NotificationCountData _$NotificationCountDataFromJson(
        Map<String, dynamic> json) =>
    NotificationCountData(
      id: json['_id'] as String?,
      count: (json['count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NotificationCountDataToJson(
        NotificationCountData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'count': instance.count,
    };

CountObject _$CountObjectFromJson(Map<String, dynamic> json) => CountObject(
      type: json['type'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$CountObjectToJson(CountObject instance) =>
    <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
    };

ReportSubjectData _$ReportSubjectDataFromJson(Map<String, dynamic> json) =>
    ReportSubjectData(
      id: json['_id'] as String,
      subject: json['subject'] as String,
      reportType: (json['reportType'] as num).toInt(),
    );

Map<String, dynamic> _$ReportSubjectDataToJson(ReportSubjectData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'subject': instance.subject,
      'reportType': instance.reportType,
    };
