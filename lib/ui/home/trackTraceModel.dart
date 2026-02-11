import 'package:data/data.dart';

class TrackTrace {
  String? type;
  String? userId;
  String? date;
  String? name;
  String? userImage;
  final PermissionData? permissions;

  TrackTrace({
    this.type,
    this.userImage,
    this.userId,
    this.name,
    this.date,
    this.permissions,
  });
}
