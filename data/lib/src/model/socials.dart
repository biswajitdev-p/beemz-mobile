part of 'model.dart';

@JsonSerializable(fieldRename: FieldRename.none)
class SocialsData {
  @JsonKey(name: "_id")
  String? id;
  RepostSocialsData? repost;
  String? userId;
  String? businessId;
  String? repostId;
  String? userName;
  String? businessName;
  String? userImage;
  String? businessImage;
  double? trust;
  List<String>? image;
  List<VideoResponse>? video;
  List<SocialAddressData>? address;
  String? physicalAddress;
  LocationData? location;
  int? visibility;
  int? isBlockPost;
  int? isDelete;
  int? isComment;
  int? isDeleteMonth;
  int? linkList;
  int? followList;
  String? createdAt;
  int? isLike;
  int? totalLikes;
  int? totalComments;
  int repostCount;
  int commentCount;
  int viewCount;
  double? distance;
  String? title;
  String? description;
  int? isFollow;
  int? isFollowBusiness;
  bool isLoading;
  bool isLast;
  int businessIsApprove;

  SocialsData({
    this.id,
    this.repost,
    this.userId,
    this.businessId,
    this.repostId,
    this.userName,
    this.businessName,
    this.physicalAddress,
    this.location,
    this.userImage,
    this.businessImage,
    this.trust,
    this.image,
    this.video,
    this.address,
    this.visibility,
    this.isBlockPost,
    this.isDelete,
    this.isComment,
    this.isDeleteMonth,
    this.linkList,
    this.followList,
    this.createdAt,
    this.isLike,
    this.totalLikes,
    this.totalComments,
    this.repostCount = 0,
    this.commentCount = 0,
    this.viewCount = 0,
    this.distance,
    this.title,
    this.description,
    this.isFollow,
    this.isFollowBusiness = 0,
    this.isLoading = false,
    this.isLast = false,
    this.businessIsApprove = 0,
  });

  factory SocialsData.fromJson(Map<String, dynamic> json) => _$SocialsDataFromJson(json);

  Map<String, dynamic> toJson() => _$SocialsDataToJson(this);

  SocialsData copyWith({
    String? id,
    RepostSocialsData? repost,
    String? userId,
    String? businessId,
    String? repostId,
    String? userName,
    String? businessName,
    String? userImage,
    String? businessImage,
    double? trust,
    List<String>? image,
    List<VideoResponse>? video,
    List<SocialAddressData>? address,
    int? visibility,
    int? isBlockPost,
    int? isDelete,
    int? isComment,
    int? isDeleteMonth,
    int? linkList,
    int? followList,
    String? createdAt,
    String? physicalAddress,
    LocationData? location,
    int? isLike,
    int? totalLikes,
    int? totalComments,
    int? repostCount,
    int? commentCount,
    int? viewCount,
    double? distance,
    String? title,
    String? description,
    int? isFollow,
    int? isFollowBusiness,
    bool? isLoading,
    bool? isLast,
    int? businessIsApprove,
  }) {
    return SocialsData(
        id: id ?? this.id,
        repost: repost ?? this.repost,
        userId: userId ?? this.userId,
        businessId: businessId ?? this.businessId,
        repostId: repostId ?? this.repostId,
        userName: userName ?? this.userName,
        userImage: userImage ?? this.userImage,
        businessImage: businessImage ?? this.businessImage,
        businessName: businessName ?? this.businessName,
        trust: trust ?? this.trust,
        image: image ?? this.image,
        video: video ?? this.video,
        address: address ?? this.address,
        visibility: visibility ?? this.visibility,
        isBlockPost: isBlockPost ?? this.isBlockPost,
        isDelete: isDelete ?? this.isDelete,
        createdAt: createdAt ?? this.createdAt,
        physicalAddress: physicalAddress ?? this.physicalAddress,
        location: location ?? this.location,
        isComment: isComment ?? this.isComment,
        isDeleteMonth: isDeleteMonth ?? this.isDeleteMonth,
        linkList: linkList ?? this.linkList,
        followList: followList ?? this.followList,
        isLike: isLike ?? this.isLike,
        totalLikes: totalLikes ?? this.totalLikes,
        totalComments: totalComments ?? this.totalComments,
        repostCount: repostCount ?? this.repostCount,
        commentCount: commentCount ?? this.commentCount,
        viewCount: viewCount ?? this.viewCount,
        title: title ?? this.title,
        description: description ?? this.description,
        distance: distance ?? this.distance,
        isFollow: isFollow ?? this.isFollow,
        isFollowBusiness: isFollowBusiness ?? this.isFollowBusiness,
        isLoading: isLoading ?? this.isLoading,
        isLast: isLast ?? this.isLast,
        businessIsApprove: businessIsApprove ?? this.businessIsApprove);
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class LikeUserData {
  @JsonKey(name: "_id")
  String? id;
  String? userId;
  String? fullName;
  String? userName;
  String? userImage;
  String? postId;
  int? isFollow;

  LikeUserData({this.id, this.userId, this.fullName, this.userName, this.userImage, this.postId, this.isFollow});

  factory LikeUserData.fromJson(Map<String, dynamic> json) => _$LikeUserDataFromJson(json);

  Map<String, dynamic> toJson() => _$LikeUserDataToJson(this);

  LikeUserData copyWith({
    String? id,
    String? userId,
    String? fullName,
    String? userName,
    String? userImage,
    String? postId,
    int? isFollow,
  }) {
    return LikeUserData(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      postId: postId ?? this.postId,
      isFollow: isFollow ?? this.isFollow,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class RepostSocialsData {
  @JsonKey(name: "_id")
  String? id;
  String? title;
  String? description;
  List<String>? image;
  List<VideoResponse>? video;
  List<SocialAddressData>? repostAddress;
  int? visibility;
  String? repostCreatedAt;
  String? fullName;
  String? userImage;
  double? averageTrust;
  String? userId;

  RepostSocialsData(
      {this.id,
      this.title,
      this.description,
      this.image,
      this.video,
      this.repostAddress,
      this.visibility,
      this.repostCreatedAt,
      this.fullName,
      this.userImage,
      this.averageTrust,
      this.userId});

  factory RepostSocialsData.fromJson(Map<String, dynamic> json) => _$RepostSocialsDataFromJson(json);

  Map<String, dynamic> toJson() => _$RepostSocialsDataToJson(this);

  RepostSocialsData copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? image,
    List<VideoResponse>? video,
    List<SocialAddressData>? repostAddress,
    int? visibility,
    String? repostCreatedAt,
    String? fullName,
    String? userImage,
    double? averageTrust,
    String? userId,
  }) {
    return RepostSocialsData(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
      video: video ?? this.video,
      repostAddress: repostAddress ?? this.repostAddress,
      visibility: visibility ?? this.visibility,
      repostCreatedAt: repostCreatedAt ?? this.repostCreatedAt,
      fullName: fullName ?? this.fullName,
      userImage: userImage ?? this.userImage,
      averageTrust: averageTrust ?? this.averageTrust,
      userId: userId ?? this.userId,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class SocialAddressData {
  String? name;
  String? physicalAddress;
  LocationData? location;

  SocialAddressData({
    this.name,
    this.physicalAddress,
    this.location,
  });

  factory SocialAddressData.fromJson(Map<String, dynamic> json) => _$SocialAddressDataFromJson(json);

  Map<String, dynamic> toJson() => _$SocialAddressDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class CommentData {
  @JsonKey(name: "_id")
  String? id;
  String? userId;
  String? userName;
  String? userImage;
  String? postId;
  String? comment;
  int? isDeleteAdmin;
  String? createdAt;
  List<CommentData> replyList;
  double? trust;
  int? commentCount;
  bool? isHighLight;
  @JsonKey(defaultValue: 0)
  int? commentLikeCount;
  @JsonKey(defaultValue: 0)
  int? isCommentLike;

  CommentData({
    this.id,
    this.userId,
    this.userName,
    this.userImage,
    this.postId,
    this.comment,
    this.isDeleteAdmin,
    this.createdAt,
    this.replyList = const [],
    this.trust,
    this.commentCount,
    this.isHighLight,
    this.commentLikeCount,
    this.isCommentLike,
  });

  factory CommentData.fromJson(Map<String, dynamic> json) => _$CommentDataFromJson(json);

  Map<String, dynamic> toJson() => _$CommentDataToJson(this);

  CommentData copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userImage,
    String? postId,
    String? comment,
    int? isDeleteAdmin,
    String? createdAt,
    List<CommentData>? replyList,
    double? trust,
    int? commentCount,
    bool? isHighLight,
    int? commentLikeCount,
    int? isCommentLike,
  }) {
    return CommentData(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      postId: postId ?? this.postId,
      comment: comment ?? this.comment,
      isDeleteAdmin: isDeleteAdmin ?? this.isDeleteAdmin,
      createdAt: createdAt ?? this.createdAt,
      replyList: replyList ?? this.replyList,
      trust: trust ?? this.trust,
      commentCount: commentCount ?? this.commentCount,
      isHighLight: isHighLight ?? this.isHighLight,
      commentLikeCount: commentLikeCount ?? this.commentLikeCount,
      isCommentLike: isCommentLike ?? this.isCommentLike,
    );
  }
}

@JsonSerializable(fieldRename: FieldRename.none)
class FollowData {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "toUser")
  String? toUser;
  @JsonKey(name: "fromUser")
  String? fromUser;
  @JsonKey(name: "fullName")
  String? fullName;
  @JsonKey(name: "userName")
  String? userName;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "userImage")
  String? userImage;
  @JsonKey(name: "userStatus")
  String? userStatus;
  @JsonKey(name: "status")
  int? status;
  int contact;
  bool isLoginUser;
  final PermissionData? permission;
  TrackAddress? address;
  int? isProfileComplete;
  int endorsed;
  @JsonKey(name: 'isRequestSent')
  bool isRequestSent;
  @JsonKey(name: 'friendStatus')
  int friendStatus;
  @JsonKey(name: 'businessName', defaultValue: '')
  final String? businessName;

  FollowData(
      {this.id,
      this.toUser,
      this.fromUser,
      this.fullName,
      this.userName,
      this.userImage,
      this.userStatus,
      this.status,
      this.contact = 0,
      this.permission,
      this.address,
      this.isLoginUser = false,
      this.endorsed = 0,
      this.isRequestSent = false,
      this.friendStatus = 0,
      this.businessName,
      this.type ,
      this.isProfileComplete});

  @override
  String toString() {
    return 'FollowData{id: $id, toUser: $toUser, fromUser: $fromUser, fullName: $fullName, userName: $userName, type: $type, userImage: $userImage, userStatus: $userStatus, status: $status, contact: $contact, isLoginUser: $isLoginUser, permission: $permission, address: $address, isProfileComplete: $isProfileComplete, endorsed: $endorsed, isRequestSent: $isRequestSent, friendStatus: $friendStatus, businessName: $businessName}';
  }

  factory FollowData.fromJson(Map<String, dynamic> json) => _$FollowDataFromJson(json);

  Map<String, dynamic> toJson() => _$FollowDataToJson(this);

  FollowData copyWith({
    String? id,
    String? toUser,
    String? fromUser,
    String? fullName,
    String? userName,
    String? userStatus,
    String? userImage,
    int? status,
    int? contact,
    bool? isLoginUser,
    PermissionData? permission,
    TrackAddress? address,
    int? isProfileComplete,
    int? endorsed,
    bool? isRequestSent,
    int? friendStatus,
    String? businessName,
    String? type,
  }) {
    return FollowData(
      id: id ?? this.id,
      toUser: toUser ?? this.toUser,
      fromUser: fromUser ?? this.fromUser,
      fullName: fullName ?? this.fullName,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      userStatus: userStatus ?? this.userStatus,
      status: status ?? this.status,
      contact: contact ?? this.contact,
      isLoginUser: isLoginUser ?? this.isLoginUser,
      permission: permission ?? this.permission,
      address: address ?? this.address,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      endorsed: endorsed ?? this.endorsed,
      isRequestSent: isRequestSent ?? this.isRequestSent,
      friendStatus: friendStatus ?? this.friendStatus,
      businessName: businessName ?? this.businessName,
      type: type ?? this.type,
    );
  }
}
