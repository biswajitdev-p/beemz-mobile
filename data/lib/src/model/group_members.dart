part of 'model.dart';

@JsonSerializable()
class GroupMember {
  @JsonKey(name: '_id')
  String? sId;
  List<Members>? members;
  @JsonKey(name: 'isEvent')
  bool isEvent;

  // List<Admins>? admins;
  List<Members>? admins;

  GroupMember({this.sId, this.members, this.admins, this.isEvent = false});

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);

  Map<String, dynamic> toJson() => _$GroupMemberToJson(this);
}

@JsonSerializable()
class Members {
  @JsonKey(name: '_id')
  String? sId;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'userName')
  String? userName;
  String? name;
  String? image;
  @JsonKey(name: 'createdAt')
  String? createdAt;
  @JsonKey(name: 'updatedAt')
  String? updatedAt;
  @JsonKey(name: '__v')
  int? iV;
  bool isAdmin;

  Members({
    this.sId,
    this.userId,
    this.name,
    this.userName,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.isAdmin = false,
  });

  factory Members.fromJson(Map<String, dynamic> json) =>
      _$MembersFromJson(json);

  Map<String, dynamic> toJson() => _$MembersToJson(this);
}

@JsonSerializable()
class Admins {
  @JsonKey(name: '_id')
  String? sId;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'userName')
  String? userName;
  String? name;
  String? image;
  @JsonKey(name: 'createdAt')
  String? createdAt;
  @JsonKey(name: 'updatedAt')
  String? updatedAt;
  @JsonKey(name: '__v')
  int? iV;

  Admins(
      {this.sId,
      this.userId,
      this.name,
      this.userName,
      this.image,
      this.createdAt,
      this.updatedAt,
      this.iV});

  factory Admins.fromJson(Map<String, dynamic> json) => _$AdminsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminsToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class GroupMembers {
  @JsonKey(name: "_id")
  String? sId;
  String? chatId;
  String? name;
  String? image;
  String? description;
  bool? private;
  List<String>? members;
  List<String>? admins;
  CreatedBy? createdBy;
  AddressData? addressData;
  LocationData? location;
  bool? isGroup;
  double? distance;

  GroupMembers({
    this.sId,
    this.chatId,
    this.name,
    this.image,
    this.description,
    this.private,
    this.members,
    this.admins,
    this.createdBy,
    this.addressData,
    this.isGroup,
    this.distance,
    this.location,
  });

  factory GroupMembers.fromJson(Map<String, dynamic> json) =>
      _$GroupMembersFromJson(json);

  Map<String, dynamic> toJson() => _$GroupMembersToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class CreatedBy {
  String? id;
  String? name;
  String? image;

  CreatedBy({this.id, this.name, this.image});

  factory CreatedBy.fromJson(Map<String, dynamic> json) =>
      _$CreatedByFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedByToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddressData {
  String? name;
  String? address;

  AddressData({
    this.name,
    this.address,
  });

  factory AddressData.fromJson(Map<String, dynamic> json) =>
      _$AddressDataFromJson(json);

  Map<String, dynamic> toJson() => _$AddressDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.none)
class AddEditGroupData {
  final String title;
  final String description;
  final String address;
  final String image;
  final GeoTag? geoTag;
  final bool isPrivate;

  AddEditGroupData({
    required this.title,
    required this.description,
    this.address = "",
    this.image = "",
    this.geoTag,
    this.isPrivate = false,
  });

  factory AddEditGroupData.fromJson(Map<String, dynamic> json) =>
      _$AddEditGroupDataFromJson(json);

  Map<String, dynamic> toJson() => _$AddEditGroupDataToJson(this);
}
