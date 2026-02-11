part of 'user_service.dart';

@JsonSerializable()
class UserUpdateReq {
  final String firstName;
  final String image;

  const UserUpdateReq({
    required this.firstName,
    required this.image,
  });

  factory UserUpdateReq.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateReqFromJson(json);

  Map<String, dynamic> toJson() => _$UserUpdateReqToJson(this);
}

@JsonSerializable()
class LocationUpdateReq {
  final String country;

  const LocationUpdateReq({
    required this.country,
  });

  factory LocationUpdateReq.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdateReqFromJson(json);

  Map<String, dynamic> toJson() => _$LocationUpdateReqToJson(this);
}

@JsonSerializable()
class AcceptRejectReq {
  final int status;

  AcceptRejectReq({required this.status});

  factory AcceptRejectReq.fromJson(Map<String, dynamic> json) =>
      _$AcceptRejectReqFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptRejectReqToJson(this);
}

@JsonSerializable()
class TraceUserRequest {
  @JsonKey(name: 'requestedTrace')
  final int status;

  TraceUserRequest({required this.status});

  factory TraceUserRequest.fromJson(Map<String, dynamic> json) =>
      _$TraceUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TraceUserRequestToJson(this);
}

@JsonSerializable()
class ActivityRequest {
  @JsonKey(name: 'available')
  final int available;
  @JsonKey(name: 'reason')
  final String reason;
  @JsonKey(name: 'startDate')
  final String startDate;
  @JsonKey(name: 'endDate')
  final String endDate;
  @JsonKey(name: 'businessBranch')
  final String businessBranch;
  final String designation;
  final int authorized;
  @JsonKey(name: 'workHours')
  final WorkHour workHours;
  @JsonKey(name: 'workDays')
  final List<String> days;

  ActivityRequest(
      {required this.available,
      required this.reason,
      required this.startDate,
      required this.endDate,
      required this.businessBranch,
      required this.designation,
      required this.authorized,
      required this.workHours,
      this.days = const []});

  factory ActivityRequest.fromJson(Map<String, dynamic> json) =>
      _$ActivityRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityRequestToJson(this);
}

@JsonSerializable()
class EventStatus {
  final String status;

  EventStatus({required this.status});

  factory EventStatus.fromJson(Map<String, dynamic> json) =>
      _$EventStatusFromJson(json);

  Map<String, dynamic> toJson() => _$EventStatusToJson(this);
}

@JsonSerializable()
class PostAddress {
  final String name;
  double longitude;
  double latitude;

  PostAddress({required this.name, this.latitude = 0, this.longitude = 0});

  factory PostAddress.fromJson(Map<String, dynamic> json) =>
      _$PostAddressFromJson(json);

  Map<String, dynamic> toJson() => _$PostAddressToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class SetBannerAndProfileRequest {
  final int type;
  final String imageName;

  const SetBannerAndProfileRequest({
    required this.type,
    required this.imageName,
  });

  factory SetBannerAndProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$SetBannerAndProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetBannerAndProfileRequestToJson(this);
}

@JsonSerializable()
class UserList {
  final String? userId;
  final String? userImage;
  final String? fullName;
  final String? userName;
  @JsonKey(defaultValue: -1)
  final int? isInvitations;
  final PermissionData? permission;

  UserList(
      {this.userId,
      this.userImage,
      this.fullName,
      this.userName,
      this.isInvitations,
      this.permission});

  factory UserList.fromJson(Map<String, dynamic> json) =>
      _$UserListFromJson(json);

  Map<String, dynamic> toJson() => _$UserListToJson(this);
}
