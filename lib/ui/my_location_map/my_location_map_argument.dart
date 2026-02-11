import 'package:data/data.dart';

class LocationMapArgument {
  List<MyActivity> myData;
  String? type;
  String? name;
  String? userImage;
  String? userId;
  GeoTag? geoTag;
  EventModel? event;
  final PermissionData? permissions;

  LocationMapArgument({
    this.myData = const [],
    this.type,
    this.name,
    this.userImage,
    this.userId,
    this.geoTag,
    this.event,
    this.permissions,
  });
}

class AllDay {
  String? day;

  AllDay({this.day});
}
