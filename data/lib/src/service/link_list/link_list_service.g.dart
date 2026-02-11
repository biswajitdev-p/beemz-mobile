// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_list_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncContactData _$SyncContactDataFromJson(Map<String, dynamic> json) =>
    SyncContactData(
      contacts:
          (json['contacts'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$SyncContactDataToJson(SyncContactData instance) =>
    <String, dynamic>{
      'contacts': instance.contacts,
    };

SyncContactDataResponse _$SyncContactDataResponseFromJson(
        Map<String, dynamic> json) =>
    SyncContactDataResponse(
      userId: json['userId'] as String?,
      name: json['name'] as String,
      requestId: json['requestId'] as String?,
      image: json['image'] as String?,
      email: json['email'] as String? ?? "",
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      mobile: json['mobile'] as String? ?? "",
      employeeId: json['employeeId'] as String?,
      isLinked: (json['isLinked'] as num?)?.toInt() ?? 0,
      endorsed: (json['endorsed'] as num?)?.toInt() ?? 0,
      trackStatus: (json['trackStatus'] as num?)?.toInt() ?? -1,
      friendStatus: (json['friendStatus'] as num?)?.toInt() ?? -1,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt() ?? 0,
      isRegister: (json['isRegister'] as num?)?.toInt() ?? 0,
      isInviteUser: json['isInviteUser'] as bool? ?? false,
      isSelected: json['isSelected'] as bool? ?? false,
      isEmployee: (json['isEmployee'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SyncContactDataResponseToJson(
        SyncContactDataResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'requestId': instance.requestId,
      'mobile': instance.mobile,
      'name': instance.name,
      'image': instance.image,
      'email': instance.email,
      'employeeId': instance.employeeId,
      'endorsed': instance.endorsed,
      'trackStatus': instance.trackStatus,
      'friendStatus': instance.friendStatus,
      'isProfileComplete': instance.isProfileComplete,
      'isLinked': instance.isLinked,
      'isEmployee': instance.isEmployee,
      'isRegister': instance.isRegister,
      'isInviteUser': instance.isInviteUser,
      'isSelected': instance.isSelected,
      'permissions': instance.permissions?.toJson(),
    };

RequestDataResponse _$RequestDataResponseFromJson(Map<String, dynamic> json) =>
    RequestDataResponse(
      requestId: json['requestId'] as String?,
      id: json['id'] as String,
      name: json['name'] as String?,
      image: json['image'] as String?,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      userName: json['userName'] as String?,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RequestDataResponseToJson(
        RequestDataResponse instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'mobile': instance.mobile,
      'email': instance.email,
      'userName': instance.userName,
      'permissions': instance.permissions?.toJson(),
    };

PostContact _$PostContactFromJson(Map<String, dynamic> json) => PostContact(
      name: json['name'] as String?,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$PostContactToJson(PostContact instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('name', instance.name);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('email', instance.email);
  return val;
}

LinkedListResponse _$LinkedListResponseFromJson(Map<String, dynamic> json) =>
    LinkedListResponse(
      id: json['id'] as String,
      name: json['name'] as String?,
      image: json['image'] as String?,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      userStatus: json['userStatus'] as String?,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : TrackAddress.fromJson(json['address'] as Map<String, dynamic>),
      businessName: json['businessName'] as String?,
      businessId: json['businessId'] as String?,
      businessAddressId: json['businessAddressId'] as String?,
      businessLocation: json['businessLocation'] == null
          ? null
          : Location.fromJson(json['businessLocation'] as Map<String, dynamic>),
      businessImage: json['businessImage'] as String?,
      businessOwner: json['businessOwner'] as String?,
      requestId: json['requestId'] as String?,
      friendStatus: (json['friendStatus'] as num?)?.toInt() ?? 0,
      trackStatus: (json['trackStatus'] as num?)?.toInt() ?? -1,
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      endorsed: (json['endorsed'] as num?)?.toInt() ?? 0,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt() ?? 0,
      isUnLink: json['is_un_link'] as bool? ?? false,
      userName: json['userName'] as String?,
    );

Map<String, dynamic> _$LinkedListResponseToJson(LinkedListResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'mobile': instance.mobile,
      'email': instance.email,
      'userName': instance.userName,
      'userStatus': instance.userStatus,
      'permissions': instance.permissions?.toJson(),
      'businessName': instance.businessName,
      'businessImage': instance.businessImage,
      'businessOwner': instance.businessOwner,
      'businessAddressId': instance.businessAddressId,
      'businessLocation': instance.businessLocation?.toJson(),
      'businessId': instance.businessId,
      'requestId': instance.requestId,
      'friendStatus': instance.friendStatus,
      'trackStatus': instance.trackStatus,
      'contact': instance.contact,
      'endorsed': instance.endorsed,
      'isProfileComplete': instance.isProfileComplete,
      'is_un_link': instance.isUnLink,
      'address': instance.address?.toJson(),
    };

UnLinkUserData _$UnLinkUserDataFromJson(Map<String, dynamic> json) =>
    UnLinkUserData(
      userId: json['userId'] as String,
      businessId: json['businessId'] as String?,
    );

Map<String, dynamic> _$UnLinkUserDataToJson(UnLinkUserData instance) {
  final val = <String, dynamic>{
    'userId': instance.userId,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('businessId', instance.businessId);
  return val;
}

ContactImages _$ContactImagesFromJson(Map<String, dynamic> json) =>
    ContactImages(
      profilePic: json['profilePic'] as String?,
    );

Map<String, dynamic> _$ContactImagesToJson(ContactImages instance) =>
    <String, dynamic>{
      'profilePic': instance.profilePic,
    };

SyncContactRequest _$SyncContactRequestFromJson(Map<String, dynamic> json) =>
    SyncContactRequest(
      contacts: (json['contacts'] as List<dynamic>?)
              ?.map((e) => PostContact.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      emails: (json['emails'] as List<dynamic>?)
              ?.map((e) => PostContact.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      businessId: json['business_id'] as String?,
    );

Map<String, dynamic> _$SyncContactRequestToJson(SyncContactRequest instance) =>
    <String, dynamic>{
      'contacts': instance.contacts.map((e) => e.toJson()).toList(),
      'emails': instance.emails.map((e) => e.toJson()).toList(),
      'business_id': instance.businessId,
    };

PhoneContactData _$PhoneContactDataFromJson(Map<String, dynamic> json) =>
    PhoneContactData(
      apiContactList: (json['api_contact_list'] as List<dynamic>)
          .map((e) =>
              SyncContactDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      phoneContactList: (json['phone_contact_list'] as List<dynamic>)
          .map((e) => PostContact.fromJson(e as Map<String, dynamic>))
          .toList(),
      emailList: (json['email_list'] as List<dynamic>?)
              ?.map((e) => PostContact.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PhoneContactDataToJson(PhoneContactData instance) =>
    <String, dynamic>{
      'api_contact_list':
          instance.apiContactList.map((e) => e.toJson()).toList(),
      'phone_contact_list':
          instance.phoneContactList.map((e) => e.toJson()).toList(),
      'email_list': instance.emailList.map((e) => e.toJson()).toList(),
    };
