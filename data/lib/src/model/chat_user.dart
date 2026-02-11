part of 'model.dart';

@JsonSerializable()
class ChatUser {
  @JsonKey(
    name: "_id",
  )
  final String id;
  final String name;
  final String? image;

  ChatUser({
    required this.id,
    required this.name,
    this.image,
  });

  factory ChatUser.fromJson(Map<String, dynamic> json) =>
      _$ChatUserFromJson(json);

  Map<String, dynamic> toJson() => _$ChatUserToJson(this);
}

@JsonSerializable()
class Business {
  @JsonKey(
    name: "_id",
  )
  final String id;
  final String name;
  final String? businessLocationName;
  final String? image;
  /*@JsonKey(
    name: "userId",
  )
  final String? userId;*/
  @JsonKey(
    name: "isAllowEditMsg",
  )
  final int isAllowEditMsg;
  @JsonKey(
    name: "isAllowDeleteMsg",
  )
  final int isAllowDeleteMsg;

  Business({
    required this.id,
    required this.name,
    //required this.userId,
    this.businessLocationName,
    this.image,
    this.isAllowEditMsg = 0,
    this.isAllowDeleteMsg = 0,
  });

  factory Business.fromJson(Map<String, dynamic> json) =>
      _$BusinessFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessToJson(this);
}

@JsonSerializable()
class Group {
  @JsonKey(
    name: "_id",
  )
  final String id;
  final String name;
  final String? image;
  @JsonKey(
    name: "userId",
  )
  final String? userId;
  final String? description;
  @JsonKey(
    name: "geoTag",
  )
  final GeoTag? geoTag;
  final bool private;
  @JsonKey(
    name: "isEvent",
  )
  final bool isEvent;

  Group(
      {required this.id,
      required this.name,
      required this.userId,
      this.image,
      this.description,
      this.geoTag,
      this.private = false,
      this.isEvent = false});

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);

  Map<String, dynamic> toJson() => _$GroupToJson(this);

  Group copyWith({
    String? id,
    String? name,
    String? image,
    String? userId,
    String? description,
    GeoTag? geoTag,
    bool? private,
    bool? isEvent,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      userId: userId ?? this.userId,
      image: image ?? this.image,
      description: description ?? this.description,
      geoTag: geoTag ?? this.geoTag,
      private: private ?? this.private,
      isEvent: isEvent ?? this.isEvent,
    );
  }
}

@JsonSerializable()
class BlockUser {
  @JsonKey(name: "_id")
  final String id;
  final String name;
  final String image;
  @JsonKey(name: "createdAt")
  final String createdAt;

  BlockUser({
    required this.id,
    required this.name,
    required this.image,
    required this.createdAt,
  });

  factory BlockUser.fromJson(Map<String, dynamic> json) =>
      _$BlockUserFromJson(json);

  Map<String, dynamic> toJson() => _$BlockUserToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class InboxDetails {
  static bool? _boolFromInt(int? done) => done == 1;

  static int _boolToInt(bool? done) => (done ?? false) ? 1 : 0;

  static DateTime? _intToDateTime(int? d) =>
      (d != null && 0 < d) ? DateTime.fromMillisecondsSinceEpoch(d) : null;

  final String? id;
  final String? senderId;
  final String? receiverId;
  final String? chatCategory;
  @JsonKey(fromJson: _intToDateTime)
  final DateTime? clearedAt;
  @JsonKey(fromJson: _boolFromInt, toJson: _boolToInt)
  final bool? pin;
  @JsonKey(fromJson: _boolFromInt, toJson: _boolToInt)
  final bool? mute;
  @JsonKey(fromJson: _boolFromInt, toJson: _boolToInt)
  final bool? deleted;
  @JsonKey(fromJson: _boolFromInt, toJson: _boolToInt)
  final bool? active;
  @JsonKey(fromJson: _boolFromInt, toJson: _boolToInt)
  final bool? online;

  @JsonKey(defaultValue: false)
  bool typing;
  @JsonKey(defaultValue: "")
  String typingBy;
  @JsonKey(defaultValue: 0)
  int unreadCount;
  @JsonKey(defaultValue: 0)
  int isSelect;

  @JsonKey(defaultValue: 1)
  int type;

  @JsonKey(defaultValue: "")
  String chatId;
  @JsonKey(defaultValue: "")
  String businessId;
  @JsonKey(defaultValue: "")
  String businessUserId;
  @JsonKey(defaultValue: "")
  String businessAddressId;
  @JsonKey(defaultValue: "")
  String groupId;

  final ChatUser? user;
  final List<ChatUser>? employee;
  final List<ChatUser>? admins;
  final List<ChatUser>? members;
  final Business? business;
  Group? groupData;
  @JsonKey(fromJson: _intToDateTime)
  final DateTime? createdAt;
  @JsonKey(fromJson: _intToDateTime)
  final DateTime? updatedAt;
  @JsonKey(fromJson: _intToDateTime)
  final DateTime? messageDate;

  @JsonKey(defaultValue: 0)
  int blockedByMe;
  @JsonKey(defaultValue: 0)
  int blockedByThem;
  final String? reaction;

  final String? mId;
  final String? message;
  final String? userName;
  final int? msgType;
  final int? convType;
  final int? readStatus;
  final int? deletedStatus;
  final String? messageSenderId;
  final int? status;
  final int? archive;
  @JsonKey(ignore: true)
  bool isArchiveSelected;
  bool isDeletedGroup;

  InboxDetails(
      {this.id,
      this.senderId,
      this.receiverId,
      this.chatCategory,
      this.clearedAt,
      this.pin,
      this.mute,
      this.deleted,
      this.active,
      this.online,
      required this.typing,
      this.typingBy = "",
      this.user,
      this.employee,
      this.admins,
      this.members,
      this.business,
      this.groupData,
      required this.type,
      this.createdAt,
      this.updatedAt,
      this.mId,
      this.reaction,
      this.chatId = "",
      this.businessId = "",
      this.businessUserId = "",
      this.businessAddressId = "",
      this.groupId = "",
      this.message,
      this.userName,
      this.msgType,
      this.convType,
      this.readStatus,
      this.deletedStatus,
      this.messageDate,
      required this.unreadCount,
      this.isSelect = 0,
      this.messageSenderId,
      this.status,
      this.isArchiveSelected = false,
      this.isDeletedGroup = false,
      required this.blockedByMe,
      required this.blockedByThem,
      this.archive});

  InboxDetails copyWith({
    bool? online,
    bool? typing,
    String? typingBy,
    bool? mute,
    String? message,
    String? userName,
    String? groupId,
    String? businessId,
    String? chatCategory,
    int? msgType,
    int? convType,
    int? readStatus,
    int? unreadCount,
    int? isSelect,
    String? messageSenderId,
    DateTime? messageDate,
    String? mId,
    String? chatId,
    ChatUser? user,
    List<ChatUser>? employee,
    List<ChatUser>? admins,
    List<ChatUser>? members,
    String? reaction,
    Business? business,
    Group? group,
    int? status,
    bool? active,
    int? blockedByMe,
    int? blockedByThem,
    bool? isSelected,
    bool? isArchiveSelected,
    bool? isDeletedGroup,
    int? archive,
    int? deletedStatus,
  }) {
    return InboxDetails(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      clearedAt: clearedAt,
      pin: pin,
      mute: mute ?? this.mute,
      deleted: deleted,
      active: active ?? this.active,
      user: user ?? this.user,
      business: business ?? this.business,
      groupData: group ?? groupData,
      createdAt: createdAt,
      updatedAt: updatedAt,
      mId: mId ?? this.mId,
      chatId: chatId ?? this.chatId,
      businessId: businessId ?? this.businessId,
      chatCategory: chatCategory ?? this.chatCategory,
      businessUserId: businessUserId,
      businessAddressId: businessAddressId,
      type: type,
      message: message ?? this.message,
      userName: userName ?? this.userName,
      groupId: groupId ?? this.groupId,
      msgType: msgType ?? this.msgType,
      convType: convType ?? this.convType,
      readStatus: readStatus ?? this.readStatus,
      deletedStatus: deletedStatus ?? this.deletedStatus,
      isSelect: isSelect ?? this.isSelect,
      messageDate: messageDate ?? this.messageDate,
      unreadCount: (this.unreadCount) + (unreadCount ?? 0),
      messageSenderId: messageSenderId ?? this.messageSenderId,
      online: online ?? this.online,
      typing: typing ?? this.typing,
      typingBy: typingBy ?? this.typingBy,
      status: status ?? this.status,
      blockedByMe: blockedByMe ?? this.blockedByMe,
      blockedByThem: blockedByThem ?? this.blockedByThem,
      isArchiveSelected: isArchiveSelected ?? this.isArchiveSelected,
      isDeletedGroup: isDeletedGroup ?? this.isDeletedGroup,
      archive: archive ?? this.archive,
      members: members ?? this.members,
      reaction: reaction ?? this.reaction,
      admins: admins ?? this.admins,
      employee: employee ?? this.employee,
    );
  }

  factory InboxDetails.fromJson(Map<String, dynamic> json) =>
      _$InboxDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$InboxDetailsToJson(this);
}
