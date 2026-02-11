part of 'model.dart';

@JsonSerializable()
class MyActivity {
  String? id;
  @JsonKey(name: 'location')
  ActivityLocation? locations;
  double? distance;
  @JsonKey(name: 'createdAt')
  String? createdAt;
  @JsonKey(name: 'formattedDate')
  String? formattedDate;
  @JsonKey(name: 'formattedTime')
  String? formattedTime;

  MyActivity({this.id, this.locations, this.distance, this.createdAt, this.formattedDate, this.formattedTime});

  factory MyActivity.fromJson(Map<String, dynamic> json) => _$MyActivityFromJson(json);

  Map<String, dynamic> toJson() => _$MyActivityToJson(this);
}

@JsonSerializable()
class ActivityLocation {
  String? address;
  String? type;
  Location? location;

  ActivityLocation({this.type, this.location, this.address});

  factory ActivityLocation.fromJson(Map<String, dynamic> json) => _$ActivityLocationFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityLocationToJson(this);
}
