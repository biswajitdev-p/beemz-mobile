// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestLoginRequest _$GuestLoginRequestFromJson(Map<String, dynamic> json) =>
    GuestLoginRequest(
      device: (json['device'] as num).toInt(),
      deviceId: json['deviceId'] as String,
    );

Map<String, dynamic> _$GuestLoginRequestToJson(GuestLoginRequest instance) =>
    <String, dynamic>{
      'device': instance.device,
      'deviceId': instance.deviceId,
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      password: json['password'] as String,
      pushToken: json['pushToken'] as String,
      fullName: json['fullName'] as String?,
      userMobile: json['userMobile'] as String?,
      userEmail: json['userEmail'] as String?,
      device: (json['device'] as num).toInt(),
      username: json['userName'] as Map<String, dynamic>,
      terminateSession: json['terminateSession'] as bool,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) {
  final val = <String, dynamic>{
    'password': instance.password,
    'pushToken': instance.pushToken,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('fullName', instance.fullName);
  writeNotNull('userMobile', instance.userMobile);
  writeNotNull('userEmail', instance.userEmail);
  val['device'] = instance.device;
  val['userName'] = instance.username;
  val['terminateSession'] = instance.terminateSession;
  return val;
}

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      usertype: json['usertype'] as String?,
      userData: json['user'] == null
          ? null
          : UserData.fromJson(json['user'] as Map<String, dynamic>),
      isVerify: (json['isVerify'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      type: (json['type'] as num?)?.toInt(),
      session: json['session'] as bool? ?? false,
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'usertype': instance.usertype,
      'user': instance.userData?.toJson(),
      'isVerify': instance.isVerify,
      'status': instance.status,
      'type': instance.type,
      'session': instance.session,
    };

RememberData _$RememberDataFromJson(Map<String, dynamic> json) => RememberData(
      mobile: json['mobile'] as String?,
      countryCode: json['countryCode'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
    );

Map<String, dynamic> _$RememberDataToJson(RememberData instance) =>
    <String, dynamic>{
      'mobile': instance.mobile,
      'countryCode': instance.countryCode,
      'email': instance.email,
      'password': instance.password,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      displayName: json['displayName'] as String?,
      fullName: json['fullName'] as String?,
      id: json['_id'] as String?,
      businessId: json['businessId'] as String? ?? "",
      businessName: json['businessName'] as String?,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt(),
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      userType: json['userType'] as String?,
      bio: json['bio'] as String?,
      trust: (json['trust'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt() ?? 0,
      trustLevel: json['trustLevel'] as String?,
      selfieUpdateAt: json['selfieUpdateAt'] as String?,
      homeAddressDate: json['homeAddressDate'] as String?,
      tempAddressDate: json['tempAddressDate'] as String?,
      message: json['message'] as String?,
      userImage: json['userImage'] as String?,
      profilePic: json['profilePic'] as String?,
      idVerifySelfie: json['idVerifySelfie'] as String?,
      userStatus: json['userStatus'] as String?,
      userName: json['userName'] as String?,
      optionalMobile: json['optionalMobile'] == null
          ? null
          : OptionalMobileNumber.fromJson(
              json['optionalMobile'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : DocumentAddress.fromJson(json['address'] as Map<String, dynamic>),
      tempAddress: json['temporaryAddress'] == null
          ? null
          : DocumentAddress.fromJson(
              json['temporaryAddress'] as Map<String, dynamic>),
      document: json['document'] == null
          ? null
          : Document.fromJson(json['document'] as Map<String, dynamic>),
      reference: (json['reference'] as List<dynamic>?)
          ?.map((e) => ReferenceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      permissions: json['permissions'] == null
          ? null
          : Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
      parent: json['parent'] == null
          ? null
          : DocumentParentData.fromJson(json['parent'] as Map<String, dynamic>),
      trustDetails: json['trustDetails'] == null
          ? null
          : TrustDetails.fromJson(json['trustDetails'] as Map<String, dynamic>),
      isDeleted: (json['isDeleted'] as num?)?.toInt() ?? 0,
      documentUpdateCount: (json['documentUpdateCount'] as num?)?.toInt() ?? 0,
      bannerImage: json['bannerImage'] as String?,
      photos: (json['photos'] as List<dynamic>?)
          ?.map((e) => PhotosVideoData.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalEvent: (json['totalEvent'] as num?)?.toInt() ?? 0,
      totalPost: (json['totalPost'] as num?)?.toInt() ?? 0,
      totalLink: (json['totalLink'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'displayName': instance.displayName,
      'fullName': instance.fullName,
      '_id': instance.id,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'isProfileComplete': instance.isProfileComplete,
      'mobile': instance.mobile,
      'email': instance.email,
      'userType': instance.userType,
      'bio': instance.bio,
      'trust': instance.trust,
      'status': instance.status,
      'trustLevel': instance.trustLevel,
      'selfieUpdateAt': instance.selfieUpdateAt,
      'homeAddressDate': instance.homeAddressDate,
      'tempAddressDate': instance.tempAddressDate,
      'message': instance.message,
      'userImage': instance.userImage,
      'profilePic': instance.profilePic,
      'idVerifySelfie': instance.idVerifySelfie,
      'userStatus': instance.userStatus,
      'userName': instance.userName,
      'optionalMobile': instance.optionalMobile?.toJson(),
      'address': instance.address?.toJson(),
      'temporaryAddress': instance.tempAddress?.toJson(),
      'document': instance.document?.toJson(),
      'reference': instance.reference?.map((e) => e.toJson()).toList(),
      'permissions': instance.permissions?.toJson(),
      'parent': instance.parent?.toJson(),
      'trustDetails': instance.trustDetails?.toJson(),
      'isDeleted': instance.isDeleted,
      'documentUpdateCount': instance.documentUpdateCount,
      'bannerImage': instance.bannerImage,
      'photos': instance.photos?.map((e) => e.toJson()).toList(),
      'totalEvent': instance.totalEvent,
      'totalPost': instance.totalPost,
      'totalLink': instance.totalLink,
    };

PhotosVideoData _$PhotosVideoDataFromJson(Map<String, dynamic> json) =>
    PhotosVideoData(
      videoData: json['videoData'] == null
          ? null
          : VideoResponse.fromJson(json['videoData'] as Map<String, dynamic>),
      image: json['image'] as String? ?? "",
      video: json['video'] as String? ?? "",
      thumb: json['thumb'] as String? ?? "",
      permission: (json['permission'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PhotosVideoDataToJson(PhotosVideoData instance) =>
    <String, dynamic>{
      'image': instance.image,
      'video': instance.video,
      'thumb': instance.thumb,
      'videoData': instance.videoData?.toJson(),
      'permission': instance.permission,
    };

DeleteMultiPleImage _$DeleteMultiPleImageFromJson(Map<String, dynamic> json) =>
    DeleteMultiPleImage(
      imageName: json['imageName'] as String? ?? "",
      isImage: (json['isImage'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DeleteMultiPleImageToJson(
        DeleteMultiPleImage instance) =>
    <String, dynamic>{
      'imageName': instance.imageName,
      'isImage': instance.isImage,
    };

TrustDetails _$TrustDetailsFromJson(Map<String, dynamic> json) => TrustDetails(
      image: (json['image'] as num?)?.toInt(),
      id: (json['id'] as num?)?.toInt(),
      reference: (json['reference'] as num?)?.toInt(),
      address: (json['address'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrustDetailsToJson(TrustDetails instance) =>
    <String, dynamic>{
      'image': instance.image,
      'id': instance.id,
      'reference': instance.reference,
      'address': instance.address,
    };

GetTrustData _$GetTrustDataFromJson(Map<String, dynamic> json) => GetTrustData(
      trustDetails:
          TrustDetails.fromJson(json['trustDetails'] as Map<String, dynamic>),
      currentDate: json['curratDate'] as String?,
    );

Map<String, dynamic> _$GetTrustDataToJson(GetTrustData instance) =>
    <String, dynamic>{
      'trustDetails': instance.trustDetails.toJson(),
      'curratDate': instance.currentDate,
    };

UserAddress _$UserAddressFromJson(Map<String, dynamic> json) => UserAddress(
      name: json['name'] as String?,
    );

Map<String, dynamic> _$UserAddressToJson(UserAddress instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    RegisterRequest(
      username: json['userName'] as Map<String, dynamic>,
      fullName: json['fullName'] as String,
      password: json['password'] as String,
      confirmPassword: json['confirmPassword'] as String,
      device: (json['device'] as num).toInt(),
      terms: (json['terms'] as num).toInt(),
      pushToken: json['pushToken'] as String,
    );

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'userName': instance.username,
      'fullName': instance.fullName,
      'password': instance.password,
      'confirmPassword': instance.confirmPassword,
      'pushToken': instance.pushToken,
      'device': instance.device,
      'terms': instance.terms,
    };

ChangePasswordReq _$ChangePasswordReqFromJson(Map<String, dynamic> json) =>
    ChangePasswordReq(
      oldPassword: json['old_password'] as String,
      newPassword: json['new_password'] as String,
      confirmPassword: json['confirmPassword'] as String,
    );

Map<String, dynamic> _$ChangePasswordReqToJson(ChangePasswordReq instance) =>
    <String, dynamic>{
      'old_password': instance.oldPassword,
      'new_password': instance.newPassword,
      'confirmPassword': instance.confirmPassword,
    };

GetOtpReq _$GetOtpReqFromJson(Map<String, dynamic> json) => GetOtpReq(
      username: json['userName'] as Map<String, dynamic>,
      device: (json['device'] as num).toInt(),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$GetOtpReqToJson(GetOtpReq instance) => <String, dynamic>{
      'userName': instance.username,
      'device': instance.device,
      'reason': instance.reason,
    };

VerifyOtpReq _$VerifyOtpReqFromJson(Map<String, dynamic> json) => VerifyOtpReq(
      otp: json['otp'] as String?,
      username: json['userName'] as Map<String, dynamic>,
      device: (json['device'] as num).toInt(),
    );

Map<String, dynamic> _$VerifyOtpReqToJson(VerifyOtpReq instance) =>
    <String, dynamic>{
      'otp': instance.otp,
      'userName': instance.username,
      'device': instance.device,
    };

VerifyOtpResponse _$VerifyOtpResponseFromJson(Map<String, dynamic> json) =>
    VerifyOtpResponse(
      token: json['token'] as String?,
    );

Map<String, dynamic> _$VerifyOtpResponseToJson(VerifyOtpResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
    };

ForgotPasswordRequest _$ForgotPasswordRequestFromJson(
        Map<String, dynamic> json) =>
    ForgotPasswordRequest(
      token: json['token'] as String,
      password: json['password'] as String,
      confirmPassword: json['confirmPassword'] as String,
      device: (json['device'] as num).toInt(),
    );

Map<String, dynamic> _$ForgotPasswordRequestToJson(
        ForgotPasswordRequest instance) =>
    <String, dynamic>{
      'token': instance.token,
      'password': instance.password,
      'confirmPassword': instance.confirmPassword,
      'device': instance.device,
    };

UploadFileResponse _$UploadFileResponseFromJson(Map<String, dynamic> json) =>
    UploadFileResponse(
      message: json['message'] as String?,
      imageUrl: json['imageUrl'] as String?,
      imageName: json['imageName'] as String?,
    );

Map<String, dynamic> _$UploadFileResponseToJson(UploadFileResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'imageUrl': instance.imageUrl,
      'imageName': instance.imageName,
    };

FileResponse _$FileResponseFromJson(Map<String, dynamic> json) => FileResponse(
      file: json['file'] as String,
    );

Map<String, dynamic> _$FileResponseToJson(FileResponse instance) =>
    <String, dynamic>{
      'file': instance.file,
    };

VerifySelfieResponse _$VerifySelfieResponseFromJson(
        Map<String, dynamic> json) =>
    VerifySelfieResponse(
      message: json['message'] as String,
      verifySelfie: (json['verifySelfie'] as num).toInt(),
    );

Map<String, dynamic> _$VerifySelfieResponseToJson(
        VerifySelfieResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'verifySelfie': instance.verifySelfie,
    };

ImageResponse _$ImageResponseFromJson(Map<String, dynamic> json) =>
    ImageResponse(
      image: json['image'] as String,
    );

Map<String, dynamic> _$ImageResponseToJson(ImageResponse instance) =>
    <String, dynamic>{
      'image': instance.image,
    };

AudioResponse _$AudioResponseFromJson(Map<String, dynamic> json) =>
    AudioResponse(
      audio: json['audio'] as String,
    );

Map<String, dynamic> _$AudioResponseToJson(AudioResponse instance) =>
    <String, dynamic>{
      'audio': instance.audio,
    };

VideoResponse _$VideoResponseFromJson(Map<String, dynamic> json) =>
    VideoResponse(
      video: json['video'] as String,
      thumbnail: json['thumbnail'] as String,
    );

Map<String, dynamic> _$VideoResponseToJson(VideoResponse instance) =>
    <String, dynamic>{
      'video': instance.video,
      'thumbnail': instance.thumbnail,
    };

ImageData _$ImageDataFromJson(Map<String, dynamic> json) => ImageData(
      imageLocalPath: json['imageLocalPath'] as String,
      imageServerPath: json['imageServerPath'] as String?,
      chat: json['chat'] as String?,
    );

Map<String, dynamic> _$ImageDataToJson(ImageData instance) => <String, dynamic>{
      'imageLocalPath': instance.imageLocalPath,
      'imageServerPath': instance.imageServerPath,
      'chat': instance.chat,
    };

AudioData _$AudioDataFromJson(Map<String, dynamic> json) => AudioData(
      audioLocalPath: json['audioLocalPath'] as String,
      audioName: json['audioName'] as String,
      audioServerPath: json['audioServerPath'] as String?,
      duration: json['duration'] as String?,
      chat: json['chat'] as String?,
    );

Map<String, dynamic> _$AudioDataToJson(AudioData instance) => <String, dynamic>{
      'audioLocalPath': instance.audioLocalPath,
      'audioName': instance.audioName,
      'audioServerPath': instance.audioServerPath,
      'duration': instance.duration,
      'chat': instance.chat,
    };

VideoData _$VideoDataFromJson(Map<String, dynamic> json) => VideoData(
      videoLocalPath: json['videoLocalPath'] as String,
      videoLocalThumbnail: json['videoLocalThumbnail'] as String,
      videoResponse: json['videoResponse'] == null
          ? null
          : VideoResponse.fromJson(
              json['videoResponse'] as Map<String, dynamic>),
      chat: json['chat'] as String?,
    );

Map<String, dynamic> _$VideoDataToJson(VideoData instance) => <String, dynamic>{
      'videoLocalPath': instance.videoLocalPath,
      'videoLocalThumbnail': instance.videoLocalThumbnail,
      'videoResponse': instance.videoResponse?.toJson(),
      'chat': instance.chat,
    };

DocumentData _$DocumentDataFromJson(Map<String, dynamic> json) => DocumentData(
      docsLocalPath: json['docsLocalPath'] as String,
      docsName: json['docsName'] as String,
      serverDocsName: json['serverDocsName'] as String?,
      chat: json['chat'] as String?,
    );

Map<String, dynamic> _$DocumentDataToJson(DocumentData instance) =>
    <String, dynamic>{
      'docsLocalPath': instance.docsLocalPath,
      'docsName': instance.docsName,
      'serverDocsName': instance.serverDocsName,
      'chat': instance.chat,
    };

LocationPermissionRequest _$LocationPermissionRequestFromJson(
        Map<String, dynamic> json) =>
    LocationPermissionRequest(
      notShared: json['notShared'] as bool,
      withPublic: json['withPublic'] as bool,
      withLinkedContact: json['withLinkedContact'] as bool,
      whileUsingApp: json['whileUsingApp'] as bool,
    );

Map<String, dynamic> _$LocationPermissionRequestToJson(
        LocationPermissionRequest instance) =>
    <String, dynamic>{
      'whileUsingApp': instance.whileUsingApp,
      'withLinkedContact': instance.withLinkedContact,
      'withPublic': instance.withPublic,
      'notShared': instance.notShared,
    };

VisibilityReq _$VisibilityReqFromJson(Map<String, dynamic> json) =>
    VisibilityReq(
      picture: json['picture'] as bool,
      status: json['status'] as bool,
      post: json['post'] as bool,
      designation: json['designation'] as bool? ?? true,
      navigationLocation: json['enableNavigation'] as bool? ?? true,
    );

Map<String, dynamic> _$VisibilityReqToJson(VisibilityReq instance) =>
    <String, dynamic>{
      'picture': instance.picture,
      'status': instance.status,
      'post': instance.post,
      'designation': instance.designation,
      'enableNavigation': instance.navigationLocation,
    };

AcceptMessage _$AcceptMessageFromJson(Map<String, dynamic> json) =>
    AcceptMessage(
      public: json['public'] as bool,
      contact: json['contact'] as bool,
      marketing: json['marketing'] as bool,
      editMessage: json['editMessage'] as bool? ?? true,
      deleteMessage: json['deleteMessage'] as bool? ?? true,
    );

Map<String, dynamic> _$AcceptMessageToJson(AcceptMessage instance) =>
    <String, dynamic>{
      'public': instance.public,
      'contact': instance.contact,
      'marketing': instance.marketing,
      'editMessage': instance.editMessage,
      'deleteMessage': instance.deleteMessage,
    };

DesignationData _$DesignationDataFromJson(Map<String, dynamic> json) =>
    DesignationData(
      businessBranchId: json['businessBranchId'] as String?,
      showDesignationOn: (json['showDesignationOn'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$DesignationDataToJson(DesignationData instance) =>
    <String, dynamic>{
      'businessBranchId': instance.businessBranchId,
      'showDesignationOn': instance.showDesignationOn,
    };

Permissions _$PermissionsFromJson(Map<String, dynamic> json) => Permissions(
      location: LocationPermissionRequest.fromJson(
          json['location'] as Map<String, dynamic>),
      visibility:
          VisibilityReq.fromJson(json['visibility'] as Map<String, dynamic>),
      acceptMessage:
          AcceptMessage.fromJson(json['acceptMessage'] as Map<String, dynamic>),
      designation: json['designation'] == null
          ? null
          : DesignationData.fromJson(
              json['designation'] as Map<String, dynamic>),
      profilePic: (json['profilePic'] as num?)?.toInt() ?? 0,
      bannerImage: (json['bannerImage'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PermissionsToJson(Permissions instance) =>
    <String, dynamic>{
      'location': instance.location.toJson(),
      'visibility': instance.visibility.toJson(),
      'acceptMessage': instance.acceptMessage.toJson(),
      'designation': instance.designation?.toJson(),
      'profilePic': instance.profilePic,
      'bannerImage': instance.bannerImage,
    };

ProfileSettingRequest _$ProfileSettingRequestFromJson(
        Map<String, dynamic> json) =>
    ProfileSettingRequest(
      permissions:
          Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileSettingRequestToJson(
        ProfileSettingRequest instance) =>
    <String, dynamic>{
      'permissions': instance.permissions.toJson(),
    };

AverageRating _$AverageRatingFromJson(Map<String, dynamic> json) =>
    AverageRating(
      commentCount: (json['commentCount'] as num).toInt(),
      stars: (json['stars'] as num).toInt(),
    );

Map<String, dynamic> _$AverageRatingToJson(AverageRating instance) =>
    <String, dynamic>{
      'stars': instance.stars,
      'commentCount': instance.commentCount,
    };

TrustLevel _$TrustLevelFromJson(Map<String, dynamic> json) => TrustLevel(
      address: (json['address'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      image: (json['image'] as num).toInt(),
      reference: (json['reference'] as num).toInt(),
    );

Map<String, dynamic> _$TrustLevelToJson(TrustLevel instance) =>
    <String, dynamic>{
      'address': instance.address,
      'id': instance.id,
      'image': instance.image,
      'reference': instance.reference,
    };

ProfileSettingResponse _$ProfileSettingResponseFromJson(
        Map<String, dynamic> json) =>
    ProfileSettingResponse(
      permissions:
          Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
      sId: json['_id'] as String,
      averageRating:
          AverageRating.fromJson(json['averageRating'] as Map<String, dynamic>),
      device: (json['device'] as num).toInt(),
      isVerify: (json['isVerify'] as num).toInt(),
      isProfileComplete: json['isProfileComplete'] as bool,
      contacts: json['contacts'],
      userName: json['userName'] as String,
      email: json['email'] as String,
      lastLogin: json['lastLogin'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      reference: (json['reference'] as List<dynamic>)
          .map((e) => ReferenceRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      trustLevel:
          TrustLevel.fromJson(json['trustLevel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileSettingResponseToJson(
        ProfileSettingResponse instance) =>
    <String, dynamic>{
      'permissions': instance.permissions.toJson(),
      'averageRating': instance.averageRating.toJson(),
      '_id': instance.sId,
      'device': instance.device,
      'isVerify': instance.isVerify,
      'isProfileComplete': instance.isProfileComplete,
      'contacts': instance.contacts,
      'userName': instance.userName,
      'email': instance.email,
      'lastLogin': instance.lastLogin,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'trustLevel': instance.trustLevel.toJson(),
      'reference': instance.reference.map((e) => e.toJson()).toList(),
    };

ReferenceRequest _$ReferenceRequestFromJson(Map<String, dynamic> json) =>
    ReferenceRequest(
      name: json['name'] as String,
      email: json['email'] as String,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$ReferenceRequestToJson(ReferenceRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
    };

BusinessListModel _$BusinessListModelFromJson(Map<String, dynamic> json) =>
    BusinessListModel(
      name: json['name'] as String,
      image: json['image'] as String,
      id: json['_id'] as String,
      isSelected: json['is_selected'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessListModelToJson(BusinessListModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'image': instance.image,
      '_id': instance.id,
      'is_selected': instance.isSelected,
    };

ReferenceResponse _$ReferenceResponseFromJson(Map<String, dynamic> json) =>
    ReferenceResponse(
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      isEndorsed: (json['isEndorsed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ReferenceResponseToJson(ReferenceResponse instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'isEndorsed': instance.isEndorsed,
    };

ReferenceListRequest _$ReferenceListRequestFromJson(
        Map<String, dynamic> json) =>
    ReferenceListRequest(
      reference: (json['reference'] as List<dynamic>)
          .map((e) => ReferenceRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReferenceListRequestToJson(
        ReferenceListRequest instance) =>
    <String, dynamic>{
      'reference': instance.reference.map((e) => e.toJson()).toList(),
    };

MessageResponse _$MessageResponseFromJson(Map<String, dynamic> json) =>
    MessageResponse(
      message: json['message'] as String,
    );

Map<String, dynamic> _$MessageResponseToJson(MessageResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
    };

DocumentRequest _$DocumentRequestFromJson(Map<String, dynamic> json) =>
    DocumentRequest(
      document: Document.fromJson(json['document'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DocumentRequestToJson(DocumentRequest instance) =>
    <String, dynamic>{
      'document': instance.document.toJson(),
    };

DocumentAddress _$DocumentAddressFromJson(Map<String, dynamic> json) =>
    DocumentAddress(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      description: json['description'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      primaryAddress: json['primaryAddress'] as bool?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      iV: (json['iV'] as num?)?.toInt(),
      eventId: json['eventId'] as String?,
    );

Map<String, dynamic> _$DocumentAddressToJson(DocumentAddress instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('_id', instance.id);
  writeNotNull('userId', instance.userId);
  writeNotNull('businessId', instance.businessId);
  writeNotNull('businessName', instance.businessName);
  writeNotNull('businessLocationName', instance.businessLocationName);
  writeNotNull('physicalAddress', instance.physicalAddress);
  writeNotNull('name', instance.name);
  writeNotNull('image', instance.image);
  writeNotNull('location', instance.location?.toJson());
  writeNotNull('description', instance.description);
  writeNotNull('email', instance.email);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('primaryAddress', instance.primaryAddress);
  writeNotNull('createdAt', instance.createdAt);
  writeNotNull('updatedAt', instance.updatedAt);
  writeNotNull('latitude', instance.latitude);
  writeNotNull('longitude', instance.longitude);
  writeNotNull('iV', instance.iV);
  writeNotNull('eventId', instance.eventId);
  return val;
}

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };

GeoTag _$GeoTagFromJson(Map<String, dynamic> json) => GeoTag(
      name: json['name'] as String?,
      address: json['address'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GeoTagToJson(GeoTag instance) => <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
      'location': instance.location?.toJson(),
    };

GetIdOtpRequest _$GetIdOtpRequestFromJson(Map<String, dynamic> json) =>
    GetIdOtpRequest(
      username: json['userName'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$GetIdOtpRequestToJson(GetIdOtpRequest instance) =>
    <String, dynamic>{
      'userName': instance.username,
    };

ParentIdDataRequest _$ParentIdDataRequestFromJson(Map<String, dynamic> json) =>
    ParentIdDataRequest(
      parentUserId: json['parentUserId'] as String,
      dateOfBirth: json['dateOfBirth'] as String,
      gender: (json['gender'] as num).toInt(),
    );

Map<String, dynamic> _$ParentIdDataRequestToJson(
        ParentIdDataRequest instance) =>
    <String, dynamic>{
      'parentUserId': instance.parentUserId,
      'dateOfBirth': instance.dateOfBirth,
      'gender': instance.gender,
    };

DocumentParentData _$DocumentParentDataFromJson(Map<String, dynamic> json) =>
    DocumentParentData(
      id: json['_id'] as String?,
      userName: json['userName'] as String?,
      fullName: json['fullName'] as String?,
      profilePic: json['profilePic'] as String?,
      permissions: json['permissions'] == null
          ? null
          : Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      isProfileComplete: (json['isProfileComplete'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DocumentParentDataToJson(DocumentParentData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'profilePic': instance.profilePic,
      'isProfileComplete': instance.isProfileComplete,
      'email': instance.email,
      'mobile': instance.mobile,
      'permissions': instance.permissions?.toJson(),
    };

Document _$DocumentFromJson(Map<String, dynamic> json) => Document(
      idNumber: json['idNumber'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      image: json['image'] as String?,
      idVerifyImage: json['idVerifyImage'] as String?,
      docType: (json['docType'] as num?)?.toInt() ?? -1,
      gender: (json['gender'] as num?)?.toInt() ?? 0,
      isVerify: (json['isVerify'] as num?)?.toInt() ?? 0,
      dateOfBirth: json['dateOfBirth'] as String?,
      documentName: json['documentName'] as String?,
      docName: json['docName'] as String?,
      country: json['country'] as String?,
      parentId: json['parentId'] as String?,
      idVerifySelfie: json['idVerifySelfie'] as String?,
      homeAddress: json['homeAddress'] == null
          ? null
          : DocumentAddress.fromJson(
              json['homeAddress'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : DocumentAddress.fromJson(json['address'] as Map<String, dynamic>),
      countryCode: json['countryCode'] as String?,
      documentType: json['documentType'] as String?,
      secondaryNumber: json['secondaryNumber'] as String?,
    );

Map<String, dynamic> _$DocumentToJson(Document instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('idNumber', instance.idNumber);
  writeNotNull('registrationNumber', instance.registrationNumber);
  writeNotNull('image', instance.image);
  writeNotNull('idVerifyImage', instance.idVerifyImage);
  writeNotNull('idVerifySelfie', instance.idVerifySelfie);
  writeNotNull('secondaryNumber', instance.secondaryNumber);
  writeNotNull('countryCode', instance.countryCode);
  writeNotNull('documentType', instance.documentType);
  val['docType'] = instance.docType;
  val['gender'] = instance.gender;
  val['isVerify'] = instance.isVerify;
  writeNotNull('dateOfBirth', instance.dateOfBirth);
  writeNotNull('documentName', instance.documentName);
  writeNotNull('docName', instance.docName);
  writeNotNull('country', instance.country);
  writeNotNull('parentId', instance.parentId);
  writeNotNull('homeAddress', instance.homeAddress?.toJson());
  writeNotNull('address', instance.address?.toJson());
  return val;
}

OptionalMobileNumber _$OptionalMobileNumberFromJson(
        Map<String, dynamic> json) =>
    OptionalMobileNumber(
      secondary: json['secondary'] as String?,
      alternative: json['alternative'] as String?,
    );

Map<String, dynamic> _$OptionalMobileNumberToJson(
    OptionalMobileNumber instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('secondary', instance.secondary);
  writeNotNull('alternative', instance.alternative);
  return val;
}

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      physicalAddress: json['physicalAddress'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'physicalAddress': instance.physicalAddress,
      'businessLocationName': instance.businessLocationName,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

SaveOrCreateBusiness _$SaveOrCreateBusinessFromJson(
        Map<String, dynamic> json) =>
    SaveOrCreateBusiness(
      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),
      categoryId: json['categoryId'] as String?,
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      businessStatus: json['businessStatus'] as String?,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      image: json['image'] as String?,
      optionalMobile: json['optionalMobile'] == null
          ? null
          : OptionalMobileNumber.fromJson(
              json['optionalMobile'] as Map<String, dynamic>),
      alternative: json['alternative'] as String?,
      secondary: json['secondary'] as String?,
      designation: json['designation'] as String?,
      workHours: json['workHours'] == null
          ? null
          : WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      isTempClose: (json['isTempClose'] as num?)?.toInt() ?? 0,
      workingBusinessDays: (json['workingBusinessDays'] as List<dynamic>?)
              ?.map((e) =>
                  BusinessWorkingHours.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      openCloseBusiness: json['openCloseBusiness'] == null
          ? null
          : OpenCloseBusiness.fromJson(
              json['openCloseBusiness'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SaveOrCreateBusinessToJson(
    SaveOrCreateBusiness instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('name', instance.name);
  writeNotNull('image', instance.image);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('email', instance.email);
  writeNotNull('bio', instance.bio);
  writeNotNull('businessStatus', instance.businessStatus);
  writeNotNull('secondary', instance.secondary);
  writeNotNull('alternative', instance.alternative);
  writeNotNull('categoryId', instance.categoryId);
  writeNotNull('address', instance.address?.toJson());
  writeNotNull('designation', instance.designation);
  writeNotNull('workHours', instance.workHours?.toJson());
  writeNotNull('openCloseBusiness', instance.openCloseBusiness?.toJson());
  writeNotNull('optionalMobile', instance.optionalMobile?.toJson());
  val['workingBusinessDays'] =
      instance.workingBusinessDays.map((e) => e.toJson()).toList();
  val['isTempClose'] = instance.isTempClose;
  return val;
}

CompleteProfileRequest _$CompleteProfileRequestFromJson(
        Map<String, dynamic> json) =>
    CompleteProfileRequest(
      optionalMobile: OptionalMobileNumber.fromJson(
          json['optionalMobile'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : Address.fromJson(json['address'] as Map<String, dynamic>),
      bio: json['bio'] as String,
      userStatus: json['userStatus'] as String,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
    );

Map<String, dynamic> _$CompleteProfileRequestToJson(
    CompleteProfileRequest instance) {
  final val = <String, dynamic>{
    'optionalMobile': instance.optionalMobile.toJson(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('address', instance.address?.toJson());
  val['bio'] = instance.bio;
  val['userStatus'] = instance.userStatus;
  writeNotNull('mobile', instance.mobile);
  writeNotNull('email', instance.email);
  writeNotNull('userName', instance.userName);
  writeNotNull('fullName', instance.fullName);
  return val;
}

Addresses _$AddressesFromJson(Map<String, dynamic> json) => Addresses(
      lable: json['lable'] as String?,
      locationName: json['location_name'] as String?,
      locationDescription: json['location_description'] as String?,
      addressLine1: json['address_line1'] as String?,
      addressLine2: json['address_line2'] as String?,
      area: json['area'] as String?,
      direction: json['direction'] as String?,
      addressType: (json['address_type'] as num?)?.toInt(),
      latitude: (json['lattitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      sId: json['_id'] as String?,
      postCode: (json['post_code'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AddressesToJson(Addresses instance) => <String, dynamic>{
      'lable': instance.lable,
      'location_name': instance.locationName,
      'location_description': instance.locationDescription,
      'address_line1': instance.addressLine1,
      'address_line2': instance.addressLine2,
      'area': instance.area,
      'direction': instance.direction,
      'address_type': instance.addressType,
      'lattitude': instance.latitude,
      'longitude': instance.longitude,
      '_id': instance.sId,
      'post_code': instance.postCode,
    };

Advertisement _$AdvertisementFromJson(Map<String, dynamic> json) =>
    Advertisement(
      message: json['message'] as String?,
      video: json['video'] as String?,
      image: json['image'] as String?,
      audio: json['audio'] as String?,
    );

Map<String, dynamic> _$AdvertisementToJson(Advertisement instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('message', instance.message);
  writeNotNull('video', instance.video);
  writeNotNull('image', instance.image);
  writeNotNull('audio', instance.audio);
  return val;
}

BusinessData _$BusinessDataFromJson(Map<String, dynamic> json) => BusinessData(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      profilePic: json['profilePic'] as String?,
      bannerImage: json['bannerImage'] as String?,
      photos: (json['photos'] as List<dynamic>?)
              ?.map((e) => PhotosVideoData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workingBusinessDays: (json['workingBusinessDays'] as List<dynamic>?)
              ?.map((e) =>
                  BusinessWorkingHours.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isTempClose: (json['isTempClose'] as num?)?.toInt() ?? 0,
      businessCategory: json['businessCategory'] == null
          ? null
          : CategoryName.fromJson(
              json['businessCategory'] as Map<String, dynamic>),
      designation: json['designation'] as String?,
      workHours: json['workHours'] == null
          ? null
          : WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      image: json['image'] as String?,
      isProfileComplete: (json['isProfileComplete'] as num).toInt(),
      isMobileVerified: (json['isMobileVerified'] as num?)?.toInt() ?? 0,
      isEmailVerified: (json['isEmailVerified'] as num?)?.toInt() ?? 0,
      isDeleted: (json['isDeleted'] as num?)?.toInt() ?? 0,
      bio: json['bio'] as String?,
      optionalMobile: json['optionalMobile'] == null
          ? null
          : OptionalMobileNumber.fromJson(
              json['optionalMobile'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : DocumentAddress.fromJson(json['address'] as Map<String, dynamic>),
      document: json['document'] == null
          ? null
          : Document.fromJson(json['document'] as Map<String, dynamic>),
      businessStatus: json['businessStatus'] as String?,
      reference: (json['reference'] as List<dynamic>?)
          ?.map((e) => ReferenceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      permissions: json['permissions'] == null
          ? null
          : Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
      advertisement: json['advertisement'] == null
          ? null
          : Advertisement.fromJson(
              json['advertisement'] as Map<String, dynamic>),
      addressType: json['addressType'] as String?,
      addEmpLimit: (json['limit'] as num?)?.toInt() ?? 0,
      addEmpUsed: (json['used'] as num?)?.toInt() ?? 0,
      rejectReason: json['rejectReason'] as String?,
      isApprove: (json['isApprove'] as num?)?.toInt(),
      isDocsUpload: (json['isDocsUpload'] as num?)?.toInt() ?? 0,
      docsUploadStatus: (json['docsUploadStatus'] as num?)?.toInt() ?? -1,
      openCloseBusiness: json['openCloseBusiness'] == null
          ? null
          : OpenCloseBusiness.fromJson(
              json['openCloseBusiness'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessDataToJson(BusinessData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'profilePic': instance.profilePic,
      'bannerImage': instance.bannerImage,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
      'workingBusinessDays':
          instance.workingBusinessDays.map((e) => e.toJson()).toList(),
      'isTempClose': instance.isTempClose,
      'image': instance.image,
      'bio': instance.bio,
      'businessStatus': instance.businessStatus,
      'designation': instance.designation,
      'workHours': instance.workHours?.toJson(),
      'isProfileComplete': instance.isProfileComplete,
      'isMobileVerified': instance.isMobileVerified,
      'isEmailVerified': instance.isEmailVerified,
      'optionalMobile': instance.optionalMobile?.toJson(),
      'businessCategory': instance.businessCategory?.toJson(),
      'address': instance.address?.toJson(),
      'document': instance.document?.toJson(),
      'reference': instance.reference?.map((e) => e.toJson()).toList(),
      'permissions': instance.permissions?.toJson(),
      'advertisement': instance.advertisement?.toJson(),
      'isDeleted': instance.isDeleted,
      'limit': instance.addEmpLimit,
      'used': instance.addEmpUsed,
      'rejectReason': instance.rejectReason,
      'isApprove': instance.isApprove,
      'isDocsUpload': instance.isDocsUpload,
      'docsUploadStatus': instance.docsUploadStatus,
      'addressType': instance.addressType,
      'openCloseBusiness': instance.openCloseBusiness?.toJson(),
    };

AddBusinessAddress _$AddBusinessAddressFromJson(Map<String, dynamic> json) =>
    AddBusinessAddress(
      businessName: json['businessName'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      description: json['description'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      profileImage: json['image'] as String?,
    );

Map<String, dynamic> _$AddBusinessAddressToJson(AddBusinessAddress instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('businessName', instance.businessName);
  writeNotNull('businessLocationName', instance.businessLocationName);
  writeNotNull('physicalAddress', instance.physicalAddress);
  writeNotNull('longitude', instance.longitude);
  writeNotNull('latitude', instance.latitude);
  writeNotNull('description', instance.description);
  writeNotNull('email', instance.email);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('image', instance.profileImage);
  return val;
}

SearchParam _$SearchParamFromJson(Map<String, dynamic> json) => SearchParam(
      mobile: json['mobile'] as String?,
      businessName: json['businessName'] as String?,
      email: json['email'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
    );

Map<String, dynamic> _$SearchParamToJson(SearchParam instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('mobile', instance.mobile);
  writeNotNull('businessName', instance.businessName);
  writeNotNull('email', instance.email);
  writeNotNull('physicalAddress', instance.physicalAddress);
  return val;
}

BusinessAddress _$BusinessAddressFromJson(Map<String, dynamic> json) =>
    BusinessAddress(
      id: json['_id'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      userId: json['userId'] as String?,
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      isTempClose: (json['isTempClose'] as num?)?.toInt() ?? 0,
      workingBusinessDays: (json['workingBusinessDays'] as List<dynamic>?)
              ?.map((e) =>
                  BusinessWorkingHours.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      primaryAddress: json['primaryAddress'] as bool? ?? false,
      isExpanded: json['isExpanded'] as bool? ?? false,
      isAddressSelected: json['isAddressSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessAddressToJson(BusinessAddress instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('location', instance.location?.toJson());
  writeNotNull('_id', instance.id);
  writeNotNull('userId', instance.userId);
  writeNotNull('businessId', instance.businessId);
  writeNotNull('businessName', instance.businessName);
  writeNotNull('businessLocationName', instance.businessLocationName);
  writeNotNull('physicalAddress', instance.physicalAddress);
  writeNotNull('image', instance.image);
  writeNotNull('description', instance.description);
  writeNotNull('email', instance.email);
  writeNotNull('mobile', instance.mobile);
  val['workingBusinessDays'] =
      instance.workingBusinessDays.map((e) => e.toJson()).toList();
  val['isTempClose'] = instance.isTempClose;
  val['isExpanded'] = instance.isExpanded;
  val['primaryAddress'] = instance.primaryAddress;
  val['isAddressSelected'] = instance.isAddressSelected;
  return val;
}

UserReferenceRequest _$UserReferenceRequestFromJson(
        Map<String, dynamic> json) =>
    UserReferenceRequest(
      userId: json['userId'] as String?,
      requestId: json['requestId'] as String?,
      businessName: json['businessName'] as String?,
      mobile: json['mobile'] as String?,
      email: json['email'] as String?,
      image: json['image'] as String?,
      name: json['name'] as String?,
      userName: json['userName'] as String?,
      endorsedType: (json['endorsedType'] as num?)?.toInt(),
      endorsed: (json['endorsed'] as num?)?.toInt() ?? 0,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserReferenceRequestToJson(
        UserReferenceRequest instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'requestId': instance.requestId,
      'image': instance.image,
      'userName': instance.userName,
      'mobile': instance.mobile,
      'email': instance.email,
      'name': instance.name,
      'businessName': instance.businessName,
      'endorsedType': instance.endorsedType,
      'endorsed': instance.endorsed,
      'permissions': instance.permissions?.toJson(),
    };

CategoryName _$CategoryNameFromJson(Map<String, dynamic> json) => CategoryName(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$CategoryNameToJson(CategoryName instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'isSelected': instance.isSelected,
    };

MainCategory _$MainCategoryFromJson(Map<String, dynamic> json) => MainCategory(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      child: (json['child'] as List<dynamic>?)
          ?.map((e) => CategoryName.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MainCategoryToJson(MainCategory instance) =>
    <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
      'child': instance.child?.map((e) => e.toJson()).toList(),
    };

LocationDataReq _$LocationDataReqFromJson(Map<String, dynamic> json) =>
    LocationDataReq(
      lat: (json['lat'] as num).toDouble(),
      long: (json['long'] as num).toDouble(),
      range: (json['range'] as num).toDouble(),
      search: json['search'] as String,
      skipId: json['skipId'] as String?,
    );

Map<String, dynamic> _$LocationDataReqToJson(LocationDataReq instance) {
  final val = <String, dynamic>{
    'lat': instance.lat,
    'long': instance.long,
    'range': instance.range,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('skipId', instance.skipId);
  val['search'] = instance.search;
  return val;
}

ChatPermission _$ChatPermissionFromJson(Map<String, dynamic> json) =>
    ChatPermission(
      public: json['public'] as bool? ?? true,
      contact: json['contact'] as bool? ?? true,
      marketing: json['marketing'] as bool? ?? true,
    );

Map<String, dynamic> _$ChatPermissionToJson(ChatPermission instance) =>
    <String, dynamic>{
      'public': instance.public,
      'contact': instance.contact,
      'marketing': instance.marketing,
    };

VisibilityPermission _$VisibilityPermissionFromJson(
        Map<String, dynamic> json) =>
    VisibilityPermission(
      picture: json['picture'] as bool? ?? true,
      status: json['status'] as bool? ?? true,
      post: json['post'] as bool? ?? true,
      designation: json['designation'] as bool? ?? true,
      navigationLocation: json['enableNavigation'] as bool? ?? true,
    );

Map<String, dynamic> _$VisibilityPermissionToJson(
        VisibilityPermission instance) =>
    <String, dynamic>{
      'picture': instance.picture,
      'status': instance.status,
      'post': instance.post,
      'designation': instance.designation,
      'enableNavigation': instance.navigationLocation,
    };

LocPermission _$LocPermissionFromJson(Map<String, dynamic> json) =>
    LocPermission(
      whileUsingApp: json['whileUsingApp'] as bool? ?? false,
      withLinkedContact: json['withLinkedContact'] as bool? ?? false,
      withPublic: json['withPublic'] as bool? ?? true,
      notShared: json['notShared'] as bool? ?? false,
    );

Map<String, dynamic> _$LocPermissionToJson(LocPermission instance) =>
    <String, dynamic>{
      'whileUsingApp': instance.whileUsingApp,
      'withLinkedContact': instance.withLinkedContact,
      'withPublic': instance.withPublic,
      'notShared': instance.notShared,
    };

LocationBusinessData _$LocationBusinessDataFromJson(
        Map<String, dynamic> json) =>
    LocationBusinessData(
      businessId: json['businessId'] as String?,
      businessUserId: json['businessUserId'] as String,
      businessBio: json['businessBio'] as String?,
      businessName: json['businessName'] as String,
      physicalAddress: json['physicalAddress'] as String?,
      businessAddressId: json['addressId'] as String?,
      businessStatus: json['businessStatus'] as String?,
      category: json['category'] == null
          ? null
          : BusinessCategoryData.fromJson(
              json['category'] as Map<String, dynamic>),
      image: json['image'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      location: LocationData.fromJson(json['location'] as Map<String, dynamic>),
      distance: (json['distance'] as num).toDouble(),
      trustLevel: (json['trustLevel'] as num?)?.toDouble() ?? 0.0,
      status: (json['status'] as num?)?.toInt() ?? 0,
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      employees: json['employee'] == null
          ? null
          : LocationsEmployees.fromJson(
              json['employee'] as Map<String, dynamic>),
      selfAsContact: json['selfAsContact'] as bool? ?? false,
      chatPermission: json['chatPermission'] == null
          ? null
          : ChatPermission.fromJson(
              json['chatPermission'] as Map<String, dynamic>),
      visibility: json['visibility'] == null
          ? null
          : VisibilityPermission.fromJson(
              json['visibility'] as Map<String, dynamic>),
      locationPermission: json['locationPermission'] == null
          ? null
          : LocPermission.fromJson(
              json['locationPermission'] as Map<String, dynamic>),
      openCloseBusiness: json['openCloseBusiness'] == null
          ? null
          : OpenCloseBusiness.fromJson(
              json['openCloseBusiness'] as Map<String, dynamic>),
      businessIsApprove: (json['businessIsApprove'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LocationBusinessDataToJson(
        LocationBusinessData instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'addressId': instance.businessAddressId,
      'businessBio': instance.businessBio,
      'businessUserId': instance.businessUserId,
      'businessName': instance.businessName,
      'physicalAddress': instance.physicalAddress,
      'businessStatus': instance.businessStatus,
      'image': instance.image,
      'email': instance.email,
      'mobile': instance.mobile,
      'location': instance.location.toJson(),
      'distance': instance.distance,
      'trustLevel': instance.trustLevel,
      'status': instance.status,
      'category': instance.category?.toJson(),
      'contact': instance.contact,
      'selfAsContact': instance.selfAsContact,
      'chatPermission': instance.chatPermission?.toJson(),
      'visibility': instance.visibility?.toJson(),
      'locationPermission': instance.locationPermission?.toJson(),
      'employee': instance.employees?.toJson(),
      'openCloseBusiness': instance.openCloseBusiness?.toJson(),
      'businessIsApprove': instance.businessIsApprove,
    };

BusinessCategoryData _$BusinessCategoryDataFromJson(
        Map<String, dynamic> json) =>
    BusinessCategoryData(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      isSelected: json['is_selected'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessCategoryDataToJson(
        BusinessCategoryData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'is_selected': instance.isSelected,
    };

BusinessSubjectCategoryData _$BusinessSubjectCategoryDataFromJson(
        Map<String, dynamic> json) =>
    BusinessSubjectCategoryData(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      isSelected: json['is_selected'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessSubjectCategoryDataToJson(
        BusinessSubjectCategoryData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'is_selected': instance.isSelected,
    };

LocationUserData _$LocationUserDataFromJson(Map<String, dynamic> json) =>
    LocationUserData(
      userId: json['userId'] as String,
      address: json['address'] as String?,
      location: LocationData.fromJson(json['location'] as Map<String, dynamic>),
      profilePic: json['profilePic'] as String?,
      userStatus: json['userStatus'] as String?,
      fullName: json['fullName'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      distance: (json['distance'] as num).toDouble(),
      status: (json['status'] as num?)?.toInt() ?? 0,
      trustLevel: (json['trustLevel'] as num?)?.toDouble() ?? 0.0,
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      online: json['online'] as bool? ?? false,
      selfAsContact: json['self_as_contact'] as bool? ?? false,
      chatPermission: json['chatPermission'] == null
          ? null
          : ChatPermission.fromJson(
              json['chatPermission'] as Map<String, dynamic>),
      visibility: json['visibility'] == null
          ? null
          : VisibilityPermission.fromJson(
              json['visibility'] as Map<String, dynamic>),
      employees: json['employee'] == null
          ? null
          : LocationsEmployees.fromJson(
              json['employee'] as Map<String, dynamic>),
      locationPermission: json['locationPermission'] == null
          ? null
          : LocPermission.fromJson(
              json['locationPermission'] as Map<String, dynamic>),
      designation: json['designation'] == null
          ? null
          : DesignationData.fromJson(
              json['designation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocationUserDataToJson(LocationUserData instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'address': instance.address,
      'location': instance.location.toJson(),
      'profilePic': instance.profilePic,
      'userStatus': instance.userStatus,
      'fullName': instance.fullName,
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'distance': instance.distance,
      'status': instance.status,
      'trustLevel': instance.trustLevel,
      'contact': instance.contact,
      'online': instance.online,
      'employee': instance.employees?.toJson(),
      'chatPermission': instance.chatPermission?.toJson(),
      'visibility': instance.visibility?.toJson(),
      'locationPermission': instance.locationPermission?.toJson(),
      'designation': instance.designation?.toJson(),
      'self_as_contact': instance.selfAsContact,
    };

LocationsEmployees _$LocationsEmployeesFromJson(Map<String, dynamic> json) =>
    LocationsEmployees(
      businessId: json['businessId'] as String?,
      categoryId: json['categoryId'] as String?,
      businessName: json['businessName'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      businessLocation: json['businessLocation'] == null
          ? null
          : LocationData.fromJson(
              json['businessLocation'] as Map<String, dynamic>),
      designation: json['designation'] as String?,
      workHour: json['workHours'] == null
          ? null
          : WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      workDays: (json['workDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$LocationsEmployeesToJson(LocationsEmployees instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'categoryId': instance.categoryId,
      'businessName': instance.businessName,
      'businessLocationName': instance.businessLocationName,
      'businessLocation': instance.businessLocation?.toJson(),
      'designation': instance.designation,
      'workHours': instance.workHour?.toJson(),
      'workDays': instance.workDays,
    };

LocationData _$LocationDataFromJson(Map<String, dynamic> json) => LocationData(
      type: json['type'] as String? ?? "",
      coordinates: (json['coordinates'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$LocationDataToJson(LocationData instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };

EmployeeHomeData _$EmployeeHomeDataFromJson(Map<String, dynamic> json) =>
    EmployeeHomeData(
      userId: json['userId'] as String,
      userName: json['userName'] as String?,
      fullName: json['fullName'] as String?,
      image: json['image'] as String?,
      creator: (json['creator'] as num?)?.toInt() ?? 0,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      permission: json['permission'] == null
          ? null
          : PermissionData.fromJson(json['permission'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmployeeHomeDataToJson(EmployeeHomeData instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'image': instance.image,
      'creator': instance.creator,
      'location': instance.location?.toJson(),
      'permission': instance.permission?.toJson(),
    };

UserSuggestionModel _$UserSuggestionModelFromJson(Map<String, dynamic> json) =>
    UserSuggestionModel(
      name: json['name'] as String?,
      fullName: json['fullName'] as String?,
      id: json['_id'] as String?,
      profilePic: json['profilePic'] as String?,
      employeeStatus: (json['employeeStatus'] as num?)?.toInt() ?? 0,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserSuggestionModelToJson(
        UserSuggestionModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'fullName': instance.fullName,
      'name': instance.name,
      'profilePic': instance.profilePic,
      'employeeStatus': instance.employeeStatus,
      'permissions': instance.permissions?.toJson(),
    };

OtherBusinessDataResponse _$OtherBusinessDataResponseFromJson(
        Map<String, dynamic> json) =>
    OtherBusinessDataResponse(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String?,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      image: json['image'] as String?,
      userStatus: json['userStatus'] as String?,
      bio: json['bio'] as String?,
      businessStatus: json['businessStatus'] as String?,
      categoryId: json['categoryId'] as String?,
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      address: json['address'] == null
          ? null
          : DocumentAddress.fromJson(json['address'] as Map<String, dynamic>),
      openCloseBusiness: json['openCloseBusiness'] == null
          ? null
          : OpenCloseBusiness.fromJson(
              json['openCloseBusiness'] as Map<String, dynamic>),
      friendStatus: (json['friendStatus'] as num?)?.toInt() ?? 0,
      linkedUserCount: (json['linkedUserCount'] as num?)?.toInt() ?? 0,
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      bannerImage: json['bannerImage'] as String? ?? "",
      photos: (json['photos'] as List<dynamic>?)
              ?.map((e) => PhotosVideoData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workingBusinessDays: (json['workingBusinessDays'] as List<dynamic>?)
              ?.map((e) =>
                  BusinessWorkingHours.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      followerBusinessCount:
          (json['followerBusinessCount'] as num?)?.toInt() ?? 0,
      isFollowBusiness: (json['isFollowBusiness'] as num?)?.toInt() ?? 0,
      isFollowBusinesss:
          json['isFollowBusinesss'] as List<dynamic>? ?? const [],
      isFollow: (json['isFollow'] as num?)?.toInt() ?? 0,
      isTempClose: (json['isTempClose'] as num?)?.toInt() ?? 0,
      businessIsApprove: (json['businessIsApprove'] as num?)?.toInt(),
      docsUploadStatus: (json['docsUploadStatus'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$OtherBusinessDataResponseToJson(
        OtherBusinessDataResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'image': instance.image,
      'bio': instance.bio,
      'userStatus': instance.userStatus,
      'businessStatus': instance.businessStatus,
      'categoryId': instance.categoryId,
      'friendStatus': instance.friendStatus,
      'linkedUserCount': instance.linkedUserCount,
      'contact': instance.contact,
      'address': instance.address?.toJson(),
      'permissions': instance.permissions?.toJson(),
      'location': instance.location?.toJson(),
      'bannerImage': instance.bannerImage,
      'photos': instance.photos?.map((e) => e.toJson()).toList(),
      'followerBusinessCount': instance.followerBusinessCount,
      'isFollowBusiness': instance.isFollowBusiness,
      'isFollowBusinesss': instance.isFollowBusinesss,
      'docsUploadStatus': instance.docsUploadStatus,
      'isFollow': instance.isFollow,
      'openCloseBusiness': instance.openCloseBusiness?.toJson(),
      'workingBusinessDays':
          instance.workingBusinessDays.map((e) => e.toJson()).toList(),
      'isTempClose': instance.isTempClose,
      'businessIsApprove': instance.businessIsApprove,
    };

PermissionData _$PermissionDataFromJson(Map<String, dynamic> json) =>
    PermissionData(
      location:
          LocPermission.fromJson(json['location'] as Map<String, dynamic>),
      visibility: VisibilityPermission.fromJson(
          json['visibility'] as Map<String, dynamic>),
      acceptMessage: ChatPermission.fromJson(
          json['acceptMessage'] as Map<String, dynamic>),
      designation: json['designation'] == null
          ? null
          : DesignationData.fromJson(
              json['designation'] as Map<String, dynamic>),
      profilePicturePermission: (json['profilePicture'] as num?)?.toInt() ?? 0,
      bannerImgPermission: (json['bannerImg'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PermissionDataToJson(PermissionData instance) =>
    <String, dynamic>{
      'location': instance.location.toJson(),
      'visibility': instance.visibility.toJson(),
      'acceptMessage': instance.acceptMessage.toJson(),
      'designation': instance.designation?.toJson(),
      'profilePicture': instance.profilePicturePermission,
      'bannerImg': instance.bannerImgPermission,
    };

OtherUserDataResponse _$OtherUserDataResponseFromJson(
        Map<String, dynamic> json) =>
    OtherUserDataResponse(
      userId: json['userId'] as String? ?? '',
      chatPermission: ChatPermission.fromJson(
          json['chatPermission'] as Map<String, dynamic>),
      visibility: VisibilityPermission.fromJson(
          json['visibility'] as Map<String, dynamic>),
      locationPermission: LocPermission.fromJson(
          json['locationPermission'] as Map<String, dynamic>),
      employee: json['employee'] == null
          ? null
          : LocationsEmployees.fromJson(
              json['employee'] as Map<String, dynamic>),
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      designation: json['designation'] == null
          ? null
          : DesignationData.fromJson(
              json['designation'] as Map<String, dynamic>),
      name: json['name'] as String?,
      fullName: json['fullName'] as String?,
      profilePic: json['profilePic'] as String?,
      bio: json['bio'] as String?,
      userStatus: json['userStatus'] as String?,
      trust: (json['trust'] as num?)?.toDouble() ?? 0,
      linkedUserCount: (json['linkedUserCount'] as num?)?.toInt() ?? 0,
      linkedBusinessCount: (json['linkedBusinessCount'] as num?)?.toInt() ?? 0,
      profilePicturePermission: (json['profilePicture'] as num?)?.toInt() ?? 0,
      bannerImgPermission: (json['bannerImg'] as num?)?.toInt() ?? 0,
      friendStatus: (json['friendStatus'] as num?)?.toInt() ?? 0,
      postCount: (json['postCount'] as num?)?.toInt() ?? 0,
      eventsCount: (json['eventsCount'] as num?)?.toInt() ?? 0,
      contact: (json['contact'] as num?)?.toInt() ?? 0,
      address: json['address'] as String?,
      bannerImage: json['bannerImage'] as String? ?? "",
      photos: (json['photos'] as List<dynamic>?)
              ?.map((e) => PhotosVideoData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      followers: (json['followerUserCount'] as num?)?.toInt() ?? 0,
      following: (json['followingUserCount'] as num?)?.toInt() ?? 0,
      isFollowBusiness: (json['isFollowBusiness'] as num?)?.toInt() ?? 0,
      docsUploadStatus: (json['isFollowBusinesss'] as num?)?.toInt() ?? 0,
      isFollowBusinesss: json['docsUploadStatus'] as List<dynamic>? ?? const [],
      isFollow: (json['isFollow'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OtherUserDataResponseToJson(
        OtherUserDataResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'name': instance.name,
      'fullName': instance.fullName,
      'profilePic': instance.profilePic,
      'bio': instance.bio,
      'userStatus': instance.userStatus,
      'trust': instance.trust,
      'linkedUserCount': instance.linkedUserCount,
      'linkedBusinessCount': instance.linkedBusinessCount,
      'friendStatus': instance.friendStatus,
      'postCount': instance.postCount,
      'eventsCount': instance.eventsCount,
      'contact': instance.contact,
      'address': instance.address,
      'employee': instance.employee?.toJson(),
      'chatPermission': instance.chatPermission.toJson(),
      'visibility': instance.visibility.toJson(),
      'locationPermission': instance.locationPermission.toJson(),
      'location': instance.location?.toJson(),
      'designation': instance.designation?.toJson(),
      'bannerImage': instance.bannerImage,
      'photos': instance.photos?.map((e) => e.toJson()).toList(),
      'followerUserCount': instance.followers,
      'followingUserCount': instance.following,
      'isFollowBusiness': instance.isFollowBusiness,
      'isFollowBusinesss': instance.docsUploadStatus,
      'docsUploadStatus': instance.isFollowBusinesss,
      'isFollow': instance.isFollow,
      'profilePicture': instance.profilePicturePermission,
      'bannerImg': instance.bannerImgPermission,
    };

AddEmployeeRequest _$AddEmployeeRequestFromJson(Map<String, dynamic> json) =>
    AddEmployeeRequest(
      designation: json['designation'] as String,
      employeeId: json['employeeId'] as String,
      businessBranch: json['businessBranch'] as String,
      workHours: WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      workDays: (json['workDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AddEmployeeRequestToJson(AddEmployeeRequest instance) =>
    <String, dynamic>{
      'designation': instance.designation,
      'employeeId': instance.employeeId,
      'businessBranch': instance.businessBranch,
      'workHours': instance.workHours.toJson(),
      'workDays': instance.workDays,
    };

WorkHour _$WorkHourFromJson(Map<String, dynamic> json) => WorkHour(
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
    );

Map<String, dynamic> _$WorkHourToJson(WorkHour instance) => <String, dynamic>{
      'startTime': instance.startTime,
      'endTime': instance.endTime,
    };

OpenCloseBusiness _$OpenCloseBusinessFromJson(Map<String, dynamic> json) =>
    OpenCloseBusiness(
      openTime: json['openTime'] as String?,
      closeTime: json['closeTime'] as String?,
    );

Map<String, dynamic> _$OpenCloseBusinessToJson(OpenCloseBusiness instance) =>
    <String, dynamic>{
      'closeTime': instance.closeTime,
      'openTime': instance.openTime,
    };

AddEmployeeResponse _$AddEmployeeResponseFromJson(Map<String, dynamic> json) =>
    AddEmployeeResponse(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      businessId: json['businessId'] as String?,
      image: json['image'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      employeeId: json['employeeId'] as String?,
      designation: json['designation'] as String?,
      workHours: json['workHours'] == null
          ? null
          : WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      workDays: (json['workDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rejectReason: json['rejectReason'] as String?,
      businessBranch: json['businessBranch'] as String?,
      businessName: json['businessName'] as String?,
      businessLocationName: json['businessLocationName'] as String?,
      unavailableRequest: json['unavailableRequest'] == null
          ? null
          : UnavailableRequestData.fromJson(
              json['unavailableRequest'] as Map<String, dynamic>),
      trustLevel: (json['trustLevel'] as num?)?.toDouble() ?? 0,
      authorized: (json['authorized'] as num?)?.toInt() ?? 0,
      available: (json['available'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt() ?? 0,
      creator: (json['creator'] as num?)?.toInt() ?? 0,
      isFromEmployee: json['isFromEmployee'] as bool? ?? false,
      isSelect: json['isSelect'] as bool? ?? false,
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddEmployeeResponseToJson(
        AddEmployeeResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'businessId': instance.businessId,
      'image': instance.image,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'employeeId': instance.employeeId,
      'designation': instance.designation,
      'workHours': instance.workHours?.toJson(),
      'workDays': instance.workDays,
      'trustLevel': instance.trustLevel,
      'rejectReason': instance.rejectReason,
      'businessBranch': instance.businessBranch,
      'businessName': instance.businessName,
      'businessLocationName': instance.businessLocationName,
      'unavailableRequest': instance.unavailableRequest?.toJson(),
      'isFromEmployee': instance.isFromEmployee,
      'isSelect': instance.isSelect,
      'authorized': instance.authorized,
      'available': instance.available,
      'status': instance.status,
      'permissions': instance.permissions?.toJson(),
      'creator': instance.creator,
    };

UnavailableRequestData _$UnavailableRequestDataFromJson(
        Map<String, dynamic> json) =>
    UnavailableRequestData(
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      reason: json['reason'] as String?,
      requestStatus: (json['requestStatus'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UnavailableRequestDataToJson(
        UnavailableRequestData instance) =>
    <String, dynamic>{
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'reason': instance.reason,
      'requestStatus': instance.requestStatus,
    };

LocationInterval _$LocationIntervalFromJson(Map<String, dynamic> json) =>
    LocationInterval(
      longitude: (json['longitude'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
    );

Map<String, dynamic> _$LocationIntervalToJson(LocationInterval instance) =>
    <String, dynamic>{
      'longitude': instance.longitude,
      'latitude': instance.latitude,
    };

LocationIntervalRequest _$LocationIntervalRequestFromJson(
        Map<String, dynamic> json) =>
    LocationIntervalRequest(
      location: json['location'] == null
          ? null
          : LocationInterval.fromJson(json['location'] as Map<String, dynamic>),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$LocationIntervalRequestToJson(
        LocationIntervalRequest instance) =>
    <String, dynamic>{
      'location': instance.location?.toJson(),
      'address': instance.address,
    };

BusinessListData _$BusinessListDataFromJson(Map<String, dynamic> json) =>
    BusinessListData(
      businessListModel: (json['business_list_model'] as List<dynamic>)
          .map((e) => BusinessListModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BusinessListDataToJson(BusinessListData instance) =>
    <String, dynamic>{
      'business_list_model':
          instance.businessListModel.map((e) => e.toJson()).toList(),
    };

InactiveRequest _$InactiveRequestFromJson(Map<String, dynamic> json) =>
    InactiveRequest(
      status: (json['status'] as num).toInt(),
      endDate: json['endDate'] as String?,
    );

Map<String, dynamic> _$InactiveRequestToJson(InactiveRequest instance) {
  final val = <String, dynamic>{
    'status': instance.status,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('endDate', instance.endDate);
  return val;
}

HomeAddressRequest _$HomeAddressRequestFromJson(Map<String, dynamic> json) =>
    HomeAddressRequest(
      address:
          HomeAddressData.fromJson(json['address'] as Map<String, dynamic>),
      temporaryAddress: json['temporaryAddress'] == null
          ? null
          : HomeAddressData.fromJson(
              json['temporaryAddress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HomeAddressRequestToJson(HomeAddressRequest instance) {
  final val = <String, dynamic>{
    'address': instance.address.toJson(),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('temporaryAddress', instance.temporaryAddress?.toJson());
  return val;
}

HomeAddressData _$HomeAddressDataFromJson(Map<String, dynamic> json) =>
    HomeAddressData(
      name: json['name'] as String,
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$HomeAddressDataToJson(HomeAddressData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
    };

SelfieVerifyRequest _$SelfieVerifyRequestFromJson(Map<String, dynamic> json) =>
    SelfieVerifyRequest(
      idVerifySelfie: json['idVerifySelfie'] as String,
    );

Map<String, dynamic> _$SelfieVerifyRequestToJson(
        SelfieVerifyRequest instance) =>
    <String, dynamic>{
      'idVerifySelfie': instance.idVerifySelfie,
    };

EmployeeRequest _$EmployeeRequestFromJson(Map<String, dynamic> json) =>
    EmployeeRequest(
      id: json['_id'] as String,
      businessId: json['businessId'] as String,
      fullName: json['fullName'] as String,
      businessName: json['businessName'] as String?,
      designation: json['designation'] as String?,
      workHours: json['workHours'] == null
          ? null
          : WorkHour.fromJson(json['workHours'] as Map<String, dynamic>),
      isSelected: json['is_selected'] as bool? ?? false,
      businessLocationName: json['businessLocationName'] as String?,
      businessBranch: json['businessBranch'] as String?,
      image: json['image'] as String?,
      authorized: (json['authorized'] as num).toInt(),
      available: (json['available'] as num).toInt(),
      status: (json['status'] as num).toInt(),
      workDays: (json['workDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      permissions: json['permissions'] == null
          ? null
          : PermissionData.fromJson(
              json['permissions'] as Map<String, dynamic>),
      unavailableRequest: json['unavailableRequest'] == null
          ? null
          : UnavailableRequestData.fromJson(
              json['unavailableRequest'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmployeeRequestToJson(EmployeeRequest instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'businessId': instance.businessId,
      'fullName': instance.fullName,
      'businessName': instance.businessName,
      'designation': instance.designation,
      'workHours': instance.workHours?.toJson(),
      'workDays': instance.workDays,
      'businessLocationName': instance.businessLocationName,
      'businessBranch': instance.businessBranch,
      'image': instance.image,
      'authorized': instance.authorized,
      'available': instance.available,
      'status': instance.status,
      'is_selected': instance.isSelected,
      'permissions': instance.permissions?.toJson(),
      'unavailableRequest': instance.unavailableRequest?.toJson(),
    };

UpdateBusinessAddress _$UpdateBusinessAddressFromJson(
        Map<String, dynamic> json) =>
    UpdateBusinessAddress(
      id: json['id'] as String?,
      businessName: json['businessName'] as String?,
      businessLocationAddress: json['businessLocationName'] as String?,
      physicalAddress: json['physicalAddress'] as String?,
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      description: json['description'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      profileImage: json['image'] as String?,
    );

Map<String, dynamic> _$UpdateBusinessAddressToJson(
        UpdateBusinessAddress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessName': instance.businessName,
      'businessLocationName': instance.businessLocationAddress,
      'physicalAddress': instance.physicalAddress,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'description': instance.description,
      'email': instance.email,
      'mobile': instance.mobile,
      'image': instance.profileImage,
    };

EmployeeAcceptRejectRequest _$EmployeeAcceptRejectRequestFromJson(
        Map<String, dynamic> json) =>
    EmployeeAcceptRejectRequest(
      id: json['id'] as String,
      status: (json['status'] as num).toInt(),
      rejectReason: json['rejectReason'] as String?,
    );

Map<String, dynamic> _$EmployeeAcceptRejectRequestToJson(
        EmployeeAcceptRejectRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'rejectReason': instance.rejectReason,
    };

ChangeMobileEmailRequest _$ChangeMobileEmailRequestFromJson(
        Map<String, dynamic> json) =>
    ChangeMobileEmailRequest(
      device: (json['device'] as num).toInt(),
      username: json['userName'] as Map<String, dynamic>,
      otp: json['otp'] as String?,
      token: json['token'] as String?,
      businessId: json['businessId'] as String?,
      choice: (json['choice'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ChangeMobileEmailRequestToJson(
        ChangeMobileEmailRequest instance) =>
    <String, dynamic>{
      'device': instance.device,
      'choice': instance.choice,
      'otp': instance.otp,
      'token': instance.token,
      'businessId': instance.businessId,
      'userName': instance.username,
    };

BulkAddressRequest _$BulkAddressRequestFromJson(Map<String, dynamic> json) =>
    BulkAddressRequest(
      addressDetails: (json['addressDetails'] as List<dynamic>)
          .map((e) => AddressDetailsRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BulkAddressRequestToJson(BulkAddressRequest instance) =>
    <String, dynamic>{
      'addressDetails': instance.addressDetails.map((e) => e.toJson()).toList(),
    };

AddressDetailsRequest _$AddressDetailsRequestFromJson(
        Map<String, dynamic> json) =>
    AddressDetailsRequest(
      businessName: json['businessName'] as String,
      businessLocationName: json['businessLocationName'] as String,
      physicalAddress: json['physicalAddress'] as String,
      description: json['description'] as String,
      email: json['email'] as String,
      mobile: json['mobile'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$AddressDetailsRequestToJson(
        AddressDetailsRequest instance) =>
    <String, dynamic>{
      'businessName': instance.businessName,
      'businessLocationName': instance.businessLocationName,
      'physicalAddress': instance.physicalAddress,
      'description': instance.description,
      'email': instance.email,
      'mobile': instance.mobile,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

VerifyBusinessRequest _$VerifyBusinessRequestFromJson(
        Map<String, dynamic> json) =>
    VerifyBusinessRequest(
      otp: json['otp'] as String?,
      businessId: json['businessId'] as String,
      device: (json['device'] as num).toInt(),
      choice: (json['choice'] as num?)?.toInt(),
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      token: json['token'] as String?,
      userName: json['userName'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$VerifyBusinessRequestToJson(
    VerifyBusinessRequest instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('otp', instance.otp);
  val['businessId'] = instance.businessId;
  writeNotNull('email', instance.email);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('token', instance.token);
  val['device'] = instance.device;
  writeNotNull('choice', instance.choice);
  writeNotNull('userName', instance.userName);
  return val;
}

OptionalMobileRequest _$OptionalMobileRequestFromJson(
        Map<String, dynamic> json) =>
    OptionalMobileRequest(
      device: (json['device'] as num).toInt(),
      userName: json['userName'] as Map<String, dynamic>?,
      otp: json['otp'] as String?,
      token: json['token'] as String?,
      businessId: json['businessId'] as String?,
      mobileType: (json['mobileType'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OptionalMobileRequestToJson(
    OptionalMobileRequest instance) {
  final val = <String, dynamic>{
    'device': instance.device,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userName', instance.userName);
  writeNotNull('otp', instance.otp);
  writeNotNull('token', instance.token);
  writeNotNull('businessId', instance.businessId);
  writeNotNull('mobileType', instance.mobileType);
  return val;
}

ImagePic _$ImagePicFromJson(Map<String, dynamic> json) => ImagePic(
      profilePic: json['profilePic'] as String?,
    );

Map<String, dynamic> _$ImagePicToJson(ImagePic instance) => <String, dynamic>{
      'profilePic': instance.profilePic,
    };

ParentGuardianData _$ParentGuardianDataFromJson(Map<String, dynamic> json) =>
    ParentGuardianData(
      image: json['image'] == null
          ? null
          : ImagePic.fromJson(json['image'] as Map<String, dynamic>),
      id: json['_id'] as String,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      bio: json['bio'] as String?,
      isProfileComplete: (json['isProfileComplete'] as num).toInt(),
    );

Map<String, dynamic> _$ParentGuardianDataToJson(ParentGuardianData instance) =>
    <String, dynamic>{
      'image': instance.image?.toJson(),
      '_id': instance.id,
      'fullName': instance.fullName,
      'userName': instance.userName,
      'bio': instance.bio,
      'isProfileComplete': instance.isProfileComplete,
    };

RequestLocation _$RequestLocationFromJson(Map<String, dynamic> json) =>
    RequestLocation(
      to: json['to'] as String,
      from: json['from'] as String,
      location: json['location'] == null
          ? null
          : LocationInterval.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RequestLocationToJson(RequestLocation instance) {
  final val = <String, dynamic>{
    'to': instance.to,
    'from': instance.from,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('location', instance.location?.toJson());
  return val;
}

SubjectData _$SubjectDataFromJson(Map<String, dynamic> json) => SubjectData(
      subjectCategoryList: (json['subject_category_list'] as List<dynamic>)
          .map((e) => SubjectCategoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubjectDataToJson(SubjectData instance) =>
    <String, dynamic>{
      'subject_category_list':
          instance.subjectCategoryList.map((e) => e.toJson()).toList(),
    };

SubjectCategoryData _$SubjectCategoryDataFromJson(Map<String, dynamic> json) =>
    SubjectCategoryData(
      categoryId: json['_id'] as String? ?? '',
      categoryName: json['categoryName'] as String? ?? '',
      child: (json['child'] as List<dynamic>)
          .map((e) => SubjectListData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubjectCategoryDataToJson(
        SubjectCategoryData instance) =>
    <String, dynamic>{
      '_id': instance.categoryId,
      'categoryName': instance.categoryName,
      'child': instance.child.map((e) => e.toJson()).toList(),
    };

SubjectListData _$SubjectListDataFromJson(Map<String, dynamic> json) =>
    SubjectListData(
      subjectId: json['_id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$SubjectListDataToJson(SubjectListData instance) =>
    <String, dynamic>{
      '_id': instance.subjectId,
      'name': instance.name,
    };

DeleteAccountRequest _$DeleteAccountRequestFromJson(
        Map<String, dynamic> json) =>
    DeleteAccountRequest(
      reason: json['reason'] as String,
      status: (json['status'] as num).toInt(),
      businessId: json['businessId'] as String?,
    );

Map<String, dynamic> _$DeleteAccountRequestToJson(
        DeleteAccountRequest instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'status': instance.status,
      'businessId': instance.businessId,
    };

AddRemoveMemberData _$AddRemoveMemberDataFromJson(Map<String, dynamic> json) =>
    AddRemoveMemberData(
      actionUserId: json['actionUserId'] as String,
      actionUserDetail: json['actionUserDetail'] as String,
      affectedUserId: json['affectedUserId'] as String,
      affectedUserDetail: json['affectedUserDetail'] as String,
      type: (json['type'] as num).toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AddRemoveMemberDataToJson(
        AddRemoveMemberData instance) =>
    <String, dynamic>{
      'actionUserId': instance.actionUserId,
      'actionUserDetail': instance.actionUserDetail,
      'affectedUserId': instance.affectedUserId,
      'affectedUserDetail': instance.affectedUserDetail,
      'type': instance.type,
      'message': instance.message,
    };

GroupTextMessageData _$GroupTextMessageDataFromJson(
        Map<String, dynamic> json) =>
    GroupTextMessageData(
      type: (json['type'] as num?)?.toInt() ?? 5,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GroupTextMessageDataToJson(
        GroupTextMessageData instance) =>
    <String, dynamic>{
      'type': instance.type,
      'message': instance.message,
    };

HomeAddressResponse _$HomeAddressResponseFromJson(Map<String, dynamic> json) =>
    HomeAddressResponse(
      homeAddress: json['homeAddress'] as bool? ?? true,
      temporaryAddress: json['temporaryAddress'] as bool? ?? true,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$HomeAddressResponseToJson(
        HomeAddressResponse instance) =>
    <String, dynamic>{
      'homeAddress': instance.homeAddress,
      'temporaryAddress': instance.temporaryAddress,
      'message': instance.message,
    };

FirebaseOTPRequest _$FirebaseOTPRequestFromJson(Map<String, dynamic> json) =>
    FirebaseOTPRequest(
      verificationToken: json['verificationToken'] as String,
      isForgot: json['isForgot'] as bool? ?? false,
      device: (json['device'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FirebaseOTPRequestToJson(FirebaseOTPRequest instance) =>
    <String, dynamic>{
      'verificationToken': instance.verificationToken,
      'isForgot': instance.isForgot,
      'device': instance.device,
    };

FirebaseOTPResponse _$FirebaseOTPResponseFromJson(Map<String, dynamic> json) =>
    FirebaseOTPResponse(
      token: json['token'] as String?,
    );

Map<String, dynamic> _$FirebaseOTPResponseToJson(
        FirebaseOTPResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
    };

ContactUsData _$ContactUsDataFromJson(Map<String, dynamic> json) =>
    ContactUsData(
      name: json['name'] as String,
      email: json['email'] as String,
      subject: json['subject'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ContactUsDataToJson(ContactUsData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'subject': instance.subject,
      'message': instance.message,
    };

ChatsLimitation _$ChatsLimitationFromJson(Map<String, dynamic> json) =>
    ChatsLimitation(
      voiceNote: json['voiceNote'] as String?,
      images: json['images'] as String?,
      files: json['files'] as String?,
      video: json['video'] as String?,
    );

Map<String, dynamic> _$ChatsLimitationToJson(ChatsLimitation instance) =>
    <String, dynamic>{
      'voiceNote': instance.voiceNote,
      'images': instance.images,
      'files': instance.files,
      'video': instance.video,
    };

PostsLimitation _$PostsLimitationFromJson(Map<String, dynamic> json) =>
    PostsLimitation(
      images: json['images'] as String?,
      video: json['video'] as String?,
    );

Map<String, dynamic> _$PostsLimitationToJson(PostsLimitation instance) =>
    <String, dynamic>{
      'images': instance.images,
      'video': instance.video,
    };

AdsLimitation _$AdsLimitationFromJson(Map<String, dynamic> json) =>
    AdsLimitation(
      images: json['images'] as String?,
      video: json['video'] as String?,
      audio: json['audio'] as String?,
    );

Map<String, dynamic> _$AdsLimitationToJson(AdsLimitation instance) =>
    <String, dynamic>{
      'images': instance.images,
      'video': instance.video,
      'audio': instance.audio,
    };

StreamingLimitation _$StreamingLimitationFromJson(Map<String, dynamic> json) =>
    StreamingLimitation(
      video: json['video'] as String?,
      audio: json['audio'] as String?,
    );

Map<String, dynamic> _$StreamingLimitationToJson(
        StreamingLimitation instance) =>
    <String, dynamic>{
      'video': instance.video,
      'audio': instance.audio,
    };

TraceLimitation _$TraceLimitationFromJson(Map<String, dynamic> json) =>
    TraceLimitation(
      traceRequest: (json['traceRequest'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TraceLimitationToJson(TraceLimitation instance) =>
    <String, dynamic>{
      'traceRequest': instance.traceRequest,
    };

EmployeeLimitation _$EmployeeLimitationFromJson(Map<String, dynamic> json) =>
    EmployeeLimitation(
      employeeRequest: (json['employeeRequest'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$EmployeeLimitationToJson(EmployeeLimitation instance) =>
    <String, dynamic>{
      'employeeRequest': instance.employeeRequest,
    };

LimitationData _$LimitationDataFromJson(Map<String, dynamic> json) =>
    LimitationData(
      chats: json['chats'] == null
          ? null
          : ChatsLimitation.fromJson(json['chats'] as Map<String, dynamic>),
      posts: json['posts'] == null
          ? null
          : PostsLimitation.fromJson(json['posts'] as Map<String, dynamic>),
      ads: json['ads'] == null
          ? null
          : AdsLimitation.fromJson(json['ads'] as Map<String, dynamic>),
      streaming: json['streaming'] == null
          ? null
          : StreamingLimitation.fromJson(
              json['streaming'] as Map<String, dynamic>),
      trace: json['trace'] == null
          ? null
          : TraceLimitation.fromJson(json['trace'] as Map<String, dynamic>),
      personalFeed: json['personalFeed'] == null
          ? null
          : FeedLimitation.fromJson(
              json['personalFeed'] as Map<String, dynamic>),
      businessFeed: json['businessFeed'] == null
          ? null
          : FeedLimitation.fromJson(
              json['businessFeed'] as Map<String, dynamic>),
      employee: json['employee'] == null
          ? null
          : EmployeeLimitation.fromJson(
              json['employee'] as Map<String, dynamic>),
      sId: json['sId'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      iV: (json['iV'] as num?)?.toInt(),
      event: json['event'] == null
          ? null
          : PostsLimitation.fromJson(json['event'] as Map<String, dynamic>),
      personalEvent: json['personalEvent'] == null
          ? null
          : EventLimitationData.fromJson(
              json['personalEvent'] as Map<String, dynamic>),
      businessEvent: json['businessEvent'] == null
          ? null
          : EventLimitationData.fromJson(
              json['businessEvent'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LimitationDataToJson(LimitationData instance) =>
    <String, dynamic>{
      'chats': instance.chats?.toJson(),
      'posts': instance.posts?.toJson(),
      'ads': instance.ads?.toJson(),
      'streaming': instance.streaming?.toJson(),
      'trace': instance.trace?.toJson(),
      'employee': instance.employee?.toJson(),
      'personalFeed': instance.personalFeed?.toJson(),
      'businessFeed': instance.businessFeed?.toJson(),
      'sId': instance.sId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'iV': instance.iV,
      'event': instance.event?.toJson(),
      'personalEvent': instance.personalEvent?.toJson(),
      'businessEvent': instance.businessEvent?.toJson(),
    };

FeedLimitation _$FeedLimitationFromJson(Map<String, dynamic> json) =>
    FeedLimitation(
      noOfFeed: (json['noOfFeed'] as num?)?.toInt(),
      noOfAttachment: (json['noOfAttachment'] as num?)?.toInt(),
      limitForTitle: (json['limitForTitle'] as num?)?.toInt(),
      limitForDiscription: (json['limitForDiscription'] as num?)?.toInt(),
      autoDeleteAfter: (json['autoDeleteAfter'] as num?)?.toInt(),
      systemMayDeleteAfter: (json['systemMayDeleteAfter'] as num?)?.toInt(),
      noOfLocation: (json['noOfLocation'] as num?)?.toInt(),
      maxPostCount: (json['maxPostCount'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$FeedLimitationToJson(FeedLimitation instance) =>
    <String, dynamic>{
      'noOfFeed': instance.noOfFeed,
      'noOfAttachment': instance.noOfAttachment,
      'limitForTitle': instance.limitForTitle,
      'limitForDiscription': instance.limitForDiscription,
      'autoDeleteAfter': instance.autoDeleteAfter,
      'systemMayDeleteAfter': instance.systemMayDeleteAfter,
      'noOfLocation': instance.noOfLocation,
      'maxPostCount': instance.maxPostCount,
    };

MultipleImageVideoResponse _$MultipleImageVideoResponseFromJson(
        Map<String, dynamic> json) =>
    MultipleImageVideoResponse(
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      video: (json['video'] as List<dynamic>)
          .map((e) => VideoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MultipleImageVideoResponseToJson(
        MultipleImageVideoResponse instance) =>
    <String, dynamic>{
      'images': instance.images,
      'video': instance.video.map((e) => e.toJson()).toList(),
    };

PersonalGlobalNotification _$PersonalGlobalNotificationFromJson(
        Map<String, dynamic> json) =>
    PersonalGlobalNotification(
      id: json['id'] as String? ?? "",
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$PersonalGlobalNotificationToJson(
        PersonalGlobalNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'type': instance.type,
    };

EmployeeLeavesList _$EmployeeLeavesListFromJson(Map<String, dynamic> json) =>
    EmployeeLeavesList(
      json['_id'] as String,
      json['employeeId'] as String,
      json['businessId'] as String,
      json['businessName'] as String,
      json['userId'] as String? ?? '',
      json['startDate'] as String,
      json['endDate'] as String,
      (json['dates'] as List<dynamic>).map((e) => e as String).toList(),
      (json['requestStatus'] as num?)?.toInt(),
      json['reason'] as String,
      json['createdBy'] as String,
      json['cancleReason'] as String? ?? '',
      json['cancelBy'] as String? ?? '',
      (json['status'] as num).toInt(),
      json['businessImage'] as String?,
      json['businessBranchId'] as String?,
      json['businessBranchName'] as String?,
      json['designation'] as String?,
      json['employeeName'] as String?,
    );

Map<String, dynamic> _$EmployeeLeavesListToJson(EmployeeLeavesList instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'employeeId': instance.employeeId,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'userId': instance.userId,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'dates': instance.dates,
      'requestStatus': instance.requestStatus,
      'reason': instance.reason,
      'createdBy': instance.createdBy,
      'cancleReason': instance.cancleReason,
      'cancelBy': instance.cancelBy,
      'status': instance.status,
      'employeeName': instance.employeeName,
      'businessImage': instance.businessImage,
      'businessBranchId': instance.businessBranchId,
      'businessBranchName': instance.businessBranchName,
      'designation': instance.designation,
    };

ReactionData _$ReactionDataFromJson(Map<String, dynamic> json) => ReactionData(
      reactionEmoji: json['rectionEmoji'] as String,
      reactionById: json['reactionById'] as String,
      reactionByName: json['reactionByName'] as String,
      reactionByImage: json['reactionByImage'] as String? ?? '',
      id: json['_id'] as String? ?? "",
    );

Map<String, dynamic> _$ReactionDataToJson(ReactionData instance) =>
    <String, dynamic>{
      'rectionEmoji': instance.reactionEmoji,
      'reactionById': instance.reactionById,
      'reactionByName': instance.reactionByName,
      'reactionByImage': instance.reactionByImage,
      '_id': instance.id,
    };

ReplyData _$ReplyDataFromJson(Map<String, dynamic> json) => ReplyData(
      message: json['message'] as String,
      mId: json['mId'] as String?,
      id: json['id'] as String,
      msgType: (json['msgType'] as num).toInt(),
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      userName: json['userName'] as String?,
      userPhoto: json['userPhoto'] as String?,
      senderId: json['senderId'] as String,
      receiverId: json['receiverId'] as String,
      convType: (json['convType'] as num).toInt(),
    );

Map<String, dynamic> _$ReplyDataToJson(ReplyData instance) => <String, dynamic>{
      'message': instance.message,
      'mId': instance.mId,
      'id': instance.id,
      'msgType': instance.msgType,
      'date': instance.date?.toIso8601String(),
      'userName': instance.userName,
      'userPhoto': instance.userPhoto,
      'senderId': instance.senderId,
      'receiverId': instance.receiverId,
      'convType': instance.convType,
    };

ReplyMessageData _$ReplyMessageDataFromJson(Map<String, dynamic> json) =>
    ReplyMessageData(
      replyMessage: json['replyMessage'] as Map<String, dynamic>,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ReplyMessageDataToJson(ReplyMessageData instance) =>
    <String, dynamic>{
      'replyMessage': instance.replyMessage,
      'message': instance.message,
    };

LocalShareMediaData _$LocalShareMediaDataFromJson(Map<String, dynamic> json) =>
    LocalShareMediaData(
      localPath: json['localPath'] as String,
      sharedReceivedMediaType: (json['sharedReceivedMediaType'] as num).toInt(),
      serverPath: json['serverPath'] as String?,
      thumbnail: json['thumbnail'] as String?,
      videoResponse: json['videoResponse'] == null
          ? null
          : VideoResponse.fromJson(
              json['videoResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocalShareMediaDataToJson(
        LocalShareMediaData instance) =>
    <String, dynamic>{
      'localPath': instance.localPath,
      'serverPath': instance.serverPath,
      'thumbnail': instance.thumbnail,
      'sharedReceivedMediaType': instance.sharedReceivedMediaType,
      'videoResponse': instance.videoResponse?.toJson(),
    };

PostFilterData _$PostFilterDataFromJson(Map<String, dynamic> json) =>
    PostFilterData(
      locationData: json['locationData'] == null
          ? null
          : LocationData.fromJson(json['locationData'] as Map<String, dynamic>),
      trustLevel: json['trustLevel'] as String?,
      searchText: json['searchText'] as String?,
      filterDistance: (json['filterDistance'] as num?)?.toDouble(),
      isOpenFromCategory: json['isOpenFromCategory'] as bool? ?? false,
      isCustomDistance: json['isCustomDistance'] as bool? ?? false,
      ratingList: (json['ratingList'] as List<dynamic>?)
              ?.map((e) => TrustRating.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PostFilterDataToJson(PostFilterData instance) =>
    <String, dynamic>{
      'locationData': instance.locationData?.toJson(),
      'trustLevel': instance.trustLevel,
      'searchText': instance.searchText,
      'filterDistance': instance.filterDistance,
      'isOpenFromCategory': instance.isOpenFromCategory,
      'isCustomDistance': instance.isCustomDistance,
      'ratingList': instance.ratingList?.map((e) => e.toJson()).toList(),
    };

TrustRating _$TrustRatingFromJson(Map<String, dynamic> json) => TrustRating(
      id: (json['id'] as num).toInt(),
      isSelected: json['isSelected'] as bool? ?? true,
    );

Map<String, dynamic> _$TrustRatingToJson(TrustRating instance) =>
    <String, dynamic>{
      'id': instance.id,
      'isSelected': instance.isSelected,
    };

EventLimitationData _$EventLimitationDataFromJson(Map<String, dynamic> json) =>
    EventLimitationData(
      noOfEvent: (json['noOfEvent'] as num?)?.toInt(),
      noOfAttachment: (json['noOfAttachment'] as num?)?.toInt(),
      limitForTitle: (json['limitForTitle'] as num?)?.toInt(),
      limitForDiscription: (json['limitForDiscription'] as num?)?.toInt(),
      noOfGuest: (json['noOfGuest'] as num?)?.toInt(),
      noOfLocation: (json['noOfLocation'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EventLimitationDataToJson(
        EventLimitationData instance) =>
    <String, dynamic>{
      'noOfEvent': instance.noOfEvent,
      'noOfAttachment': instance.noOfAttachment,
      'limitForTitle': instance.limitForTitle,
      'limitForDiscription': instance.limitForDiscription,
      'noOfGuest': instance.noOfGuest,
      'noOfLocation': instance.noOfLocation,
    };

BusinessWorkingHours _$BusinessWorkingHoursFromJson(
        Map<String, dynamic> json) =>
    BusinessWorkingHours(
      id: (json['id'] as num).toInt(),
      openTime: json['openTime'] as String?,
      closeTime: json['closeTime'] as String?,
      openUtcTime: json['openUtcTime'] as String?,
      closeUtcTime: json['closeUtcTime'] as String?,
      isAlwaysOpen: (json['isAlwaysOpen'] as num?)?.toInt() ?? 1,
      isOpenDay: (json['isOpenDay'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$BusinessWorkingHoursToJson(
        BusinessWorkingHours instance) =>
    <String, dynamic>{
      'id': instance.id,
      'openTime': instance.openTime,
      'closeTime': instance.closeTime,
      'openUtcTime': instance.openUtcTime,
      'closeUtcTime': instance.closeUtcTime,
      'isAlwaysOpen': instance.isAlwaysOpen,
      'isOpenDay': instance.isOpenDay,
    };

EmployeeBusinessData _$EmployeeBusinessDataFromJson(
        Map<String, dynamic> json) =>
    EmployeeBusinessData(
      businessId: json['businessId'] as String? ?? "",
      businessBranchId: json['businessBranchId'] as String?,
      designation: json['designation'] as String? ?? "",
      businessName: json['businessName'] as String? ?? "",
      image: json['image'] as String? ?? "",
      businessCategory: json['businessCategory'] as String? ?? "",
      businessLocationName: json['businessLocationName'] as String? ?? "",
      physicalAddress: json['physicalAddress'] as String? ?? "",
    );

Map<String, dynamic> _$EmployeeBusinessDataToJson(
        EmployeeBusinessData instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'businessBranchId': instance.businessBranchId,
      'designation': instance.designation,
      'businessName': instance.businessName,
      'image': instance.image,
      'businessCategory': instance.businessCategory,
      'businessLocationName': instance.businessLocationName,
      'physicalAddress': instance.physicalAddress,
    };
