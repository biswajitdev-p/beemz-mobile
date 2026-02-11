// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserUpdateReq _$UserUpdateReqFromJson(Map<String, dynamic> json) =>
    UserUpdateReq(
      firstName: json['first_name'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$UserUpdateReqToJson(UserUpdateReq instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'image': instance.image,
    };

LocationUpdateReq _$LocationUpdateReqFromJson(Map<String, dynamic> json) =>
    LocationUpdateReq(
      country: json['country'] as String,
    );

Map<String, dynamic> _$LocationUpdateReqToJson(LocationUpdateReq instance) =>
    <String, dynamic>{
      'country': instance.country,
    };

AcceptRejectReq _$AcceptRejectReqFromJson(Map<String, dynamic> json) =>
    AcceptRejectReq(
      status: (json['status'] as num).toInt(),
    );

Map<String, dynamic> _$AcceptRejectReqToJson(AcceptRejectReq instance) =>
    <String, dynamic>{
      'status': instance.status,
    };

TraceUserRequest _$TraceUserRequestFromJson(Map<String, dynamic> json) =>
    TraceUserRequest(
      status: (json['requestedTrace'] as num).toInt(),
    );

Map<String, dynamic> _$TraceUserRequestToJson(TraceUserRequest instance) =>
    <String, dynamic>{
      'requestedTrace': instance.status,
    };

ActivityRequest _$ActivityRequestFromJson(Map<String, dynamic> json) =>
    ActivityRequest(
      available: (json['available'] as num).toInt(),
      reason: json['reason'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      businessBranch: json['businessBranch'] as String,
      designation: json['designation'] as String,
      authorized: (json['authorized'] as num).toInt(),
      workHours: WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      days: (json['workDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ActivityRequestToJson(ActivityRequest instance) =>
    <String, dynamic>{
      'available': instance.available,
      'reason': instance.reason,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'businessBranch': instance.businessBranch,
      'designation': instance.designation,
      'authorized': instance.authorized,
      'workHours': instance.workHours.toJson(),
      'workDays': instance.days,
    };

EventStatus _$EventStatusFromJson(Map<String, dynamic> json) => EventStatus(
      status: json['status'] as String,
    );

Map<String, dynamic> _$EventStatusToJson(EventStatus instance) =>
    <String, dynamic>{
      'status': instance.status,
    };

PostAddress _$PostAddressFromJson(Map<String, dynamic> json) => PostAddress(
      name: json['name'] as String,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$PostAddressToJson(PostAddress instance) =>
    <String, dynamic>{
      'name': instance.name,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
    };

SetBannerAndProfileRequest _$SetBannerAndProfileRequestFromJson(
        Map<String, dynamic> json) =>
    SetBannerAndProfileRequest(
      type: (json['type'] as num).toInt(),
      imageName: json['imageName'] as String,
    );

Map<String, dynamic> _$SetBannerAndProfileRequestToJson(
        SetBannerAndProfileRequest instance) =>
    <String, dynamic>{
      'type': instance.type,
      'imageName': instance.imageName,
    };

UserList _$UserListFromJson(Map<String, dynamic> json) => UserList(
      userId: json['user_id'] as String?,
      userImage: json['user_image'] as String?,
      fullName: json['full_name'] as String?,
      userName: json['user_name'] as String?,
      isInvitations: (json['is_invitations'] as num?)?.toInt() ?? -1,
      permission: json['permission'] == null
          ? null
          : PermissionData.fromJson(json['permission'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserListToJson(UserList instance) => <String, dynamic>{
      'user_id': instance.userId,
      'user_image': instance.userImage,
      'full_name': instance.fullName,
      'user_name': instance.userName,
      'is_invitations': instance.isInvitations,
      'permission': instance.permission?.toJson(),
    };
