part of 'link_list_service.dart';

@JsonSerializable()
class SyncContactData {
  final List<String> contacts;

  const SyncContactData({
    required this.contacts,
  });

  factory SyncContactData.fromJson(Map<String, dynamic> json) => _$SyncContactDataFromJson(json);

  Map<String, dynamic> toJson() => _$SyncContactDataToJson(this);
}

@JsonSerializable()
class SyncContactDataResponse {
  @JsonKey(name: 'userId')
  final String? userId;
  @JsonKey(name: 'requestId')
  String? requestId;
  final String mobile;
  final String name;
  final String? image;
  String email;
  @JsonKey(name: 'employeeId')
  final String? employeeId;
  @JsonKey(name: 'endorsed')
  int endorsed;
  @JsonKey(name: 'trackStatus')
  int trackStatus;
  @JsonKey(name: 'friendStatus')
  int friendStatus;
  @JsonKey(name: 'isProfileComplete')
  int isProfileComplete;
  @JsonKey(name: 'isLinked')
  int isLinked;
  @JsonKey(name: 'isEmployee')
  int isEmployee;
  @JsonKey(name: 'isRegister')
  int isRegister;
  @JsonKey(name: 'isInviteUser')
  bool isInviteUser;
  @JsonKey(name: 'isSelected')
  bool isSelected;
  final PermissionData? permissions;

  SyncContactDataResponse(
      {this.userId,
      required this.name,
      this.requestId,
      this.image,
      this.email = "",
      this.permissions,
      this.mobile = "",
      this.employeeId,
      this.isLinked = 0,
      this.endorsed = 0,
      this.trackStatus = -1,
      this.friendStatus = -1,
      this.isProfileComplete = 0,
      this.isRegister = 0,
      this.isInviteUser = false,
      this.isSelected = false,
      this.isEmployee = 0});

  @override
  String toString() {
    return 'SyncContactDataResponse{userId: $userId, mobile: $mobile, name: $name, image: $image}';
  }

  factory SyncContactDataResponse.fromJson(Map<String, dynamic> json) => _$SyncContactDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SyncContactDataResponseToJson(this);
}

@JsonSerializable()
class RequestDataResponse {
  @JsonKey(name: "requestId")
  final String? requestId;
  final String id;
  final String? name;
  final String? image;
  final String? mobile;
  final String? email;
  @JsonKey(name: "userName")
  final String? userName;
  final PermissionData? permissions;

  RequestDataResponse({
    required this.requestId,
    required this.id,
    this.name,
    this.image,
    this.mobile,
    this.email,
    this.userName,
    this.permissions,
  });

  factory RequestDataResponse.fromJson(Map<String, dynamic> json) => _$RequestDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RequestDataResponseToJson(this);
}

@JsonSerializable(includeIfNull: false)
class PostContact {
  String? name;
  String? mobile;
  String? email;

  PostContact({this.name, this.mobile, this.email});

  factory PostContact.fromJson(Map<String, dynamic> json) => _$PostContactFromJson(json);

  Map<String, dynamic> toJson() => _$PostContactToJson(this);

  @override
  String toString() {
    return 'PostContact{name: $name, mobile: $mobile, email: $email}';
  }
}

@JsonSerializable()
class LinkedListResponse {
  final String id;
  final String? name;
  final String? image;
  final String? mobile;
  final String? email;
  @JsonKey(name: "userName")
  final String? userName;
  @JsonKey(name: "userStatus")
  final String? userStatus;
  final PermissionData? permissions;
  @JsonKey(name: 'businessName')
  final String? businessName;
  @JsonKey(name: 'businessImage')
  final String? businessImage;
  @JsonKey(name: 'businessOwner')
  final String? businessOwner;
  @JsonKey(name: 'businessAddressId')
  final String? businessAddressId;
  @JsonKey(name: 'businessLocation')
  final Location? businessLocation;
  @JsonKey(name: 'businessId')
  final String? businessId;
  @JsonKey(name: 'requestId')
  String? requestId;
  @JsonKey(name: 'friendStatus')
  int friendStatus;
  @JsonKey(name: 'trackStatus')
  int trackStatus;
  final int contact;
  int endorsed;
  @JsonKey(name: 'isProfileComplete')
  int isProfileComplete;
  bool isUnLink;
  TrackAddress? address;

  LinkedListResponse({
    required this.id,
    this.name,
    this.image,
    this.mobile,
    this.email,
    this.userStatus,
    this.permissions,
    this.address,
    this.businessName,
    this.businessId,
    this.businessAddressId,
    this.businessLocation,
    this.businessImage,
    this.businessOwner,
    this.requestId,
    this.friendStatus = 0,
    this.trackStatus = -1,
    this.contact = 0,
    this.endorsed = 0,
    this.isProfileComplete = 0,
    this.isUnLink = false,
    this.userName,
  });

  factory LinkedListResponse.fromJson(Map<String, dynamic> json) => _$LinkedListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedListResponseToJson(this);

  LinkedListResponse copyWith({
    String? id,
    String? name,
    String? image,
    String? mobile,
    String? email,
    String? userName,
    String? userStatus,
    PermissionData? permissions,
    String? businessName,
    String? businessId,
    String? requestId,
    int? friendStatus,
    String? businessImage,
    String? businessOwner,
    String? businessAddressId,
    Location? businessLocation,
    int? contact,
    int? endorsed,
    bool? isUnLink,
  }) {
    return LinkedListResponse(
        id: id ?? this.id,
        name: name ?? this.name,
        image: image ?? this.image,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        userName: userName ?? this.userName,
        userStatus: userStatus ?? this.userStatus,
        permissions: permissions ?? this.permissions,
        businessName: businessName ?? this.businessName,
        businessId: businessId ?? this.businessId,
        requestId: requestId ?? this.requestId,
        friendStatus: friendStatus ?? this.friendStatus,
        contact: contact ?? this.contact,
        endorsed: endorsed ?? this.endorsed,
        isUnLink: isUnLink ?? this.isUnLink,
        businessImage: businessImage ?? this.businessImage,
        businessOwner: businessOwner ?? this.businessOwner,
        businessAddressId: businessAddressId ?? this.businessAddressId,
      businessLocation: businessLocation ?? this.businessLocation,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none, includeIfNull: false)
class UnLinkUserData {
  final String userId;
  final String? businessId;

  const UnLinkUserData({
    required this.userId,
    this.businessId,
  });

  factory UnLinkUserData.fromJson(Map<String, dynamic> json) => _$UnLinkUserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UnLinkUserDataToJson(this);
}

@JsonSerializable()
class ContactImages {
  @JsonKey(name: 'profilePic')
  final String? profilePic;

  ContactImages({this.profilePic});

  factory ContactImages.fromJson(Map<String, dynamic> json) => _$ContactImagesFromJson(json);

  Map<String, dynamic> toJson() => _$ContactImagesToJson(this);
}

@JsonSerializable()
class SyncContactRequest {
  List<PostContact> contacts;
  List<PostContact> emails;
  final String? businessId;

  SyncContactRequest({
    this.contacts = const [],
    this.emails = const [],
    this.businessId,
  });

  factory SyncContactRequest.fromJson(Map<String, dynamic> json) => _$SyncContactRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SyncContactRequestToJson(this);
}

@JsonSerializable()
class PhoneContactData {
  final List<SyncContactDataResponse> apiContactList;
  final List<PostContact> phoneContactList;
  final List<PostContact> emailList;

  const PhoneContactData({
    required this.apiContactList,
    required this.phoneContactList,
    this.emailList = const [],
  });

  factory PhoneContactData.fromJson(Map<String, dynamic> json) => _$PhoneContactDataFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneContactDataToJson(this);
}
