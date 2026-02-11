part of 'model.dart';

@JsonSerializable()
class TrackUser {
  @JsonKey(name: "_id")
  String? sId;
  @JsonKey(name: "userId")
  String? userId;
  @JsonKey(name: "traceUserId")
  String? traceUserId;
  String? image;
  @JsonKey(name: "fullName")
  String? fullName;
  @JsonKey(name: "userName")
  String? userName;
  TrackAddress? address;
  int? status;
  @JsonKey(name: "createdAt")
  String? createdAt;
  String? formattedDate;
  PermissionData? permissions;

  TrackUser(
      {this.sId,
      this.userId,
      this.traceUserId,
      this.fullName,
      this.userName,
      this.address,
      this.status,
      this.createdAt,
      this.image,
      this.permissions,
      this.formattedDate});

  factory TrackUser.fromJson(Map<String, dynamic> json) => _$TrackUserFromJson(json);

  Map<String, dynamic> toJson() => _$TrackUserToJson(this);
}

@JsonSerializable()
class TrackAddress {
  String? name;
  Location? location;

  TrackAddress({this.name, this.location});

  factory TrackAddress.fromJson(Map<String, dynamic> json) => _$TrackAddressFromJson(json);

  Map<String, dynamic> toJson() => _$TrackAddressToJson(this);
}
