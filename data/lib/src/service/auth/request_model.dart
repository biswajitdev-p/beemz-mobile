part of 'auth_service.dart';

enum LoginSignUpVerify { mobile, email }

enum UserComeFrom {
  login,
  signup,
  resetPassword,
  businessInformation,
  changeEmailMobile
}

enum ResendOtpType { forSignUp, forForgotPassword }

@JsonSerializable()
class GuestLoginRequest {
  final int device;
  @JsonKey(name: "deviceId")
  final String deviceId;

  const GuestLoginRequest({
    required this.device,
    required this.deviceId,
  });

  factory GuestLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$GuestLoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GuestLoginRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class LoginRequest {
  final String password;
  @JsonKey(name: "pushToken")
  final String pushToken;
  @JsonKey(name: "fullName")
  final String? fullName;
  @JsonKey(name: "userMobile")
  final String? userMobile;
  @JsonKey(name: "userEmail")
  final String? userEmail;
  final int device;
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;
  @JsonKey(name: "terminateSession")
  final bool terminateSession;

  const LoginRequest({
    required this.password,
    required this.pushToken,
    this.fullName,
    this.userMobile,
    this.userEmail,
    required this.device,
    required this.username,
    required this.terminateSession,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class LoginResponse {
  final String? usertype;
  @JsonKey(name: "user")
  final UserData? userData;
  @JsonKey(name: "isVerify")
  final int? isVerify;
  @JsonKey(name: "status")
  final int? status;
  final int? type;
  final bool session;

  const LoginResponse({
    this.usertype,
    this.userData,
    this.isVerify,
    this.status,
    this.type,
    this.session = false,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class RememberData {
  String? mobile;
  String? countryCode;
  String? email;
  String? password;

  RememberData({
    this.mobile,
    this.countryCode,
    this.email,
    this.password,
  });

  factory RememberData.fromJson(Map<String, dynamic> json) =>
      _$RememberDataFromJson(json);

  Map<String, dynamic> toJson() => _$RememberDataToJson(this);
}

@JsonSerializable()
class UserData {
  @JsonKey(name: "displayName")
  final String? displayName;
  @JsonKey(name: "fullName")
  final String? fullName;
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "businessId")
  final String? businessId;
  @JsonKey(name: "businessName")
  final String? businessName;
  @JsonKey(name: "isProfileComplete")
  final int? isProfileComplete;
  final String? mobile;
  final String? email;
  @JsonKey(name: 'userType')
  final String? userType;
  final String? bio;
  final int trust;
  final int status;
  @JsonKey(name: "trustLevel")
  final String? trustLevel;
  @JsonKey(name: "selfieUpdateAt")
  final String? selfieUpdateAt;
  @JsonKey(name: "homeAddressDate")
  final String? homeAddressDate;
  @JsonKey(name: "tempAddressDate")
  final String? tempAddressDate;
  final String? message;
  @JsonKey(name: 'userImage')
  final String? userImage;
  @JsonKey(name: 'profilePic')
  final String? profilePic;
  @JsonKey(name: 'idVerifySelfie')
  final String? idVerifySelfie;
  @JsonKey(name: 'userStatus')
  final String? userStatus;
  @JsonKey(name: 'userName')
  final String? userName;
  @JsonKey(name: 'optionalMobile')
  final OptionalMobileNumber? optionalMobile;
  final DocumentAddress? address;
  @JsonKey(name: 'temporaryAddress')
  final DocumentAddress? tempAddress;
  final Document? document;
  final List<ReferenceResponse>? reference;
  final Permissions? permissions;
  final DocumentParentData? parent;
  @JsonKey(name: 'trustDetails')
  TrustDetails? trustDetails;
  @JsonKey(name: 'isDeleted')
  final int isDeleted;
  @JsonKey(name: 'documentUpdateCount')
  final int documentUpdateCount;
  @JsonKey(name: 'bannerImage')
  final String? bannerImage;
  @JsonKey(name: 'photos')
  final List<PhotosVideoData>? photos;
  @JsonKey(name: 'totalEvent')
  final int totalEvent;
  @JsonKey(name: 'totalPost')
  final int totalPost;
  @JsonKey(name: 'totalLink')
  final int totalLink;

  UserData({
    this.displayName,
    this.fullName,
    this.id,
    this.businessId = "",
    this.businessName,
    this.isProfileComplete,
    this.mobile,
    this.email,
    this.userType,
    this.bio,
    this.trust = 0,
    this.status = 0,
    this.trustLevel,
    this.selfieUpdateAt,
    this.homeAddressDate,
    this.tempAddressDate,
    this.message,
    this.userImage,
    this.profilePic,
    this.idVerifySelfie,
    this.userStatus,
    this.userName,
    this.optionalMobile,
    this.address,
    this.tempAddress,
    this.document,
    this.reference,
    this.permissions,
    this.parent,
    this.trustDetails,
    this.isDeleted = 0,
    this.documentUpdateCount = 0,
    this.bannerImage,
    this.photos,
    this.totalEvent = 0,
    this.totalPost = 0,
    this.totalLink = 0,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);

  UserData copyWith({
    String? displayName,
    String? fullName,
    String? id,
    String? businessId,
    String? businessName,
    int? isProfileComplete,
    String? mobile,
    String? email,
    String? userType,
    String? bio,
    int? trust,
    int? status,
    String? trustLevel,
    String? selfieUpdateAt,
    String? homeAddressDate,
    String? tempAddressDate,
    String? message,
    String? userImage,
    String? profilePic,
    String? idVerifySelfie,
    String? userStatus,
    String? userName,
    OptionalMobileNumber? optionalMobile,
    DocumentAddress? address,
    DocumentAddress? tempAddress,
    Document? document,
    List<ReferenceResponse>? reference,
    Permissions? permissions,
    DocumentParentData? parent,
    TrustDetails? trustDetails,
    int? isDeleted,
    int? documentUpdateCount,
    String? bannerImage,
    List<PhotosVideoData>? photos,
    int? totalEvent,
    int? totalPost,
    int? totalLink,
  }) {
    return UserData(
      displayName: displayName ?? this.displayName,
      fullName: fullName ?? this.fullName,
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      businessName: businessName ?? this.businessName,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      mobile: mobile ?? this.mobile,
      email: email ?? this.email,
      userType: userType ?? this.userType,
      bio: bio ?? this.bio,
      trust: trust ?? this.trust,
      status: status ?? this.status,
      trustLevel: trustLevel ?? this.trustLevel,
      selfieUpdateAt: selfieUpdateAt ?? this.selfieUpdateAt,
      homeAddressDate: homeAddressDate ?? this.homeAddressDate,
      tempAddressDate: tempAddressDate ?? this.tempAddressDate,
      message: message ?? this.message,
      userImage: userImage ?? this.userImage,
      profilePic: profilePic ?? this.profilePic,
      idVerifySelfie: idVerifySelfie ?? this.idVerifySelfie,
      userStatus: userStatus ?? this.userStatus,
      userName: userName ?? this.userName,
      optionalMobile: optionalMobile ?? this.optionalMobile,
      address: address ?? this.address,
      tempAddress: tempAddress ?? this.tempAddress,
      document: document ?? this.document,
      reference: reference ?? this.reference,
      permissions: permissions ?? this.permissions,
      parent: parent ?? this.parent,
      trustDetails: trustDetails ?? this.trustDetails,
      isDeleted: isDeleted ?? this.isDeleted,
      documentUpdateCount: documentUpdateCount ?? this.documentUpdateCount,
      bannerImage: bannerImage ?? this.bannerImage,
      photos: photos ?? this.photos,
      totalEvent: totalEvent ?? this.totalEvent,
      totalPost: totalPost ?? this.totalPost,
      totalLink: totalLink ?? this.totalLink,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class PhotosVideoData {
  String? image;
  String? video;
  String? thumb;
  VideoResponse? videoData;
  int permission;

  PhotosVideoData({
    this.videoData,
    this.image = "",
    this.video = "",
    this.thumb = "",
    this.permission = 0,
  });

  factory PhotosVideoData.fromJson(Map<String, dynamic> json) =>
      _$PhotosVideoDataFromJson(json);

  Map<String, dynamic> toJson() => _$PhotosVideoDataToJson(this);
}

@JsonSerializable()
class DeleteMultiPleImage {
  @JsonKey(name: "imageName")
  String imageName;
  @JsonKey(name: "isImage")
  int isImage;

  DeleteMultiPleImage({this.imageName = "", this.isImage = 0});

  factory DeleteMultiPleImage.fromJson(Map<String, dynamic> json) =>
      _$DeleteMultiPleImageFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteMultiPleImageToJson(this);
}

@JsonSerializable()
class TrustDetails {
  final int? image;
  final int? id;
  final int? reference;
  final int? address;

  const TrustDetails({
    required this.image,
    required this.id,
    required this.reference,
    required this.address,
  });

  factory TrustDetails.fromJson(Map<String, dynamic> json) =>
      _$TrustDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$TrustDetailsToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class GetTrustData {
  final TrustDetails trustDetails;
  @JsonKey(name: "curratDate")
  final String? currentDate;

  GetTrustData({required this.trustDetails, this.currentDate});

  factory GetTrustData.fromJson(Map<String, dynamic> json) =>
      _$GetTrustDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetTrustDataToJson(this);
}

@JsonSerializable()
class UserAddress {
  @JsonKey(name: "name")
  final String? name;

  const UserAddress({
    this.name,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) =>
      _$UserAddressFromJson(json);

  Map<String, dynamic> toJson() => _$UserAddressToJson(this);
}

@JsonSerializable()
class RegisterRequest {
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;
  @JsonKey(name: "fullName")
  final String fullName;
  final String password;
  @JsonKey(name: "confirmPassword")
  final String confirmPassword;
  @JsonKey(name: "pushToken")
  final String pushToken;
  final int device;
  final int terms;

  const RegisterRequest({
    required this.username,
    required this.fullName,
    required this.password,
    required this.confirmPassword,
    required this.device,
    required this.terms,
    required this.pushToken,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

@JsonSerializable()
class ChangePasswordReq {
  final String oldPassword;
  final String newPassword;
  @JsonKey(name: "confirmPassword")
  final String confirmPassword;

  const ChangePasswordReq({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
  });

  factory ChangePasswordReq.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordReqFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordReqToJson(this);
}

@JsonSerializable()
class GetOtpReq {
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;
  final int device;
  final String? reason;

  const GetOtpReq({
    required this.username,
    required this.device,
    this.reason,
  });

  factory GetOtpReq.fromJson(Map<String, dynamic> json) =>
      _$GetOtpReqFromJson(json);

  Map<String, dynamic> toJson() => _$GetOtpReqToJson(this);
}

@JsonSerializable()
class VerifyOtpReq {
  final String? otp;
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;
  final int device;

  const VerifyOtpReq({
    this.otp,
    required this.username,
    required this.device,
  });

  factory VerifyOtpReq.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpReqFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpReqToJson(this);
}

@JsonSerializable()
class VerifyOtpResponse {
  final String? token;

  const VerifyOtpResponse({
    this.token,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpResponseToJson(this);
}

@JsonSerializable()
class ForgotPasswordRequest {
  final String token;
  final String password;
  @JsonKey(name: "confirmPassword")
  final String confirmPassword;
  final int device;

  const ForgotPasswordRequest({
    required this.token,
    required this.password,
    required this.confirmPassword,
    required this.device,
  });

  factory ForgotPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordRequestToJson(this);
}

@JsonSerializable()
class UploadFileResponse {
  final String? message;
  @JsonKey(name: "imageUrl")
  final String? imageUrl;
  @JsonKey(name: "imageName")
  final String? imageName;

  const UploadFileResponse({
    this.message,
    this.imageUrl,
    this.imageName,
  });

  factory UploadFileResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadFileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UploadFileResponseToJson(this);
}

@JsonSerializable()
class FileResponse {
  final String file;

  const FileResponse({
    required this.file,
  });

  factory FileResponse.fromJson(Map<String, dynamic> json) =>
      _$FileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class VerifySelfieResponse {
  final String message;
  final int verifySelfie;

  const VerifySelfieResponse({
    required this.message,
    required this.verifySelfie,
  });

  factory VerifySelfieResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifySelfieResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifySelfieResponseToJson(this);
}

@JsonSerializable()
class ImageResponse {
  final String image;

  const ImageResponse({
    required this.image,
  });

  factory ImageResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ImageResponseToJson(this);
}

@JsonSerializable()
class AudioResponse {
  final String audio;

  const AudioResponse({
    required this.audio,
  });

  factory AudioResponse.fromJson(Map<String, dynamic> json) =>
      _$AudioResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AudioResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class VideoResponse {
  final String video;
  final String thumbnail;

  const VideoResponse({
    required this.video,
    required this.thumbnail,
  });

  factory VideoResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ImageData {
  final String imageLocalPath;
  final String? imageServerPath;
  final String? chat;

  const ImageData({
    required this.imageLocalPath,
    this.imageServerPath,
    this.chat,
  });

  factory ImageData.fromJson(Map<String, dynamic> json) =>
      _$ImageDataFromJson(json);

  Map<String, dynamic> toJson() => _$ImageDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AudioData {
  final String audioLocalPath;
  final String audioName;
  final String? audioServerPath;
  final String? duration;
  final String? chat;

  const AudioData({
    required this.audioLocalPath,
    required this.audioName,
    this.audioServerPath,
    this.duration,
    this.chat,
  });

  factory AudioData.fromJson(Map<String, dynamic> json) =>
      _$AudioDataFromJson(json);

  Map<String, dynamic> toJson() => _$AudioDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class VideoData {
  final String videoLocalPath;
  final String videoLocalThumbnail;
  final VideoResponse? videoResponse;
  final String? chat;

  const VideoData(
      {required this.videoLocalPath,
      required this.videoLocalThumbnail,
      this.videoResponse,
      this.chat});

  factory VideoData.fromJson(Map<String, dynamic> json) =>
      _$VideoDataFromJson(json);

  Map<String, dynamic> toJson() => _$VideoDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class DocumentData {
  final String docsLocalPath;
  final String docsName;
  final String? serverDocsName;
  final String? chat;

  const DocumentData(
      {required this.docsLocalPath, required this.docsName, this.serverDocsName, this.chat});

  factory DocumentData.fromJson(Map<String, dynamic> json) =>
      _$DocumentDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LocationPermissionRequest {
  final bool whileUsingApp;
  final bool withLinkedContact;
  final bool withPublic;
  final bool notShared;

  const LocationPermissionRequest({
    required this.notShared,
    required this.withPublic,
    required this.withLinkedContact,
    required this.whileUsingApp,
  });

  factory LocationPermissionRequest.fromJson(Map<String, dynamic> json) =>
      _$LocationPermissionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LocationPermissionRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class VisibilityReq {
  final bool picture;
  final bool status;
  final bool post;
  final bool designation;
  @JsonKey(name: "enableNavigation")
  final bool navigationLocation;

  const VisibilityReq(
      {required this.picture,
      required this.status,
      required this.post,
      this.designation = true,
      this.navigationLocation = true});

  factory VisibilityReq.fromJson(Map<String, dynamic> json) =>
      _$VisibilityReqFromJson(json);

  Map<String, dynamic> toJson() => _$VisibilityReqToJson(this);
}

// Request model
@JsonSerializable(fieldRename: FieldRename.none)
class AcceptMessage {
  final bool public;
  final bool contact;
  final bool marketing;
  final bool editMessage;
  final bool deleteMessage;

  const AcceptMessage({
    required this.public,
    required this.contact,
    required this.marketing,
    this.editMessage = true,
    this.deleteMessage = true,
  });

  factory AcceptMessage.fromJson(Map<String, dynamic> json) =>
      _$AcceptMessageFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptMessageToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class DesignationData {
  final String? businessBranchId;
  final int? showDesignationOn;

  const DesignationData({
    this.businessBranchId,
    this.showDesignationOn = 1,
  });

  factory DesignationData.fromJson(Map<String, dynamic> json) =>
      _$DesignationDataFromJson(json);

  Map<String, dynamic> toJson() => _$DesignationDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class Permissions {
  final LocationPermissionRequest location;
  final VisibilityReq visibility;
  final AcceptMessage acceptMessage;
  final DesignationData? designation;
  final int profilePic;
  final int bannerImage;

  const Permissions({
    required this.location,
    required this.visibility,
    required this.acceptMessage,
    this.designation,
    this.profilePic = 0,
    this.bannerImage = 0,
  });

  factory Permissions.fromJson(Map<String, dynamic> json) =>
      _$PermissionsFromJson(json);

  Map<String, dynamic> toJson() => _$PermissionsToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ProfileSettingRequest {
  final Permissions permissions;

  const ProfileSettingRequest({required this.permissions});

  factory ProfileSettingRequest.fromJson(Map<String, dynamic> json) =>
      _$ProfileSettingRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileSettingRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AverageRating {
  final int stars;
  final int commentCount;

  const AverageRating({required this.commentCount, required this.stars});

  factory AverageRating.fromJson(Map<String, dynamic> json) =>
      _$AverageRatingFromJson(json);

  Map<String, dynamic> toJson() => _$AverageRatingToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class TrustLevel {
  final int address;
  final int id;
  final int image;
  final int reference;

  const TrustLevel(
      {required this.address,
      required this.id,
      required this.image,
      required this.reference});

  factory TrustLevel.fromJson(Map<String, dynamic> json) =>
      _$TrustLevelFromJson(json);

  Map<String, dynamic> toJson() => _$TrustLevelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ProfileSettingResponse {
  final Permissions permissions;
  final AverageRating averageRating;
  @JsonKey(name: '_id')
  final String sId;
  final int device;
  final int isVerify;
  final bool isProfileComplete;
  final dynamic contacts;
  final String userName;
  final String email;
  final String lastLogin;
  final String createdAt;
  final String updatedAt;
  final TrustLevel trustLevel;
  final List<ReferenceRequest> reference;

  const ProfileSettingResponse({
    required this.permissions,
    required this.sId,
    required this.averageRating,
    required this.device,
    required this.isVerify,
    required this.isProfileComplete,
    required this.contacts,
    required this.userName,
    required this.email,
    required this.lastLogin,
    required this.createdAt,
    required this.updatedAt,
    required this.reference,
    required this.trustLevel,
  });

  factory ProfileSettingResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileSettingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileSettingResponseToJson(this);
}

@JsonSerializable()
class ReferenceRequest {
  final String name;
  final String email;
  final String mobile;

  const ReferenceRequest({
    required this.name,
    required this.email,
    required this.mobile,
  });

  factory ReferenceRequest.fromJson(Map<String, dynamic> json) =>
      _$ReferenceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReferenceRequestToJson(this);
}

@JsonSerializable()
class BusinessListModel {
  String name;
  String image;
  @JsonKey(name: '_id')
  String id;
  final bool? isSelected;

  BusinessListModel({
    required this.name,
    required this.image,
    required this.id,
    this.isSelected = false,
  });

  factory BusinessListModel.fromJson(Map<String, dynamic> json) =>
      _$BusinessListModelFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessListModelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ReferenceResponse {
  final String? name;
  final String? email;
  final String? mobile;
  final int isEndorsed;

  const ReferenceResponse({
    this.name,
    this.email,
    this.mobile,
    this.isEndorsed = 0,
  });

  factory ReferenceResponse.fromJson(Map<String, dynamic> json) =>
      _$ReferenceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReferenceResponseToJson(this);
}

@JsonSerializable()
class ReferenceListRequest {
  final List<ReferenceRequest> reference;

  const ReferenceListRequest({required this.reference});

  factory ReferenceListRequest.fromJson(Map<String, dynamic> json) =>
      _$ReferenceListRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReferenceListRequestToJson(this);
}

@JsonSerializable()
class MessageResponse {
  final String message;

  const MessageResponse({required this.message});

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MessageResponseToJson(this);
}

@JsonSerializable()
class DocumentRequest {
  final Document document;

  const DocumentRequest({required this.document});

  factory DocumentRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentRequestToJson(this);
}

@JsonSerializable(includeIfNull: false, fieldRename: FieldRename.none)
class DocumentAddress {
  @JsonKey(name: '_id')
  String? id;
  String? userId;
  String? businessId;
  String? businessName;
  String? businessLocationName;
  String? physicalAddress;
  String? name;
  String? image;
  Location? location;
  String? description;
  String? email;
  String? mobile;
  bool? primaryAddress;
  String? createdAt;
  String? updatedAt;
  double? latitude;
  double? longitude;
  int? iV;
  String? eventId;

  DocumentAddress({
    this.id,
    this.userId,
    this.businessId,
    this.businessName,
    this.businessLocationName,
    this.physicalAddress,
    this.name,
    this.image,
    this.location,
    this.description,
    this.email,
    this.mobile,
    this.primaryAddress,
    this.createdAt,
    this.updatedAt,
    this.latitude,
    this.longitude,
    this.iV,
    this.eventId,
  });

  factory DocumentAddress.fromJson(Map<String, dynamic> json) =>
      _$DocumentAddressFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentAddressToJson(this);
}

@JsonSerializable()
class Location {
  final String? type;
  final List<double> coordinates;

  const Location({
    this.type,
    required this.coordinates,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}

@JsonSerializable()
class GeoTag {
  final String? name;
  final String? address;

  // final List<double> coordinates;
  final LocationData? location;

  const GeoTag({
    this.name,
    this.address,
    // required this.coordinates,
    this.location,
  });

  factory GeoTag.fromJson(Map<String, dynamic> json) => _$GeoTagFromJson(json);

  Map<String, dynamic> toJson() => _$GeoTagToJson(this);

  List<double> get coordinates => location?.coordinates ?? [];
}

@JsonSerializable()
class GetIdOtpRequest {
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;

  const GetIdOtpRequest({
    required this.username,
  });

  factory GetIdOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$GetIdOtpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetIdOtpRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class ParentIdDataRequest {
  final String parentUserId;
  final String dateOfBirth;
  final int gender;

  const ParentIdDataRequest({
    required this.parentUserId,
    required this.dateOfBirth,
    required this.gender,
  });

  factory ParentIdDataRequest.fromJson(Map<String, dynamic> json) =>
      _$ParentIdDataRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ParentIdDataRequestToJson(this);
}

@JsonSerializable()
class DocumentParentData {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "userName")
  final String? userName;
  @JsonKey(name: "fullName")
  final String? fullName;
  @JsonKey(name: "profilePic")
  final String? profilePic;
  @JsonKey(name: "isProfileComplete")
  int isProfileComplete;
  final String? email;
  final String? mobile;
  final Permissions? permissions;

  DocumentParentData({
    this.id,
    this.userName,
    this.fullName,
    this.profilePic,
    this.permissions,
    this.email,
    this.mobile,
    this.isProfileComplete = 0,
  });

  factory DocumentParentData.fromJson(Map<String, dynamic> json) =>
      _$DocumentParentDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentParentDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class Document {
  final String? idNumber;
  final String? registrationNumber;
  final String? image;
  final String? idVerifyImage;
  final String? idVerifySelfie;
  final String? secondaryNumber;
  final String? countryCode;
  final String? documentType;
  final int docType;
  final int gender;
  final int isVerify;
  final String? dateOfBirth;
  final String? documentName;
  final String? docName;
  final String? country;
  final String? parentId;
  final DocumentAddress? homeAddress;
  final DocumentAddress? address;

  const Document({
    this.idNumber,
    this.registrationNumber,
    this.image,
    this.idVerifyImage,
    this.docType = -1,
    this.gender = 0,
    this.isVerify = 0,
    this.dateOfBirth,
    this.documentName,
    this.docName,
    this.country,
    this.parentId,
    this.idVerifySelfie,
    this.homeAddress,
    this.address,
    this.countryCode,
    this.documentType,
    this.secondaryNumber,
  });

  factory Document.fromJson(Map<String, dynamic> json) =>
      _$DocumentFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentToJson(this);
}

@JsonSerializable(includeIfNull: false)
class OptionalMobileNumber {
  final String? secondary;
  final String? alternative;

  const OptionalMobileNumber({
    this.secondary,
    this.alternative,
  });

  factory OptionalMobileNumber.fromJson(Map<String, dynamic> json) =>
      _$OptionalMobileNumberFromJson(json);

  Map<String, dynamic> toJson() => _$OptionalMobileNumberToJson(this);
}

@JsonSerializable()
class Address {
  @JsonKey(name: 'physicalAddress')
  final String? physicalAddress;

  @JsonKey(name: 'businessLocationName')
  final String? businessLocationName;

  final double latitude;
  final double longitude;

  const Address({
    this.physicalAddress,
    this.businessLocationName,
    required this.latitude,
    required this.longitude,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class SaveOrCreateBusiness {
  final String? name;
  final String? image;
  final String? mobile;
  final String? email;
  final String? bio;
  final String? businessStatus;
  final String? secondary;
  final String? alternative;
  final String? categoryId;
  final Address? address;
  final String? designation;
  final WorkHour? workHours;
  @JsonKey(name: "openCloseBusiness")
  final OpenCloseBusiness? openCloseBusiness;
  final OptionalMobileNumber? optionalMobile;
  final List<BusinessWorkingHours> workingBusinessDays;
  final int isTempClose;

  const SaveOrCreateBusiness({
    this.address,
    this.categoryId,
    this.name,
    this.bio,
    this.businessStatus,
    this.mobile,
    this.email,
    this.image,
    this.optionalMobile,
    this.alternative,
    this.secondary,
    this.designation,
    this.workHours,
    this.isTempClose = 0,
    this.workingBusinessDays = const [],
    this.openCloseBusiness,
  });

  factory SaveOrCreateBusiness.fromJson(Map<String, dynamic> json) =>
      _$SaveOrCreateBusinessFromJson(json);

  Map<String, dynamic> toJson() => _$SaveOrCreateBusinessToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class CompleteProfileRequest {
  final OptionalMobileNumber optionalMobile;
  final Address? address;
  final String bio;
  final String userStatus;
  final String? mobile;
  final String? email;
  final String? userName;
  final String? fullName;

  const CompleteProfileRequest({
    required this.optionalMobile,
    this.address,
    required this.bio,
    required this.userStatus,
    this.mobile,
    this.email,
    this.fullName,
    this.userName,
  });

  factory CompleteProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CompleteProfileRequestToJson(this);
}

@JsonSerializable()
class Addresses {
  String? lable;
  String? locationName;
  String? locationDescription;
  String? addressLine1;
  String? addressLine2;
  String? area;
  String? direction;
  int? addressType;
  @JsonKey(name: 'lattitude')
  double? latitude;
  double? longitude;
  @JsonKey(name: '_id')
  String? sId;
  int? postCode;

  Addresses(
      {this.lable,
      this.locationName,
      this.locationDescription,
      this.addressLine1,
      this.addressLine2,
      this.area,
      this.direction,
      this.addressType,
      this.latitude,
      this.longitude,
      this.sId,
      this.postCode});

  factory Addresses.fromJson(Map<String, dynamic> json) =>
      _$AddressesFromJson(json);

  Map<String, dynamic> toJson() => _$AddressesToJson(this);

  Addresses copyWith({
    String? lable,
    String? locationName,
    String? locationDescription,
    String? addressLine1,
    String? addressLine2,
    String? area,
    String? direction,
    int? addressType,
    double? latitude,
    double? longitude,
    String? sId,
    int? postCode,
  }) {
    return Addresses(
      lable: lable ?? this.lable,
      locationName: locationName ?? this.locationName,
      locationDescription: locationDescription ?? this.locationDescription,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      area: area ?? this.area,
      direction: direction ?? this.direction,
      addressType: addressType ?? this.addressType,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      sId: sId ?? this.sId,
      postCode: postCode ?? this.postCode,
    );
  }
}

@JsonSerializable(includeIfNull: false)
class Advertisement {
  String? message;
  String? video;
  String? image;
  String? audio;

  Advertisement({
    this.message,
    this.video,
    this.image,
    this.audio,
  });

  factory Advertisement.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class BusinessData {
  @JsonKey(name: 'id')
  final String id;
  final String userId;
  final String name;
  final String? profilePic;
  final String? bannerImage;
  List<PhotosVideoData> photos;
  List<BusinessWorkingHours> workingBusinessDays;
  int isTempClose;
  final String? image;
  final String? bio;
  final String? businessStatus;
  final String? designation;
  final WorkHour? workHours;
  final int isProfileComplete;
  final int isMobileVerified;
  final int isEmailVerified;
  final OptionalMobileNumber? optionalMobile;
  final CategoryName? businessCategory;
  final DocumentAddress? address;
  final Document? document;
  final List<ReferenceResponse>? reference;
  final Permissions? permissions;
  final Advertisement? advertisement;
  @JsonKey(name: 'isDeleted')
  final int isDeleted;
  @JsonKey(name: 'limit', defaultValue: 0)
  int? addEmpLimit;
  @JsonKey(name: 'used', defaultValue: 0)
  int? addEmpUsed;
  final String? rejectReason;
  final int? isApprove;

  /// 0: Pending, 1: Approve, 2: Reject
  final int? isDocsUpload;
  final int? docsUploadStatus;

  //Manage Type of Business Address Add or Update.
  final String? addressType;
  final OpenCloseBusiness? openCloseBusiness;

  BusinessData({
    required this.id,
    required this.userId,
    required this.name,
    this.profilePic,
    this.bannerImage,
    this.photos = const [],
    this.workingBusinessDays = const [],
    this.isTempClose = 0,
    this.businessCategory,
    this.designation,
    this.workHours,
    this.image,
    required this.isProfileComplete,
    this.isMobileVerified = 0,
    this.isEmailVerified = 0,
    this.isDeleted = 0,
    this.bio,
    this.optionalMobile,
    this.address,
    this.document,
    this.businessStatus,
    this.reference,
    this.permissions,
    this.advertisement,
    this.addressType,
    this.addEmpLimit,
    this.addEmpUsed,
    this.rejectReason,
    this.isApprove = 0,
    this.isDocsUpload = 0,
    this.docsUploadStatus = -1,
    this.openCloseBusiness,
  });

  factory BusinessData.fromJson(Map<String, dynamic> json) =>
      _$BusinessDataFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessDataToJson(this);

  BusinessData copyWith({
    String? id,
    String? userId,
    String? name,
    String? email,
    String? profilePic,
    String? bannerImage,
    String? image,
    List<PhotosVideoData>? photos,
    List<BusinessWorkingHours>? workingBusinessDays,
    int? isTempClose,
    String? mobile,
    String? bio,
    String? businessStatus,
    int? isProfileComplete,
    int? isMobileVerified,
    int? isEmailVerified,
    int? isDeleted,
    OptionalMobileNumber? optionalMobile,
    CategoryName? businessCategory,
    DocumentAddress? address,
    Document? document,
    List<ReferenceResponse>? reference,
    Permissions? permissions,
    Advertisement? advertisement,
    String? addressType,
    int? addEmpLimit,
    int? addEmpUsed,
    String? rejectReason,
    int? isApprove,
    int? docsUploadStatus,
    int? isDocsUpload,
    OpenCloseBusiness? openCloseBusiness,
  }) {
    return BusinessData(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        name: name ?? this.name,
        profilePic: profilePic ?? this.profilePic,
        bannerImage: bannerImage ?? this.bannerImage,
        photos: photos ?? this.photos,
        workingBusinessDays: workingBusinessDays ?? this.workingBusinessDays,
        isTempClose: isTempClose ?? this.isTempClose,
        image: image ?? this.image,
        bio: bio ?? this.bio,
        businessStatus: businessStatus ?? this.businessStatus,
        isProfileComplete: isProfileComplete ?? this.isProfileComplete,
        isMobileVerified: isMobileVerified ?? this.isMobileVerified,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        isDeleted: isDeleted ?? this.isDeleted,
        optionalMobile: optionalMobile ?? this.optionalMobile,
        businessCategory: businessCategory ?? this.businessCategory,
        address: address ?? this.address,
        document: document ?? this.document,
        reference: reference ?? this.reference,
        permissions: permissions ?? this.permissions,
        advertisement: advertisement ?? this.advertisement,
        addressType: addressType ?? this.addressType,
        addEmpLimit: addEmpLimit ?? this.addEmpLimit,
        addEmpUsed: addEmpUsed ?? this.addEmpUsed,
        rejectReason: rejectReason ?? this.rejectReason,
        isApprove: isApprove ?? this.isApprove,
        docsUploadStatus: docsUploadStatus ?? this.docsUploadStatus,
        isDocsUpload: isDocsUpload ?? this.isDocsUpload,
        openCloseBusiness: openCloseBusiness ?? this.openCloseBusiness);
  }
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class AddBusinessAddress {
  final String? businessName;
  final String? businessLocationName;
  final String? physicalAddress;
  final String? longitude;
  final String? latitude;
  final String? description;
  final String? email;
  final String? mobile;
  @JsonKey(name: "image")
  final String? profileImage;

  AddBusinessAddress({
    this.businessName,
    this.businessLocationName,
    this.physicalAddress,
    this.longitude,
    this.latitude,
    this.description,
    this.email,
    this.mobile,
    this.profileImage,
  });

  factory AddBusinessAddress.fromJson(Map<String, dynamic> json) =>
      _$AddBusinessAddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddBusinessAddressToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class SearchParam {
  final String? mobile;
  final String? businessName;
  final String? email;
  final String? physicalAddress;

  SearchParam({
    this.mobile,
    this.businessName,
    this.email,
    this.physicalAddress,
  });

  factory SearchParam.fromJson(Map<String, dynamic> json) =>
      _$SearchParamFromJson(json);

  Map<String, dynamic> toJson() => _$SearchParamToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class BusinessAddress {
  final Location? location;
  @JsonKey(name: "_id")
  final String? id;
  final String? userId;
  final String? businessId;
  final String? businessName;
  final String? businessLocationName;
  final String? physicalAddress;
  final String? image;
  final String? description;
  final String? email;
  final String? mobile;
  final List<BusinessWorkingHours> workingBusinessDays;
  int isTempClose;
  bool isExpanded;
  @JsonKey(name: "primaryAddress")
  bool primaryAddress;
  bool isAddressSelected;

  BusinessAddress(
      {this.id,
      this.location,
      this.userId,
      this.businessId,
      this.businessName,
      this.businessLocationName,
      this.physicalAddress,
      this.description,
      this.image,
      this.email,
      this.mobile,
      this.isTempClose = 0,
      this.workingBusinessDays = const [],
      this.primaryAddress = false,
      this.isExpanded = false,
      this.isAddressSelected = false});

  factory BusinessAddress.fromJson(Map<String, dynamic> json) =>
      _$BusinessAddressFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessAddressToJson(this);
}

// @JsonSerializable()
// class SyncContactData {
//   final List<String> contacts;
//
//   const SyncContactData({
//     required this.contacts,
//   });
//
//   factory SyncContactData.fromJson(Map<String, dynamic> json) => _$SyncContactDataFromJson(json);
//
//   Map<String, dynamic> toJson() => _$SyncContactDataToJson(this);
// }
//
// @JsonSerializable()
// class SyncContactDataResponse {
//   @JsonKey(name: '_id')
//   final String id;
//   final String mobile;
//   final String name;
//   final String? image;
//   @JsonKey(name: 'isLinked')
//   int isLinked;
//
//   SyncContactDataResponse({
//     required this.id,
//     required this.name,
//     this.image,
//     required this.mobile,
//     this.isLinked = 0,
//   });
//
//   factory SyncContactDataResponse.fromJson(Map<String, dynamic> json) => _$SyncContactDataResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$SyncContactDataResponseToJson(this);
// }
//
// @JsonSerializable()
// class RequestDataResponse {
//   final String id;
//   final String name;
//   final String? image;
//   final String mobile;
//   @JsonKey(name: "userName")
//   final String userName;
//
//   RequestDataResponse({
//     required this.id,
//     required this.name,
//     this.image,
//     required this.mobile,
//     required this.userName,
//   });
//
//   factory RequestDataResponse.fromJson(Map<String, dynamic> json) => _$RequestDataResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$RequestDataResponseToJson(this);
// }

@JsonSerializable(fieldRename: FieldRename.none)
class UserReferenceRequest {
  final String? userId;
  final String? requestId;
  final String? image;
  final String? userName;
  final String? mobile;
  final String? email;
  final String? name;
  final String? businessName;
  final int? endorsedType;
  int endorsed;
  final PermissionData? permissions;

  UserReferenceRequest({
    this.userId,
    this.requestId,
    this.businessName,
    this.mobile,
    this.email,
    this.image,
    this.name,
    this.userName,
    this.endorsedType,
    this.endorsed = 0,
    this.permissions,
  });

  factory UserReferenceRequest.fromJson(Map<String, dynamic> json) =>
      _$UserReferenceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UserReferenceRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class CategoryName {
  final String name;
  final String id;
  bool isSelected;

  CategoryName({this.id = '', this.name = '', this.isSelected = false});

  factory CategoryName.fromJson(Map<String, dynamic> json) =>
      _$CategoryNameFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryNameToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class MainCategory {
  final String name;
  final String id;
  final List<CategoryName>? child;

  MainCategory({
    this.id = '',
    this.name = '',
    required this.child,
  });

  factory MainCategory.fromJson(Map<String, dynamic> json) =>
      _$MainCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$MainCategoryToJson(this);
}

@JsonSerializable(includeIfNull: false)
class LocationDataReq {
  final double lat;
  final double long;
  final double range;
  @JsonKey(name: "skipId")
  final String? skipId;
  final String search;

  const LocationDataReq({
    required this.lat,
    required this.long,
    required this.range,
    required this.search,
    this.skipId,
  });

  factory LocationDataReq.fromJson(Map<String, dynamic> json) =>
      _$LocationDataReqFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDataReqToJson(this);
}

@JsonSerializable()
class ChatPermission {
  bool public;
  bool contact;
  bool marketing;

  ChatPermission(
      {this.public = true, this.contact = true, this.marketing = true});

  factory ChatPermission.fromJson(Map<String, dynamic> json) =>
      _$ChatPermissionFromJson(json);

  Map<String, dynamic> toJson() => _$ChatPermissionToJson(this);
}

@JsonSerializable()
class VisibilityPermission {
  bool picture;
  bool status;
  bool post;
  bool designation;
  @JsonKey(name: "enableNavigation")
  bool navigationLocation;

  VisibilityPermission(
      {this.picture = true,
      this.status = true,
      this.post = true,
      this.designation = true,
      this.navigationLocation = true});

  factory VisibilityPermission.fromJson(Map<String, dynamic> json) =>
      _$VisibilityPermissionFromJson(json);

  Map<String, dynamic> toJson() => _$VisibilityPermissionToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LocPermission {
  bool whileUsingApp;
  bool withLinkedContact;
  bool withPublic;
  bool notShared;

  LocPermission({
    this.whileUsingApp = false,
    this.withLinkedContact = false,
    this.withPublic = true,
    this.notShared = false,
  });

  factory LocPermission.fromJson(Map<String, dynamic> json) =>
      _$LocPermissionFromJson(json);

  Map<String, dynamic> toJson() => _$LocPermissionToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LocationBusinessData {
  final String? businessId;
  @JsonKey(name: "addressId")
  final String? businessAddressId;
  @JsonKey(name: "businessBio")
  final String? businessBio;
  final String businessUserId;
  final String businessName;
  final String? physicalAddress;
  final String? businessStatus;
  final String? image;
  final String? email;
  final String? mobile;
  final LocationData location;
  final double distance;

  @JsonKey(name: "trustLevel")
  final double trustLevel;
  int status;
  final BusinessCategoryData? category;
  final int contact;
  bool selfAsContact;
  @JsonKey(name: "chatPermission")
  ChatPermission? chatPermission;

  @JsonKey(name: "visibility")
  VisibilityPermission? visibility;
  @JsonKey(name: "locationPermission")
  LocPermission? locationPermission;

  @JsonKey(name: 'employee')
  LocationsEmployees? employees;
  OpenCloseBusiness? openCloseBusiness;
  int? businessIsApprove;

  LocationBusinessData({
    required this.businessId,
    required this.businessUserId,
    this.businessBio,
    required this.businessName,
    this.physicalAddress,
    this.businessAddressId,
    this.businessStatus,
    required this.category,
    this.image,
    this.email,
    this.mobile,
    required this.location,
    required this.distance,
    this.trustLevel = 0.0,
    this.status = 0,
    this.contact = 0,
    this.employees,
    this.selfAsContact = false,
    required this.chatPermission,
    required this.visibility,
    required this.locationPermission,
    this.openCloseBusiness,
    this.businessIsApprove,
  });

  factory LocationBusinessData.fromJson(Map<String, dynamic> json) =>
      _$LocationBusinessDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationBusinessDataToJson(this);
}

@JsonSerializable()
class BusinessCategoryData {
  @JsonKey(name: "_id")
  final String? id;
  final String? name;
  final String? image;
  bool isSelected;

  BusinessCategoryData({
    required this.id,
    required this.name,
    this.image,
    this.isSelected = false,
  });

  factory BusinessCategoryData.fromJson(Map<String, dynamic> json) =>
      _$BusinessCategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessCategoryDataToJson(this);
}

@JsonSerializable()
class BusinessSubjectCategoryData {
  @JsonKey(name: "_id")
  final String? id;
  final String? name;
  bool isSelected;

  BusinessSubjectCategoryData({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  factory BusinessSubjectCategoryData.fromJson(Map<String, dynamic> json) =>
      _$BusinessSubjectCategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessSubjectCategoryDataToJson(this);
}

class LocationBothData {
  final String id;
  final String? businessUserId;
  final String? invitedUserId;
  final String? businessBio;
  final String address;
  final LocationData location;
  final String image;
  final String name;
  final String userStatus;
  final String? fullName;
  final String? eventBusinessName;
  final String? eventName;
  final String? eventImage;
  final VideoResponse? eventVideo;
  final String? eventDescription;
  final String? eventDate;
  final String? eventTime;
  final String? colorCode;
  final String? eventId;
  final num distance;
  final String startDateTime;
  final String endDateTime;
  final List<EventDateTimeData> eventDates;
  int eventDuration;
  int eventNoOfGuest;
  int eventVisibility;
  int eventIsCancel;
  int eventIsDelete;
  int status;
  int invitedStatus;
  int interestedUserCount;
  int rsvpUserCount;
  bool isBusiness;
  bool isGoogle;
  bool isEmployee;
  final double trustLevel;
  int contact;
  @JsonKey(name: 'employees')
  LocationsEmployees? employees;
  String? businessAddressId;
  @JsonKey(name: "chatPermission")
  ChatPermission? chatPermission;

  @JsonKey(name: "visibility")
  VisibilityPermission? visibility;
  @JsonKey(name: "locationPermission")
  LocPermission? locationPermission;
  DesignationData? designation;

  bool selfAsContact;
  bool online;

  String? description;
  bool? private;
  List<String>? members;
  List<String>? admins;
  CreatedBy? createdBy;
  AddressData? addressData;
  bool isGroup;
  bool isEvent;
  final String chatId;
  String? mobile;
  String? email;
  String? website;
  String rsvpDate;
  Map<String, dynamic>? current_opening_hours;
  OpenCloseBusiness? openCloseBusiness;
  int? businessIsApprove;

  LocationBothData({
    required this.id,
    this.businessUserId,
    this.invitedUserId,
    this.businessBio,
    this.designation,
    required this.address,
    required this.location,
    required this.image,
    required this.name,
    required this.userStatus,
    this.fullName,
    this.eventBusinessName,
    this.rsvpDate = "",
    this.startDateTime = "",
    this.endDateTime = "",
    this.eventDates = const [],
    this.eventName,
    this.eventImage,
    this.eventVideo,
    this.eventDescription,
    this.eventDate,
    this.eventTime,
    this.eventDuration = 3,
    this.eventNoOfGuest = 0,
    this.eventVisibility = 0,
    this.eventIsCancel = 0,
    this.eventIsDelete = 0,
    this.colorCode,
    this.eventId,
    required this.distance,
    this.status = 0,
    this.invitedStatus = -1,
    this.interestedUserCount = 0,
    this.rsvpUserCount = 0,
    this.trustLevel = 0.0,
    this.isBusiness = false,
    this.isEmployee = false,
    this.isGoogle = false,
    this.contact = 0,
    this.selfAsContact = false,
    this.online = false,
    this.employees,
    this.businessAddressId,
    this.description,
    this.private,
    this.members,
    this.admins,
    this.createdBy,
    this.addressData,
    this.isGroup = false,
    this.isEvent = false,
    this.chatId = "",
    required this.chatPermission,
    required this.visibility,
    required this.locationPermission,
    this.mobile,
    this.email,
    this.website,
    this.current_opening_hours,
    this.openCloseBusiness,
    this.businessIsApprove,
  });

  LocationBothData copyWith({
    String? id,
    String? businessUserId,
    String? invitedUserId,
    String? businessBio,
    String? address,
    LocationData? location,
    String? image,
    String? name,
    String? userStatus,
    String? fullName,
    String? eventBusinessName,
    String? eventName,
    String? eventImage,
    VideoResponse? eventVideo,
    String? eventDescription,
    String? eventDate,
    String? eventTime,
    String? colorCode,
    String? eventId,
    double? distance,
    String? startDateTime,
    String? endDateTime,
    List<EventDateTimeData>? eventDates,
    int? eventDuration,
    int? eventNoOfGuest,
    int? eventVisibility,
    int? eventIsCancel,
    int? eventIsDelete,
    int? status,
    int? invitedStatus,
    int? interestedUserCount,
    int? rsvpUserCount,
    bool? isBusiness,
    bool? isGoogle,
    bool? isEmployee,
    double? trustLevel,
    int? contact,
    LocationsEmployees? employees,
    String? businessAddressId,
    ChatPermission? chatPermission,
    VisibilityPermission? visibility,
    LocPermission? locationPermission,
    DesignationData? designation,
    bool? selfAsContact,
    bool? online,
    String? description,
    bool? private,
    List<String>? members,
    List<String>? admins,
    CreatedBy? createdBy,
    AddressData? addressData,
    bool? isGroup,
    bool? isEvent,
    String? chatId,
    String? mobile,
    String? email,
    String? website,
    Map<String, dynamic>? current_opening_hours,
    OpenCloseBusiness? openCloseBusiness,
    int? businessIsApprove,
  }) {
    return LocationBothData(
        id: id ?? this.id,
        businessUserId: businessUserId ?? this.businessUserId,
        invitedUserId: invitedUserId ?? this.invitedUserId,
        businessBio: businessBio ?? this.businessBio,
        address: address ?? this.address,
        location: location ?? this.location,
        image: image ?? this.image,
        name: name ?? this.name,
        userStatus: userStatus ?? this.userStatus,
        fullName: fullName ?? this.fullName,
        eventBusinessName: eventBusinessName ?? this.eventBusinessName,
        eventName: eventName ?? this.eventName,
        eventImage: eventImage ?? this.eventImage,
        eventVideo: eventVideo ?? this.eventVideo,
        eventDescription: eventDescription ?? this.eventDescription,
        eventDate: eventDate ?? this.eventDate,
        eventTime: eventTime ?? this.eventTime,
        colorCode: colorCode ?? this.colorCode,
        eventId: eventId ?? this.eventId,
        distance: distance ?? this.distance,
        startDateTime: startDateTime ?? this.startDateTime,
        endDateTime: endDateTime ?? this.endDateTime,
        eventDates: eventDates ?? this.eventDates,
        eventDuration: eventDuration ?? this.eventDuration,
        eventNoOfGuest: eventNoOfGuest ?? this.eventNoOfGuest,
        eventVisibility: eventVisibility ?? this.eventVisibility,
        eventIsCancel: eventIsCancel ?? this.eventIsCancel,
        eventIsDelete: eventIsDelete ?? this.eventIsDelete,
        status: status ?? this.status,
        invitedStatus: invitedStatus ?? this.invitedStatus,
        interestedUserCount: interestedUserCount ?? this.interestedUserCount,
        rsvpUserCount: rsvpUserCount ?? this.rsvpUserCount,
        isBusiness: isBusiness ?? this.isBusiness,
        isGoogle: isGoogle ?? this.isGoogle,
        isEmployee: isEmployee ?? this.isEmployee,
        trustLevel: trustLevel ?? this.trustLevel,
        contact: contact ?? this.contact,
        employees: employees ?? this.employees,
        businessAddressId: businessAddressId ?? this.businessAddressId,
        chatPermission: chatPermission ?? this.chatPermission,
        visibility: visibility ?? this.visibility,
        locationPermission: locationPermission ?? this.locationPermission,
        designation: designation ?? this.designation,
        selfAsContact: selfAsContact ?? this.selfAsContact,
        online: online ?? this.online,
        description: description ?? this.description,
        private: private ?? this.private,
        members: members ?? this.members,
        admins: admins ?? this.admins,
        createdBy: createdBy ?? this.createdBy,
        addressData: addressData ?? this.addressData,
        isGroup: isGroup ?? this.isGroup,
        isEvent: isEvent ?? this.isEvent,
        chatId: chatId ?? this.chatId,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        website: website ?? this.website,
        current_opening_hours:
            current_opening_hours ?? this.current_opening_hours,
        openCloseBusiness: openCloseBusiness ?? this.openCloseBusiness,
        businessIsApprove: businessIsApprove ?? this.businessIsApprove);
  }
}

@JsonSerializable()
class LocationUserData {
  @JsonKey(name: "userId")
  final String userId;
  final String? address;
  final LocationData location;
  @JsonKey(name: "profilePic")
  final String? profilePic;
  @JsonKey(name: "userStatus")
  final String? userStatus;
  @JsonKey(name: "fullName")
  final String? fullName;
  String? name;
  String? email;
  String? mobile;
  final double distance;
  int status;
  @JsonKey(name: "trustLevel")
  final double trustLevel;
  int contact;
  bool online;
  @JsonKey(name: 'employee')
  LocationsEmployees? employees;
  @JsonKey(name: "chatPermission")
  ChatPermission? chatPermission;
  @JsonKey(name: "visibility")
  VisibilityPermission? visibility;
  @JsonKey(name: "locationPermission")
  LocPermission? locationPermission;
  DesignationData? designation;

  bool selfAsContact;

  LocationUserData({
    required this.userId,
    required this.address,
    required this.location,
    this.profilePic,
    this.userStatus,
    this.fullName,
    this.name,
    this.email,
    this.mobile,
    required this.distance,
    this.status = 0,
    this.trustLevel = 0.0,
    this.contact = 0,
    this.online = false,
    this.selfAsContact = false,
    this.chatPermission,
    this.visibility,
    this.employees,
    this.locationPermission,
    this.designation,
  });

  factory LocationUserData.fromJson(Map<String, dynamic> json) =>
      _$LocationUserDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationUserDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LocationsEmployees {
  final String? businessId;
  final String? categoryId;
  final String? businessName;
  final String? businessLocationName;
  final LocationData? businessLocation;
  final String? designation;
  @JsonKey(name: "workHours")
  final WorkHour? workHour;
  @JsonKey(name: "workDays")
  final List<String> workDays;

  LocationsEmployees({
    this.businessId,
    this.categoryId,
    this.businessName,
    this.businessLocationName,
    this.businessLocation,
    this.designation,
    this.workHour,
    this.workDays = const [],
  });

  factory LocationsEmployees.fromJson(Map<String, dynamic> json) =>
      _$LocationsEmployeesFromJson(json);

  Map<String, dynamic> toJson() => _$LocationsEmployeesToJson(this);
}

@JsonSerializable()
class LocationData {
  final String type;
  final List<double> coordinates;

  const LocationData({
    this.type = "",
    required this.coordinates,
  });

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EmployeeHomeData {
  /*{
  "userId": "62e22d1f4545f238f07a7f4c",
  "userName": "dixit",
  "image": null,
  "location": null
  }*/

  final String userId;
  final String? userName;
  final String? fullName;
  final String? image;
  final int creator;
  final LocationData? location;
  final PermissionData? permission;

  const EmployeeHomeData({
    required this.userId,
    required this.userName,
    this.fullName,
    this.image,
    this.creator = 0,
    this.location,
    this.permission,
  });

  factory EmployeeHomeData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeHomeDataFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeHomeDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class UserSuggestionModel {
  @JsonKey(name: "_id")
  final String? id;
  final String? fullName;
  final String? name;
  final String? profilePic;
  final int employeeStatus;
  final PermissionData? permissions;

  const UserSuggestionModel({
    this.name,
    this.fullName,
    this.id,
    this.profilePic,
    this.employeeStatus = 0,
    this.permissions,
  });

  factory UserSuggestionModel.fromJson(Map<String, dynamic> json) =>
      _$UserSuggestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserSuggestionModelToJson(this);

  @override
  String toString() {
    return 'UserSuggestionModel{id: $id, fullName: $fullName, name: $name, profilePic: $profilePic, employeeStatus: $employeeStatus, permissions: $permissions}';
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class OtherBusinessDataResponse {
  final String id;
  final String userId;
  final String? name;
  final String? image;
  final String? bio;
  final String? userStatus;
  final String? businessStatus;
  final String? categoryId;
  final int friendStatus;
  final int linkedUserCount;
  final int contact;
  final DocumentAddress? address;
  final PermissionData? permissions;
  final LocationData? location;
  @JsonKey(name: 'bannerImage')
  final String? bannerImage;
  @JsonKey(name: 'photos')
  final List<PhotosVideoData>? photos;
  @JsonKey(name: 'followerBusinessCount')
  final int followerBusinessCount;
  @JsonKey(name: 'isFollowBusiness')
  final int isFollowBusiness;
  @JsonKey(name: 'isFollowBusinesss')
  final List isFollowBusinesss;
  @JsonKey(name: 'docsUploadStatus')
  final int docsUploadStatus;
  @JsonKey(name: 'isFollow')
  final int isFollow;
  final OpenCloseBusiness? openCloseBusiness;
  final List<BusinessWorkingHours> workingBusinessDays;
  final int isTempClose;
  final int? businessIsApprove;

  const OtherBusinessDataResponse({
    required this.id,
    required this.userId,
    this.name,
    this.permissions,
    this.image,
    this.userStatus,
    this.bio,
    this.businessStatus,
    this.categoryId,
    this.location,
    this.address,
    this.openCloseBusiness,
    this.friendStatus = 0,
    this.linkedUserCount = 0,
    this.contact = 0,
    this.bannerImage = "",
    this.photos = const [],
    this.workingBusinessDays = const [],
    this.followerBusinessCount = 0,
    this.isFollowBusiness = 0,
    this.isFollowBusinesss = const [],
    this.isFollow = 0,
    this.isTempClose = 0,
    this.businessIsApprove,
    this.docsUploadStatus = -1,
  });

  factory OtherBusinessDataResponse.fromJson(Map<String, dynamic> json) =>
      _$OtherBusinessDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OtherBusinessDataResponseToJson(this);
}

class OtherDataResponse {
  final String userId;
  final String? ownerId;
  final String? name;
  final String? profilePic;
  final String? bio;
  final String? userStatus;
  final String? categoryId;
  final double trust;
  final int linkedUserCount;
  int friendStatus;
  final int postCount;
  final int eventsCount;
  final int contact;
  final String? address;
  final String? addressId;
  final LocationsEmployees? employee;
  bool isSelectedAddress;
  final PermissionData? permissionData;
  final LocationData? location;
  final DesignationData? designationData;
  final String bannerImage;
  List<PhotosVideoData> photos;
  final List<BusinessWorkingHours> workingBusinessDays;
  int isTempClose;
  final int followerBusinessCount;
  final int followers;
  final int following;
  final int isFollowBusiness;
  final List isFollowBusinesss;
  final int isFollow;
  final String? businessId;
  final OpenCloseBusiness? openCloseBusiness;
  final int? businessIsApprove;
  final int? docsUploadStatus;

  OtherDataResponse({
    required this.userId,
    this.ownerId,
    this.name,
    this.profilePic,
    this.location,
    this.designationData,
    this.categoryId,
    this.bio,
    this.userStatus,
    this.trust = 0,
    this.linkedUserCount = 0,
    this.friendStatus = 0,
    this.postCount = 0,
    this.contact = 0,
    this.eventsCount = 0,
    this.address,
    this.addressId,
    this.permissionData,
    this.employee,
    this.isSelectedAddress = false,
    this.bannerImage = "",
    this.photos = const [],
    this.workingBusinessDays = const [],
    this.followerBusinessCount = 0,
    this.followers = 0,
    this.following = 0,
    this.isFollowBusiness = 0,
    this.isFollowBusinesss = const [],
    this.isFollow = 0,
    this.isTempClose = 0,
    this.businessId,
    this.openCloseBusiness,
    this.businessIsApprove,
    this.docsUploadStatus = -1,
  });

  OtherDataResponse copyWith({
    String? userId,
    String? ownerId,
    String? name,
    String? profilePic,
    String? bio,
    String? categoryId,
    String? userStatus,
    double? trust,
    int? linkedUserCount,
    int? friendStatus,
    int? postCount,
    int? eventsCount,
    int? contact,
    String? address,
    String? addressId,
    LocationsEmployees? employee,
    bool? isSelectedAddress,
    PermissionData? permissionData,
    LocationData? location,
    DesignationData? designationData,
    String? bannerImage,
    List<PhotosVideoData>? photos,
    List<BusinessWorkingHours>? workingBusinessDays,
    int? isTempClose,
    int? followerBusinessCount,
    int? followers,
    int? following,
    int? isFollowBusiness,
    List? isFollowBusinesss,
    int? isFollow,
    String? businessId,
    OpenCloseBusiness? openCloseBusiness,
    int? businessIsApprove,
    int? docsUploadStatus,
  }) {
    return OtherDataResponse(
      userId: userId ?? this.userId,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      profilePic: profilePic ?? this.profilePic,
      bio: bio ?? this.bio,
      userStatus: userStatus ?? this.userStatus,
      trust: trust ?? this.trust,
      linkedUserCount: linkedUserCount ?? this.linkedUserCount,
      friendStatus: friendStatus ?? this.friendStatus,
      postCount: postCount ?? this.postCount,
      eventsCount: eventsCount ?? this.eventsCount,
      contact: contact ?? this.contact,
      address: address ?? this.address,
      addressId: addressId ?? this.addressId,
      employee: employee ?? this.employee,
      isSelectedAddress: isSelectedAddress ?? this.isSelectedAddress,
      permissionData: permissionData ?? this.permissionData,
      location: location ?? this.location,
      designationData: designationData ?? this.designationData,
      bannerImage: bannerImage ?? this.bannerImage,
      photos: photos ?? this.photos,
      workingBusinessDays: workingBusinessDays ?? this.workingBusinessDays,
      followerBusinessCount:
          followerBusinessCount ?? this.followerBusinessCount,
      isTempClose: isTempClose ?? this.isTempClose,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      isFollowBusiness: isFollowBusiness ?? this.isFollowBusiness,
      isFollowBusinesss: isFollowBusinesss ?? this.isFollowBusinesss,
      isFollow: isFollow ?? this.isFollow,
      businessId: businessId ?? this.businessId,
      openCloseBusiness: openCloseBusiness ?? this.openCloseBusiness,
      businessIsApprove: businessIsApprove ?? this.businessIsApprove,
      docsUploadStatus: docsUploadStatus ?? this.docsUploadStatus,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class PermissionData {
  final LocPermission location;
  final VisibilityPermission visibility;
  final ChatPermission acceptMessage;
  final DesignationData? designation;
  @JsonKey(name: 'profilePicture')
  final int profilePicturePermission;
  @JsonKey(name: 'bannerImg')
  final int bannerImgPermission;

  const PermissionData({
    required this.location,
    required this.visibility,
    required this.acceptMessage,
    this.designation,
    this.profilePicturePermission = 0,
    this.bannerImgPermission = 0,
  });

  factory PermissionData.fromJson(Map<String, dynamic> json) =>
      _$PermissionDataFromJson(json);

  Map<String, dynamic> toJson() => _$PermissionDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class OtherUserDataResponse {
  @JsonKey(defaultValue: "")
  final String? userId;
  final String? name;
  final String? fullName;
  final String? profilePic;
  final String? bio;
  final String? userStatus;
  final double trust;
  final int linkedUserCount;
  final int linkedBusinessCount;
  int friendStatus;
  final int postCount;
  final int eventsCount;
  final int contact;
  final String? address;
  final LocationsEmployees? employee;
  @JsonKey(name: "chatPermission")
  ChatPermission chatPermission;
  @JsonKey(name: "visibility")
  VisibilityPermission visibility;
  @JsonKey(name: "locationPermission")
  LocPermission locationPermission;
  final LocationData? location;
  final DesignationData? designation;
  @JsonKey(name: 'bannerImage')
  final String? bannerImage;
  @JsonKey(name: 'photos')
  final List<PhotosVideoData>? photos;
  @JsonKey(name: 'followerUserCount')
  final int followers;
  @JsonKey(name: 'followingUserCount')
  final int following;
  @JsonKey(name: 'isFollowBusiness')
  final int isFollowBusiness;
  @JsonKey(name: 'isFollowBusinesss')
  final int docsUploadStatus;
  @JsonKey(name: 'docsUploadStatus')
  final List isFollowBusinesss;
  @JsonKey(name: 'isFollow')
  final int isFollow;
  @JsonKey(name: 'profilePicture')
  final int profilePicturePermission;
  @JsonKey(name: 'bannerImg')
  final int bannerImgPermission;

  OtherUserDataResponse({
    required this.userId,
    required this.chatPermission,
    required this.visibility,
    required this.locationPermission,
    this.employee,
    this.location,
    this.designation,
    this.name,
    this.fullName,
    this.profilePic,
    this.bio,
    this.userStatus,
    this.trust = 0,
    this.linkedUserCount = 0,
    this.linkedBusinessCount = 0,
    this.profilePicturePermission = 0,
    this.bannerImgPermission = 0,
    this.friendStatus = 0,
    this.postCount = 0,
    this.eventsCount = 0,
    this.contact = 0,
    this.address,
    this.bannerImage = "",
    this.photos = const [],
    this.followers = 0,
    this.following = 0,
    this.isFollowBusiness = 0,
    this.docsUploadStatus = 0,
    this.isFollowBusinesss = const [],
    this.isFollow = 0,
  });

  factory OtherUserDataResponse.fromJson(Map<String, dynamic> json) =>
      _$OtherUserDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OtherUserDataResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddEmployeeRequest {
  final String designation;
  final String employeeId;
  final String businessBranch;
  final WorkHour workHours;

  final List<String> workDays;

  AddEmployeeRequest(
      {required this.designation,
      required this.employeeId,
      required this.businessBranch,
      required this.workHours,
      this.workDays = const []});

  factory AddEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$AddEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddEmployeeRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class WorkHour {
  final String? startTime;
  final String? endTime;

  WorkHour({
    this.startTime,
    this.endTime,
  });

  factory WorkHour.fromJson(Map<String, dynamic> json) =>
      _$WorkHourFromJson(json);

  Map<String, dynamic> toJson() => _$WorkHourToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class OpenCloseBusiness {
  final String? closeTime;
  final String? openTime;

  const OpenCloseBusiness({
    this.openTime,
    this.closeTime,
  });

  factory OpenCloseBusiness.fromJson(Map<String, dynamic> json) =>
      _$OpenCloseBusinessFromJson(json);

  Map<String, dynamic> toJson() => _$OpenCloseBusinessToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddEmployeeResponse {
  @JsonKey(name: "_id")
  final String? id;
  final String? userId;
  final String? businessId;
  final String? image;
  final String? fullName;
  final String? userName;
  final String? employeeId;
  final String? designation;
  final WorkHour? workHours;
  final List<String> workDays;
  final double? trustLevel;
  final String? rejectReason;
  final String? businessBranch;
  final String? businessName;
  final String? businessLocationName;
  final UnavailableRequestData? unavailableRequest;
  final bool isFromEmployee;
  bool isSelect;

  int? authorized;
  int? available;
  int status; // Employee Status : 1 - Pending, 2 - Accepted, 3 - Rejected
  final PermissionData? permissions;
  final int creator;

  AddEmployeeResponse(
      {this.id,
      this.userId,
      this.businessId,
      this.image,
      this.fullName,
      this.userName,
      this.employeeId,
      this.designation,
      this.workHours,
      this.workDays = const [],
      this.rejectReason,
      this.businessBranch,
      this.businessName,
      this.businessLocationName,
      this.unavailableRequest,
      this.trustLevel = 0,
      this.authorized = 0,
      this.available = 0,
      this.status = 0,
      this.creator = 0,
      this.isFromEmployee = false,
      this.isSelect = false,
      this.permissions});

  factory AddEmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$AddEmployeeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AddEmployeeResponseToJson(this);

  AddEmployeeResponse copyWith({
    String? id,
    String? userId,
    String? businessId,
    String? image,
    String? fullName,
    String? userName,
    String? employeeId,
    String? designation,
    WorkHour? workHours,
    double? trustLevel,
    String? rejectReason,
    String? businessBranch,
    String? businessName,
    String? businessLocationName,
    UnavailableRequestData? unavailableRequest,
    bool? isFromEmployee,
    int? authorized,
    int? available,
    int? status,
    List<String>? workDays,
    PermissionData? permissions,
    int? creator,
    bool? isSelect,
  }) {
    return AddEmployeeResponse(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        businessId: businessId ?? this.businessId,
        image: image ?? this.image,
        fullName: fullName ?? this.fullName,
        userName: userName ?? this.userName,
        employeeId: employeeId ?? this.employeeId,
        designation: designation ?? this.designation,
        workHours: workHours ?? this.workHours,
        trustLevel: trustLevel ?? this.trustLevel,
        rejectReason: rejectReason ?? this.rejectReason,
        businessBranch: businessBranch ?? this.businessBranch,
        businessName: businessName ?? this.businessName,
        businessLocationName: businessLocationName ?? this.businessLocationName,
        unavailableRequest: unavailableRequest ?? this.unavailableRequest,
        isFromEmployee: isFromEmployee ?? this.isFromEmployee,
        authorized: authorized ?? this.authorized,
        available: available ?? this.available,
        status: status ?? this.status,
        permissions: permissions ?? this.permissions,
        creator: creator ?? this.creator,
        workDays: workDays ?? this.workDays,
        isSelect: isSelect ?? this.isSelect);
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class UnavailableRequestData {
  final String? startDate;
  final String? endDate;
  final String? reason;
  final int?
      requestStatus; // 0 - Pending, 1 - Accepted, 2 - Rejected, 3 - null ( Default )

  const UnavailableRequestData({
    this.startDate,
    this.endDate,
    this.reason,
    this.requestStatus,
  });

  factory UnavailableRequestData.fromJson(Map<String, dynamic> json) =>
      _$UnavailableRequestDataFromJson(json);

  Map<String, dynamic> toJson() => _$UnavailableRequestDataToJson(this);

  UnavailableRequestData copyWith({
    String? startDate,
    String? endDate,
    String? reason,
    int? requestStatus,
  }) {
    return UnavailableRequestData(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      reason: reason ?? this.reason,
      requestStatus: requestStatus ?? this.requestStatus,
    );
  }
}

@JsonSerializable()
class LocationInterval {
  final double longitude;
  final double latitude;

  const LocationInterval({
    required this.longitude,
    required this.latitude,
  });

  factory LocationInterval.fromJson(Map<String, dynamic> json) =>
      _$LocationIntervalFromJson(json);

  Map<String, dynamic> toJson() => _$LocationIntervalToJson(this);
}

@JsonSerializable()
class LocationIntervalRequest {
  final LocationInterval? location;
  final String? address;

  const LocationIntervalRequest({
    this.location,
    this.address,
  });

  factory LocationIntervalRequest.fromJson(Map<String, dynamic> json) =>
      _$LocationIntervalRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LocationIntervalRequestToJson(this);
}

@JsonSerializable()
class BusinessListData {
  List<BusinessListModel> businessListModel;

  BusinessListData({
    required this.businessListModel,
  });

  factory BusinessListData.fromJson(Map<String, dynamic> json) =>
      _$BusinessListDataFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessListDataToJson(this);

  BusinessListData copyWith({
    List<BusinessListModel>? businessListModel,
  }) {
    return BusinessListData(
      businessListModel: businessListModel ?? this.businessListModel,
    );
  }
}

@JsonSerializable(includeIfNull: false, fieldRename: FieldRename.none)
class InactiveRequest {
  final int status;
  final String? endDate;

  const InactiveRequest({
    required this.status,
    this.endDate,
  });

  factory InactiveRequest.fromJson(Map<String, dynamic> json) =>
      _$InactiveRequestFromJson(json);

  Map<String, dynamic> toJson() => _$InactiveRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class HomeAddressRequest {
  final HomeAddressData address;
  final HomeAddressData? temporaryAddress;

  const HomeAddressRequest({
    required this.address,
    this.temporaryAddress,
  });

  factory HomeAddressRequest.fromJson(Map<String, dynamic> json) =>
      _$HomeAddressRequestFromJson(json);

  Map<String, dynamic> toJson() => _$HomeAddressRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class HomeAddressData {
  final String name;
  final double? longitude;
  final double? latitude;

  const HomeAddressData({
    required this.name,
    this.longitude,
    this.latitude,
  });

  factory HomeAddressData.fromJson(Map<String, dynamic> json) =>
      _$HomeAddressDataFromJson(json);

  Map<String, dynamic> toJson() => _$HomeAddressDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class SelfieVerifyRequest {
  final String idVerifySelfie;

  const SelfieVerifyRequest({
    required this.idVerifySelfie,
  });

  factory SelfieVerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$SelfieVerifyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SelfieVerifyRequestToJson(this);
}

@JsonSerializable()
class EmployeeRequest {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "businessId")
  final String businessId;
  @JsonKey(name: "fullName")
  final String fullName;
  @JsonKey(name: "businessName")
  final String? businessName;
  final String? designation;
  @JsonKey(name: "workHours")
  WorkHour? workHours;
  @JsonKey(name: "workDays")
  final List<String> workDays;
  @JsonKey(name: "businessLocationName")
  final String? businessLocationName;
  @JsonKey(name: "businessBranch")
  final String? businessBranch;
  final String? image;
  final int authorized;
  final int available;
  int status;
  bool isSelected;
  final PermissionData? permissions;
  @JsonKey(name: "unavailableRequest")
  final UnavailableRequestData? unavailableRequest;

  factory EmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$EmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeRequestToJson(this);

  EmployeeRequest({
    required this.id,
    required this.businessId,
    required this.fullName,
    this.businessName,
    this.designation,
    this.workHours,
    this.isSelected = false,
    this.businessLocationName,
    this.businessBranch,
    this.image,
    required this.authorized,
    required this.available,
    required this.status,
    this.workDays = const [],
    this.permissions,
    this.unavailableRequest,
  });

  EmployeeRequest copyWith({
    String? id,
    String? businessId,
    String? fullName,
    String? businessName,
    String? designation,
    WorkHour? workHours,
    List<String>? workDays,
    String? businessLocationName,
    String? businessBranch,
    String? image,
    int? authorized,
    int? available,
    int? status,
    bool? isSelected,
    PermissionData? permissions,
    UnavailableRequestData? unavailableRequest,
  }) {
    return EmployeeRequest(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      fullName: fullName ?? this.fullName,
      businessName: businessName ?? this.businessName,
      designation: designation ?? this.designation,
      workHours: workHours ?? this.workHours,
      workDays: workDays ?? this.workDays,
      businessLocationName: businessLocationName ?? this.businessLocationName,
      businessBranch: businessBranch ?? this.businessBranch,
      image: image ?? this.image,
      authorized: authorized ?? this.authorized,
      available: available ?? this.available,
      status: status ?? this.status,
      isSelected: isSelected ?? this.isSelected,
      permissions: permissions ?? this.permissions,
      unavailableRequest: unavailableRequest ?? this.unavailableRequest,
    );
  }
}

@JsonSerializable()
class UpdateBusinessAddress {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'businessName')
  final String? businessName;
  @JsonKey(name: 'businessLocationName')
  final String? businessLocationAddress;
  @JsonKey(name: 'physicalAddress')
  final String? physicalAddress;
  @JsonKey(name: 'longitude')
  final double? longitude;
  @JsonKey(name: 'latitude')
  final double? latitude;
  @JsonKey(name: 'description')
  final String? description;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'mobile')
  final String? mobile;
  @JsonKey(name: 'image')
  final String? profileImage;

  UpdateBusinessAddress({
    this.id,
    this.businessName,
    this.businessLocationAddress,
    this.physicalAddress,
    this.longitude,
    this.latitude,
    this.description,
    this.email,
    this.mobile,
    this.profileImage,
  });

  factory UpdateBusinessAddress.fromJson(Map<String, dynamic> json) =>
      _$UpdateBusinessAddressFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateBusinessAddressToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EmployeeAcceptRejectRequest {
  final String id;
  final int status;
  final String? rejectReason;

  const EmployeeAcceptRejectRequest({
    required this.id,
    required this.status,
    this.rejectReason,
  });

  factory EmployeeAcceptRejectRequest.fromJson(Map<String, dynamic> json) =>
      _$EmployeeAcceptRejectRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeAcceptRejectRequestToJson(this);
}

@JsonSerializable()
class ChangeMobileEmailRequest {
  final int device;
  final int choice;
  final String? otp;
  final String? token;
  @JsonKey(name: "businessId")
  final String? businessId;
  @JsonKey(name: "userName")
  final Map<dynamic, dynamic> username;

  const ChangeMobileEmailRequest({
    required this.device,
    required this.username,
    this.otp,
    this.token,
    this.businessId,
    this.choice = 0,
  });

  factory ChangeMobileEmailRequest.fromJson(Map<String, dynamic> json) =>
      _$ChangeMobileEmailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeMobileEmailRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class BulkAddressRequest {
  List<AddressDetailsRequest> addressDetails;

  BulkAddressRequest({required this.addressDetails});

  factory BulkAddressRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkAddressRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BulkAddressRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddressDetailsRequest {
  final String businessName;
  final String businessLocationName;
  final String physicalAddress;
  final String description;
  final String email;
  final String mobile;
  final double latitude;
  final double longitude;

  AddressDetailsRequest(
      {required this.businessName,
      required this.businessLocationName,
      required this.physicalAddress,
      required this.description,
      required this.email,
      required this.mobile,
      required this.latitude,
      required this.longitude});

  factory AddressDetailsRequest.fromJson(Map<String, dynamic> json) =>
      _$AddressDetailsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddressDetailsRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class VerifyBusinessRequest {
  final String? otp;
  final String businessId;
  final String? email;
  final String? mobile;
  final String? token;
  final int device;
  final int? choice;
  final Map<dynamic, dynamic>? userName;

  const VerifyBusinessRequest({
    this.otp,
    required this.businessId,
    required this.device,
    this.choice,
    this.email,
    this.mobile,
    this.token,
    this.userName,
  });

  factory VerifyBusinessRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyBusinessRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyBusinessRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class OptionalMobileRequest {
  final int device;
  final Map<dynamic, dynamic>? userName;
  final String? otp;
  final String? token;
  final String? businessId;
  final int? mobileType;

  const OptionalMobileRequest({
    required this.device,
    this.userName,
    this.otp,
    this.token,
    this.businessId,
    this.mobileType,
  });

  factory OptionalMobileRequest.fromJson(Map<String, dynamic> json) =>
      _$OptionalMobileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OptionalMobileRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ImagePic {
  final String? profilePic;

  const ImagePic({
    this.profilePic,
  });

  factory ImagePic.fromJson(Map<String, dynamic> json) =>
      _$ImagePicFromJson(json);

  Map<String, dynamic> toJson() => _$ImagePicToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ParentGuardianData {
  final ImagePic? image;
  @JsonKey(name: "_id")
  final String id;
  final String? fullName;
  final String? userName;
  final String? bio;
  final int isProfileComplete;

  const ParentGuardianData({
    this.image,
    required this.id,
    required this.fullName,
    required this.userName,
    required this.bio,
    required this.isProfileComplete,
  });

  factory ParentGuardianData.fromJson(Map<String, dynamic> json) =>
      _$ParentGuardianDataFromJson(json);

  Map<String, dynamic> toJson() => _$ParentGuardianDataToJson(this);
}

@JsonSerializable(includeIfNull: false)
class RequestLocation {
  final String to;
  final String from;
  final LocationInterval? location;

  const RequestLocation({
    required this.to,
    required this.from,
    this.location,
  });

  factory RequestLocation.fromJson(Map<String, dynamic> json) =>
      _$RequestLocationFromJson(json);

  Map<String, dynamic> toJson() => _$RequestLocationToJson(this);
}

@JsonSerializable()
class SubjectData {
  final List<SubjectCategoryData> subjectCategoryList;

  const SubjectData({
    required this.subjectCategoryList,
  });

  factory SubjectData.fromJson(Map<String, dynamic> json) =>
      _$SubjectDataFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class SubjectCategoryData {
  @JsonKey(name: "_id")
  final String categoryId;
  final String categoryName;
  final List<SubjectListData> child;

  const SubjectCategoryData({
    this.categoryId = '',
    this.categoryName = '',
    required this.child,
  });

  factory SubjectCategoryData.fromJson(Map<String, dynamic> json) =>
      _$SubjectCategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectCategoryDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class SubjectListData {
  @JsonKey(name: "_id")
  final String subjectId;
  final String name;

  const SubjectListData({
    required this.subjectId,
    required this.name,
  });

  factory SubjectListData.fromJson(Map<String, dynamic> json) =>
      _$SubjectListDataFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectListDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class DeleteAccountRequest {
  final String reason;
  final int status;
  final String? businessId;

  DeleteAccountRequest(
      {required this.reason, required this.status, this.businessId});

  factory DeleteAccountRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteAccountRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteAccountRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddRemoveMemberData {
  // Add member Object in message key
  // {"type":2,"actionUserId":"630468a0f0963496ad6abe28","actionUserDetail":"Bt","affectedUserId":"63085f5889cbc02b7f5c96a3","affectedUserDetail":"Deep Zumkhawala"}

  // Remove member object in message key
  //{actionUserId: 63085f5889cbc02b7f5c96a3, actionUserDetail: Deep Zumkhawala, affectedUserId: , affectedUserDetail: , type: 7}

  final String actionUserId;
  final String actionUserDetail;
  final String affectedUserId;
  final String affectedUserDetail;
  final int type;
  final String? message;

  AddRemoveMemberData({
    required this.actionUserId,
    required this.actionUserDetail,
    required this.affectedUserId,
    required this.affectedUserDetail,
    required this.type,
    this.message,
  });

  factory AddRemoveMemberData.fromJson(Map<String, dynamic> json) =>
      _$AddRemoveMemberDataFromJson(json);

  Map<String, dynamic> toJson() => _$AddRemoveMemberDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class GroupTextMessageData {
  // Add member Object in message key
  // {"type":2,"actionUserId":"630468a0f0963496ad6abe28","actionUserDetail":"Bt","affectedUserId":"63085f5889cbc02b7f5c96a3","affectedUserDetail":"Deep Zumkhawala"}

  // Remove member object in message key
  //{actionUserId: 63085f5889cbc02b7f5c96a3, actionUserDetail: Deep Zumkhawala, affectedUserId: , affectedUserDetail: , type: 7}

  final int? type;
  final String? message;

  GroupTextMessageData({
    this.type = 5,
    this.message,
  });

  factory GroupTextMessageData.fromJson(Map<String, dynamic> json) =>
      _$GroupTextMessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$GroupTextMessageDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class HomeAddressResponse {
  final bool homeAddress;
  final bool temporaryAddress;
  final String message;

  const HomeAddressResponse({
    this.homeAddress = true,
    this.temporaryAddress = true,
    this.message = "",
  });

  factory HomeAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeAddressResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HomeAddressResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class FirebaseOTPRequest {
  final String verificationToken;
  final bool isForgot;
  final int? device;

  FirebaseOTPRequest(
      {required this.verificationToken, this.isForgot = false, this.device});

  factory FirebaseOTPRequest.fromJson(Map<String, dynamic> json) =>
      _$FirebaseOTPRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FirebaseOTPRequestToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class FirebaseOTPResponse {
  final String? token;

  FirebaseOTPResponse({this.token});

  factory FirebaseOTPResponse.fromJson(Map<String, dynamic> json) =>
      _$FirebaseOTPResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FirebaseOTPResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ContactUsData {
  final String name;
  final String email;
  final String subject;
  final String message;

  const ContactUsData({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
  });

  factory ContactUsData.fromJson(Map<String, dynamic> json) =>
      _$ContactUsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ChatsLimitation {
  String? voiceNote;
  String? images;
  String? files;
  String? video;

  ChatsLimitation({this.voiceNote, this.images, this.files, this.video});

  factory ChatsLimitation.fromJson(Map<String, dynamic> json) =>
      _$ChatsLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$ChatsLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class PostsLimitation {
  String? images;
  String? video;

  PostsLimitation({this.images, this.video});

  factory PostsLimitation.fromJson(Map<String, dynamic> json) =>
      _$PostsLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$PostsLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AdsLimitation {
  String? images;
  String? video;
  String? audio;

  AdsLimitation({this.images, this.video, this.audio});

  factory AdsLimitation.fromJson(Map<String, dynamic> json) =>
      _$AdsLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$AdsLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class StreamingLimitation {
  String? video;
  String? audio;

  StreamingLimitation({this.video, this.audio});

  factory StreamingLimitation.fromJson(Map<String, dynamic> json) =>
      _$StreamingLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$StreamingLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class TraceLimitation {
  int traceRequest;

  TraceLimitation({this.traceRequest = 0});

  factory TraceLimitation.fromJson(Map<String, dynamic> json) =>
      _$TraceLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$TraceLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EmployeeLimitation {
  int employeeRequest;

  EmployeeLimitation({this.employeeRequest = 0});

  factory EmployeeLimitation.fromJson(Map<String, dynamic> json) =>
      _$EmployeeLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeLimitationToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LimitationData {
  ChatsLimitation? chats;
  PostsLimitation? posts;
  AdsLimitation? ads;
  StreamingLimitation? streaming;
  TraceLimitation? trace;
  EmployeeLimitation? employee;
  FeedLimitation? personalFeed;
  FeedLimitation? businessFeed;
  String? sId;
  String? createdAt;
  String? updatedAt;
  int? iV;
  PostsLimitation? event;
  EventLimitationData? personalEvent;
  EventLimitationData? businessEvent;

  LimitationData(
      {this.chats,
      this.posts,
      this.ads,
      this.streaming,
      this.trace,
      this.personalFeed,
      this.businessFeed,
      this.employee,
      this.sId,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.event,
      this.personalEvent,
      this.businessEvent});

  factory LimitationData.fromJson(Map<String, dynamic> json) =>
      _$LimitationDataFromJson(json);

  Map<String, dynamic> toJson() => _$LimitationDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class FeedLimitation {
  int? noOfFeed;
  int? noOfAttachment;
  int? limitForTitle;
  int? limitForDiscription;
  int? autoDeleteAfter;
  int? systemMayDeleteAfter;
  int? noOfLocation;
  int maxPostCount;

  FeedLimitation(
      {this.noOfFeed,
      this.noOfAttachment,
      this.limitForTitle,
      this.limitForDiscription,
      this.autoDeleteAfter,
      this.systemMayDeleteAfter,
      this.noOfLocation,
      this.maxPostCount = 1});

  factory FeedLimitation.fromJson(Map<String, dynamic> json) =>
      _$FeedLimitationFromJson(json);

  Map<String, dynamic> toJson() => _$FeedLimitationToJson(this);

  FeedLimitation copyWith(
      {int? noOfFeed,
      int? noOfAttachment,
      int? limitForTitle,
      int? limitForDiscription,
      int? autoDeleteAfter,
      int? systemMayDeleteAfter,
      int? noOfLocation,
      int? maxPostCount}) {
    return FeedLimitation(
      noOfFeed: noOfFeed ?? this.noOfFeed,
      noOfAttachment: noOfAttachment ?? this.noOfAttachment,
      limitForTitle: limitForTitle ?? this.limitForTitle,
      limitForDiscription: limitForDiscription ?? this.limitForDiscription,
      autoDeleteAfter: autoDeleteAfter ?? this.autoDeleteAfter,
      systemMayDeleteAfter: systemMayDeleteAfter ?? this.systemMayDeleteAfter,
      noOfLocation: noOfLocation ?? this.noOfLocation,
      maxPostCount: maxPostCount ?? this.maxPostCount,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class MultipleImageVideoResponse {
  final List<String> images;
  final List<VideoResponse> video;

  const MultipleImageVideoResponse({
    required this.images,
    required this.video,
  });

  factory MultipleImageVideoResponse.fromJson(Map<String, dynamic> json) =>
      _$MultipleImageVideoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MultipleImageVideoResponseToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class PersonalGlobalNotification {
  // {title: Beemz, type: 126, body: Congratulation!..... you are selected }
  final String id;
  final String title;
  final String body;
  final String type;

  const PersonalGlobalNotification({
    this.id = "",
    required this.title,
    required this.body,
    required this.type,
  });

  factory PersonalGlobalNotification.fromJson(Map<String, dynamic> json) =>
      _$PersonalGlobalNotificationFromJson(json);

  Map<String, dynamic> toJson() => _$PersonalGlobalNotificationToJson(this);
}
//Krish
// "_id": "6400645301f163e96573d203",
// "userId": "63c4ee7ee324279126093128",

//Abd
// "_id": "63e1d92c1cd3e0a7fde659ad",
// "userId": "63c160be4f8d2b842965e02c",
@JsonSerializable(fieldRename: FieldRename.none)
class EmployeeLeavesList {
  @JsonKey(name: "_id")
  final String id;
  final String employeeId;
  final String businessId;
  final String businessName;
  @JsonKey(defaultValue: "")
  final String? userId;
  final String startDate;
  final String endDate;
  final List<String> dates;
  int? requestStatus; // 0: Pending, 1: Accept, 2: Reject, 3: Cancel, 4: none
  final String reason;
  final String createdBy;
  @JsonKey(defaultValue: "")
  String? cancleReason;
  @JsonKey(defaultValue: "")
  String? cancelBy;
  final int status;
  final String? employeeName;
  final String? businessImage;
  final String? businessBranchId;
  final String? businessBranchName;
  final String? designation;

  EmployeeLeavesList(
    this.id,
    this.employeeId,
    this.businessId,
    this.businessName,
    this.userId,
    this.startDate,
    this.endDate,
    this.dates,
    this.requestStatus,
    this.reason,
    this.createdBy,
    this.cancleReason,
    this.cancelBy,
    this.status,
    this.businessImage,
    this.businessBranchId,
    this.businessBranchName,
    this.designation,
    this.employeeName,
  );

  factory EmployeeLeavesList.fromJson(Map<String, dynamic> json) =>
      _$EmployeeLeavesListFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeLeavesListToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ReactionData {
  @JsonKey(name: "rectionEmoji")
  final String reactionEmoji;
  final String reactionById;
  final String reactionByName;
  final String reactionByImage;
  @JsonKey(name: "_id")
  final String id;

  const ReactionData({
    required this.reactionEmoji,
    required this.reactionById,
    required this.reactionByName,
     this.reactionByImage = '',
    this.id = "",
  });

  factory ReactionData.fromJson(Map<String, dynamic> json) =>
      _$ReactionDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ReplyData {
  final String message;
  final String? mId;
  final String id;
  final int msgType;
  final DateTime? date;
  final String? userName;
  final String? userPhoto;
  final String senderId;
  final String receiverId;
  final int convType;

  const ReplyData({
    required this.message,
    this.mId,
    required this.id,
    required this.msgType,
    this.date,
    this.userName,
    this.userPhoto,
    required this.senderId,
    required this.receiverId,
    required this.convType,
  });

  factory ReplyData.fromJson(Map<String, dynamic> json) =>
      _$ReplyDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReplyDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class ReplyMessageData {
  final Map<String, dynamic> replyMessage;
  final String message;

  const ReplyMessageData({
    required this.replyMessage,
    required this.message,
  });

  factory ReplyMessageData.fromJson(Map<String, dynamic> json) =>
      _$ReplyMessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReplyMessageDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class LocalShareMediaData {
  final String localPath;
  final String? serverPath;
  final String? thumbnail;
  final int sharedReceivedMediaType;
  final VideoResponse? videoResponse;

  const LocalShareMediaData({
    required this.localPath,
    required this.sharedReceivedMediaType,
    this.serverPath,
    this.thumbnail,
    this.videoResponse,
  });

  factory LocalShareMediaData.fromJson(Map<String, dynamic> json) =>
      _$LocalShareMediaDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocalShareMediaDataToJson(this);

  LocalShareMediaData copyWith({
    String? localPath,
    String? serverPath,
    String? thumbnail,
    int? sharedReceivedMediaType,
    VideoResponse? videoResponse,
  }) {
    return LocalShareMediaData(
      localPath: localPath ?? this.localPath,
      serverPath: serverPath ?? this.serverPath,
      thumbnail: thumbnail ?? this.thumbnail,
      sharedReceivedMediaType:
          sharedReceivedMediaType ?? this.sharedReceivedMediaType,
      videoResponse: videoResponse ?? this.videoResponse,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class PostFilterData {
  LocationData? locationData;
  String? trustLevel;
  String? searchText;
  double? filterDistance;
  bool isOpenFromCategory;
  bool isCustomDistance;
  List<TrustRating>? ratingList;

  PostFilterData({
    this.locationData,
    this.trustLevel,
    this.searchText,
    this.filterDistance,
    this.isOpenFromCategory = false,
    this.isCustomDistance = false,
    this.ratingList = const [],
  });

  factory PostFilterData.fromJson(Map<String, dynamic> json) =>
      _$PostFilterDataFromJson(json);

  Map<String, dynamic> toJson() => _$PostFilterDataToJson(this);

  PostFilterData copyWith({
    LocationData? locationData,
    String? trustLevel,
    double? filterDistance,
    bool? isOpenFromCategory,
  }) {
    return PostFilterData(
      locationData: locationData ?? this.locationData,
      trustLevel: trustLevel ?? this.trustLevel,
      filterDistance: filterDistance ?? this.filterDistance,
      isOpenFromCategory: isOpenFromCategory ?? this.isOpenFromCategory,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class TrustRating {
  int id;
  bool isSelected;

  TrustRating({
    required this.id,
    this.isSelected = true,
  });

  factory TrustRating.fromJson(Map<String, dynamic> json) =>
      _$TrustRatingFromJson(json);

  Map<String, dynamic> toJson() => _$TrustRatingToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class EventLimitationData {
  final int? noOfEvent;
  final int? noOfAttachment;
  final int? limitForTitle;
  final int? limitForDiscription;
  final int? noOfGuest;
  final int? noOfLocation;

  EventLimitationData(
      {this.noOfEvent,
      this.noOfAttachment,
      this.limitForTitle,
      this.limitForDiscription,
      this.noOfGuest,
      this.noOfLocation});

  factory EventLimitationData.fromJson(Map<String, dynamic> json) =>
      _$EventLimitationDataFromJson(json);

  Map<String, dynamic> toJson() => _$EventLimitationDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class BusinessWorkingHours {
  final int id;
  final String? openTime;
  final String? closeTime;
  String? openUtcTime;
  String? closeUtcTime;
  final int isAlwaysOpen;
  final int isOpenDay;

  factory BusinessWorkingHours.fromJson(Map<String, dynamic> json) =>
      _$BusinessWorkingHoursFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessWorkingHoursToJson(this);

  BusinessWorkingHours copyWith({
    int? id,
    String? openTime,
    String? openUtcTime,
    String? closeUtcTime,
    String? closeTime,
    int? isAlwaysOpen,
    int? isOpenDay,
  }) {
    return BusinessWorkingHours(
      id: id ?? this.id,
      openTime: openTime ?? this.openTime,
      closeTime: closeTime ?? this.closeTime,
      openUtcTime: openUtcTime ?? this.openUtcTime,
      closeUtcTime: closeUtcTime ?? this.closeUtcTime,
      isAlwaysOpen: isAlwaysOpen ?? this.isAlwaysOpen,
      isOpenDay: isOpenDay ?? this.isOpenDay,
    );
  }

  BusinessWorkingHours({
    required this.id,
    this.openTime,
    this.closeTime,
    this.openUtcTime,
    this.closeUtcTime,
    this.isAlwaysOpen = 1,
    this.isOpenDay = 1,
  });
}

@JsonSerializable(fieldRename: FieldRename.none)
class EmployeeBusinessData {
  final String? businessId;
  final String? businessBranchId;
  final String? designation;
  final String? businessName;
  final String? image;
  final String? businessCategory;
  final String? businessLocationName;
  final String? physicalAddress;

  const EmployeeBusinessData({
    this.businessId = "",
    this.businessBranchId,
    this.designation = "",
    this.businessName = "",
    this.image = "",
    this.businessCategory = "",
    this.businessLocationName = "",
    this.physicalAddress = "",
  });

  factory EmployeeBusinessData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeBusinessDataFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeBusinessDataToJson(this);
}
