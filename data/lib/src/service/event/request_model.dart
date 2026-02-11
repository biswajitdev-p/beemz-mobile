part of 'event_service.dart';

@JsonSerializable(fieldRename: FieldRename.none)
class CreateEventRequest {
  final String title;
  final String description;
  final String colorCode;
  final List<dynamic> image;
  final List<VideoResponse> video;
  final List<dynamic>? deleteImages;
  final List<VideoResponse>? deleteVideos;
  final int visibility;
  final String eventDate;
  final String startDateTime;
  final String endDateTime;
  final String eventUtcTime;
  final List<EventDateTimeData> eventDates;
  final String time;
  final List<SocialEventAddressData> address;
  final int noOfGuest;
  final int duration;
  final int isBusiness;
  final int isGuestShow;
  final int isTitle;
  final int isDescription;
  final int isEventDates;
  final int isAddress;
  final String? businessId;
  @JsonKey(name: "inviteUserId")
  final List<String>? inviteUserIdList;
  final int? isCheckIn;
  final String? rsvpDate;
  final int? visibilityPublic;
  final int? visibilityPrivate;

  const CreateEventRequest({
    required this.title,
    required this.description,
    required this.colorCode,
    this.startDateTime = "",
    this.endDateTime = "",
    this.eventUtcTime = "",
    this.image = const [],
    this.video = const [],
    this.eventDates = const [],
    this.visibility = 0,
    this.eventDate = "",
    this.time = "",
    this.address = const [],
    required this.noOfGuest,
    required this.duration,
    this.isBusiness = 0,
    this.isTitle = 0,
    this.isDescription = 0,
    this.isEventDates = 0,
    this.isAddress = 0,
    this.isGuestShow = 1,
    this.businessId,
    this.deleteImages,
    this.deleteVideos,
    this.inviteUserIdList,
    this.isCheckIn,
    this.rsvpDate,
    this.visibilityPublic=0,
    this.visibilityPrivate=0,
  });

  factory CreateEventRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateEventRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateEventRequestToJson(this);
}

@JsonSerializable()
class CancelReasonRequest {
  @JsonKey(name: 'isCancle')
  final int isCancle;
  @JsonKey(name: 'cancelledReason')
  final String reason;

  CancelReasonRequest({required this.isCancle, required this.reason});

  factory CancelReasonRequest.fromJson(Map<String, dynamic> json) =>
      _$CancelReasonRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CancelReasonRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none,includeIfNull: false)
class InvitationRequest {
  final String eventId;
  final String invitedUserId;
  final String? businessId;

  InvitationRequest({required this.eventId, required this.invitedUserId, this.businessId});

  factory InvitationRequest.fromJson(Map<String, dynamic> json) =>
      _$InvitationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$InvitationRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none,includeIfNull: false)
class AllInvitationRequest {
  final String eventId;
  final List<String> invitedUserId;
  final String? businessId;

  AllInvitationRequest({required this.eventId, required this.invitedUserId, this.businessId});

  factory AllInvitationRequest.fromJson(Map<String, dynamic> json) =>
      _$AllInvitationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AllInvitationRequestToJson(this);
}

@JsonSerializable()
class SocialEventAddressData {
  @JsonKey(name: 'physicalAddress')
  String? physicalAddress;
  LocationData? location;

  SocialEventAddressData({
    this.physicalAddress,
    this.location,
  });

  factory SocialEventAddressData.fromJson(Map<String, dynamic> json) =>
      _$SocialEventAddressDataFromJson(json);

  Map<String, dynamic> toJson() => _$SocialEventAddressDataToJson(this);
}


@JsonSerializable(fieldRename: FieldRename.none)
class AcceptAndRejectRequest {
  final int status;
  final String? rejectReason;

  const AcceptAndRejectRequest({
    required this.status,
    this.rejectReason,
  });

  factory AcceptAndRejectRequest.fromJson(Map<String, dynamic> json) =>
      _$AcceptAndRejectRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptAndRejectRequestToJson(this);

}
