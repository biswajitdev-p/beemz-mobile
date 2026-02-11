part of 'model.dart';

@JsonSerializable(fieldRename: FieldRename.none)
class GlobalUser {
  String? userId;
  String? fullName;
  String? userName;
  String? profilePic;
  String? address;
  String? email;
  String? mobile;
  String? userStatus;
  int? status;
  int? contact;
  int trustLevel;
  int isProfileComplete;
  double distance;
  bool online;
  Location? location;
  ChatPermission? chatPermission;
  LocationPermissionRequest? locationPermission;
  VisibilityPermission? visibility;
  LocationsEmployees? employee;

  GlobalUser(
      {this.userId,
      this.fullName,
      this.userName,
      this.status,
      this.address,
      this.email,
      this.mobile,
      this.userStatus,
      this.profilePic,
      this.contact,
      this.online = false,
      this.trustLevel = 0,
      this.isProfileComplete = 0,
      this.distance = 0.0,
      this.location,
      this.chatPermission,
      this.locationPermission,
      this.visibility,
      this.employee});

  factory GlobalUser.fromJson(Map<String, dynamic> json) => _$GlobalUserFromJson(json);

  Map<String, dynamic> toJson() => _$GlobalUserToJson(this);
}
