part of 'model.dart';

@JsonSerializable()
class SearchUser {
  Document? document;
  @JsonKey(name: 'optionalMobile')
  OptionalMobile? optionalMobile;
  Images? image;
  @JsonKey(name: 'averageRating')
  AverageRating? averageRating;
  @JsonKey(name: 'trustLevel')
  TrustLevel? trustLevel;
  @JsonKey(name: '_id')
    String? sId;
  @JsonKey(name: 'userId')
  String? userId;
  @JsonKey(name: 'fullName')
  String? fullName;
  String? email;
  String? password;
  int? status;
  int? device;
  @JsonKey(name: 'isVerify')
  int? isVerify;
  @JsonKey(name: 'userTrace')
  int? userTrace;
  @JsonKey(name: 'isProfileComplete')
  int? isProfileComplete;
  List<References>? reference;
  @JsonKey(name: 'lastLogin')
  String? lastLogin;
  List<dynamic>? contacts;
  @JsonKey(name: 'createdAt')
  String? createdAt;
  @JsonKey(name: 'updatedAt')
  String? updatedAt;
  int? iV;
  @JsonKey(name: 'averageTrust')
  int? averageTrust;
  HomeAddress? address;
  String? bio;
  String? mobile;
  @JsonKey(name: 'userName')
  String? userName;
  @JsonKey(name: 'userStatus')
  String? userStatus;
  Employee? employee;
  Permissions? permissions;
  @JsonKey(name: 'isNewUser')
  int isNewUser;
  @JsonKey(name: 'isRequestSent')
  bool isRequestSent;

  SearchUser(
      {this.document,
      this.optionalMobile,
      this.image,
      this.averageRating,
      this.trustLevel,
      this.sId,
      this.userId,
      this.fullName,
      this.email,
      this.password,
      this.status,
      this.device,
      this.isVerify,
      this.isNewUser = 0,
      this.isRequestSent =false,
      this.userTrace,
      this.isProfileComplete,
      this.reference,
      this.lastLogin,
      this.contacts,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.averageTrust,
      this.address,
      this.bio,
      this.mobile,
      this.userName,
      this.userStatus,
      this.employee,
      this.permissions});

  factory SearchUser.fromJson(Map<String, dynamic> json) => _$SearchUserFromJson(json);

  Map<String, dynamic> toJson() => _$SearchUserToJson(this);
}

@JsonSerializable()
class HomeAddress {
  Locations? location;
  String? name;

  HomeAddress({this.location, this.name});

  factory HomeAddress.fromJson(Map<String, dynamic> json) => _$HomeAddressFromJson(json);

  Map<String, dynamic> toJson() => _$HomeAddressToJson(this);
}

@JsonSerializable()
class OptionalMobile {
  String? secondary;
  String? alternative;

  OptionalMobile({this.secondary, this.alternative});

  factory OptionalMobile.fromJson(Map<String, dynamic> json) => _$OptionalMobileFromJson(json);

  Map<String, dynamic> toJson() => _$OptionalMobileToJson(this);
}

@JsonSerializable()
class Images {
  @JsonKey(name: 'profilePic')
  String? profilePic;

  Images({this.profilePic});

  factory Images.fromJson(Map<String, dynamic> json) => _$ImagesFromJson(json);

  Map<String, dynamic> toJson() => _$ImagesToJson(this);
}

@JsonSerializable()
class Employee {
  @JsonKey(name: 'workHours')
  WorkHours? workHours;
  @JsonKey(name: '_id')
  String? sId;
  @JsonKey(name: 'businessId')
  String? businessId;
  @JsonKey(name: 'employeeId')
  String? employeeId;
  String? designation;

  Employee({this.workHours, this.sId, this.businessId, this.employeeId, this.designation});

  factory Employee.fromJson(Map<String, dynamic> json) => _$EmployeeFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeToJson(this);
}

@JsonSerializable()
class WorkHours {
  @JsonKey(name: 'startTime')
  String? startTime;
  @JsonKey(name: 'endTime')
  String? endTime;

  WorkHours({this.startTime, this.endTime});

  factory WorkHours.fromJson(Map<String, dynamic> json) => _$WorkHoursFromJson(json);

  Map<String, dynamic> toJson() => _$WorkHoursToJson(this);
}

@JsonSerializable()
class References {
  String? name;
  String? email;
  String? mobile;
  String? id;
  @JsonKey(name: 'isEndorsed')
  int? isEndorsed;

  References({this.name, this.email, this.mobile, this.id, this.isEndorsed});

  factory References.fromJson(Map<String, dynamic> json) => _$ReferencesFromJson(json);

  Map<String, dynamic> toJson() => _$ReferencesToJson(this);
}
