// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateEventRequest _$CreateEventRequestFromJson(Map<String, dynamic> json) =>
    CreateEventRequest(
      title: json['title'] as String,
      description: json['description'] as String,
      colorCode: json['colorCode'] as String,
      startDateTime: json['startDateTime'] as String? ?? "",
      endDateTime: json['endDateTime'] as String? ?? "",
      eventUtcTime: json['eventUtcTime'] as String? ?? "",
      image: json['image'] as List<dynamic>? ?? const [],
      video: (json['video'] as List<dynamic>?)
              ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      eventDates: (json['eventDates'] as List<dynamic>?)
              ?.map(
                  (e) => EventDateTimeData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      visibility: (json['visibility'] as num?)?.toInt() ?? 0,
      eventDate: json['eventDate'] as String? ?? "",
      time: json['time'] as String? ?? "",
      address: (json['address'] as List<dynamic>?)
              ?.map((e) =>
                  SocialEventAddressData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      noOfGuest: (json['noOfGuest'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      isBusiness: (json['isBusiness'] as num?)?.toInt() ?? 0,
      isTitle: (json['isTitle'] as num?)?.toInt() ?? 0,
      isDescription: (json['isDescription'] as num?)?.toInt() ?? 0,
      isEventDates: (json['isEventDates'] as num?)?.toInt() ?? 0,
      isAddress: (json['isAddress'] as num?)?.toInt() ?? 0,
      isGuestShow: (json['isGuestShow'] as num?)?.toInt() ?? 1,
      businessId: json['businessId'] as String?,
      deleteImages: json['deleteImages'] as List<dynamic>?,
      deleteVideos: (json['deleteVideos'] as List<dynamic>?)
          ?.map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      inviteUserIdList: (json['inviteUserId'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isCheckIn: (json['isCheckIn'] as num?)?.toInt(),
      rsvpDate: json['rsvpDate'] as String?,
      visibilityPublic: (json['visibilityPublic'] as num?)?.toInt() ?? 0,
      visibilityPrivate: (json['visibilityPrivate'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CreateEventRequestToJson(CreateEventRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'colorCode': instance.colorCode,
      'image': instance.image,
      'video': instance.video.map((e) => e.toJson()).toList(),
      'deleteImages': instance.deleteImages,
      'deleteVideos': instance.deleteVideos?.map((e) => e.toJson()).toList(),
      'visibility': instance.visibility,
      'eventDate': instance.eventDate,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'eventUtcTime': instance.eventUtcTime,
      'eventDates': instance.eventDates.map((e) => e.toJson()).toList(),
      'time': instance.time,
      'address': instance.address.map((e) => e.toJson()).toList(),
      'noOfGuest': instance.noOfGuest,
      'duration': instance.duration,
      'isBusiness': instance.isBusiness,
      'isGuestShow': instance.isGuestShow,
      'isTitle': instance.isTitle,
      'isDescription': instance.isDescription,
      'isEventDates': instance.isEventDates,
      'isAddress': instance.isAddress,
      'businessId': instance.businessId,
      'inviteUserId': instance.inviteUserIdList,
      'isCheckIn': instance.isCheckIn,
      'rsvpDate': instance.rsvpDate,
      'visibilityPublic': instance.visibilityPublic,
      'visibilityPrivate': instance.visibilityPrivate,
    };

CancelReasonRequest _$CancelReasonRequestFromJson(Map<String, dynamic> json) =>
    CancelReasonRequest(
      isCancle: (json['isCancle'] as num).toInt(),
      reason: json['cancelledReason'] as String,
    );

Map<String, dynamic> _$CancelReasonRequestToJson(
        CancelReasonRequest instance) =>
    <String, dynamic>{
      'isCancle': instance.isCancle,
      'cancelledReason': instance.reason,
    };

InvitationRequest _$InvitationRequestFromJson(Map<String, dynamic> json) =>
    InvitationRequest(
      eventId: json['eventId'] as String,
      invitedUserId: json['invitedUserId'] as String,
      businessId: json['businessId'] as String?,
    );

Map<String, dynamic> _$InvitationRequestToJson(InvitationRequest instance) {
  final val = <String, dynamic>{
    'eventId': instance.eventId,
    'invitedUserId': instance.invitedUserId,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('businessId', instance.businessId);
  return val;
}

AllInvitationRequest _$AllInvitationRequestFromJson(
        Map<String, dynamic> json) =>
    AllInvitationRequest(
      eventId: json['eventId'] as String,
      invitedUserId: (json['invitedUserId'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      businessId: json['businessId'] as String?,
    );

Map<String, dynamic> _$AllInvitationRequestToJson(
    AllInvitationRequest instance) {
  final val = <String, dynamic>{
    'eventId': instance.eventId,
    'invitedUserId': instance.invitedUserId,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('businessId', instance.businessId);
  return val;
}

SocialEventAddressData _$SocialEventAddressDataFromJson(
        Map<String, dynamic> json) =>
    SocialEventAddressData(
      physicalAddress: json['physicalAddress'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SocialEventAddressDataToJson(
        SocialEventAddressData instance) =>
    <String, dynamic>{
      'physicalAddress': instance.physicalAddress,
      'location': instance.location?.toJson(),
    };

AcceptAndRejectRequest _$AcceptAndRejectRequestFromJson(
        Map<String, dynamic> json) =>
    AcceptAndRejectRequest(
      status: (json['status'] as num).toInt(),
      rejectReason: json['rejectReason'] as String?,
    );

Map<String, dynamic> _$AcceptAndRejectRequestToJson(
        AcceptAndRejectRequest instance) =>
    <String, dynamic>{
      'status': instance.status,
      'rejectReason': instance.rejectReason,
    };
