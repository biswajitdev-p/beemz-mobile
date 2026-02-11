part of 'model.dart';

@JsonSerializable()
class MapRoute {
  List<GeocodedWaypoints>? geocodedWaypoints;
  List<Routes>? routes;
  String? status;

  MapRoute({this.geocodedWaypoints, this.routes, this.status});

  factory MapRoute.fromJson(Map<String, dynamic> json) => _$MapRouteFromJson(json);

  Map<String, dynamic> toJson() => _$MapRouteToJson(this);
}

@JsonSerializable()
class GeocodedWaypoints {
  String? geocoderStatus;
  String? placeId;
  List<String>? types;

  GeocodedWaypoints({this.geocoderStatus, this.placeId, this.types});

  factory GeocodedWaypoints.fromJson(Map<String, dynamic> json) => _$GeocodedWaypointsFromJson(json);

  Map<String, dynamic> toJson() => _$GeocodedWaypointsToJson(this);
}

@JsonSerializable()
class Routes {
  Bounds? bounds;
  String? copyrights;
  List<Legs>? legs;
  Polylines? overviewPolyline;
  String? summary;
  List<dynamic>? warnings;
  List<dynamic>? waypointOrder;

  Routes(
      {this.bounds,
      this.copyrights,
      this.legs,
      this.overviewPolyline,
      this.summary,
      this.warnings,
      this.waypointOrder});

  factory Routes.fromJson(Map<String, dynamic> json) => _$RoutesFromJson(json);

  Map<String, dynamic> toJson() => _$RoutesToJson(this);
}

@JsonSerializable()
class Bounds {
  Northeast? northeast;
  Northeast? southwest;

  Bounds({this.northeast, this.southwest});

  factory Bounds.fromJson(Map<String, dynamic> json) => _$BoundsFromJson(json);

  Map<String, dynamic> toJson() => _$BoundsToJson(this);
}

@JsonSerializable()
class Northeast {
  double? lat;
  double? lng;

  Northeast({this.lat, this.lng});

  factory Northeast.fromJson(Map<String, dynamic> json) => _$NortheastFromJson(json);

  Map<String, dynamic> toJson() => _$NortheastToJson(this);
}

@JsonSerializable()
class Legs {
  Distance? distance;
  Distance? duration;
  String? endAddress;
  Northeast? endLocation;
  String? startAddress;
  Northeast? startLocation;
  List<Steps>? steps;
  List<dynamic>? trafficSpeedEntry;
  List<dynamic>? viaWaypoint;

  Legs(
      {this.distance,
      this.duration,
      this.endAddress,
      this.endLocation,
      this.startAddress,
      this.startLocation,
      this.steps,
      this.trafficSpeedEntry,
      this.viaWaypoint});

  factory Legs.fromJson(Map<String, dynamic> json) => _$LegsFromJson(json);

  Map<String, dynamic> toJson() => _$LegsToJson(this);
}

@JsonSerializable()
class Distance {
  String? text;
  int? value;

  Distance({this.text, this.value});

  factory Distance.fromJson(Map<String, dynamic> json) => _$DistanceFromJson(json);

  Map<String, dynamic> toJson() => _$DistanceToJson(this);
}

@JsonSerializable()
class Steps {
  Distance? distance;
  Distance? duration;
  Northeast? endLocation;
  String? htmlInstructions;
  Polylines? polyline;
  Northeast? startLocation;
  String? travelMode;
  String? maneuver;

  Steps(
      {this.distance,
      this.duration,
      this.endLocation,
      this.htmlInstructions,
      this.polyline,
      this.startLocation,
      this.travelMode,
      this.maneuver});

  factory Steps.fromJson(Map<String, dynamic> json) => _$StepsFromJson(json);

  Map<String, dynamic> toJson() => _$StepsToJson(this);
}

@JsonSerializable()
class Polylines {
  String? points;

  Polylines({this.points});

  factory Polylines.fromJson(Map<String, dynamic> json) => _$PolylinesFromJson(json);

  Map<String, dynamic> toJson() => _$PolylinesToJson(this);
}

@JsonSerializable()
class DistanceMatrixResponse {
  List<Rows>? rows;

  DistanceMatrixResponse({this.rows});

  factory DistanceMatrixResponse.fromJson(Map<String, dynamic> json) => _$DistanceMatrixResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DistanceMatrixResponseToJson(this);
}

@JsonSerializable()
class Rows {
  List<Elements>? elements;

  Rows({this.elements});

  factory Rows.fromJson(Map<String, dynamic> json) => _$RowsFromJson(json);

  Map<String, dynamic> toJson() => _$RowsToJson(this);
}

@JsonSerializable()
class Elements {
  Distance? distance;
  Distance? duration;
  String? status;

  Elements({this.distance, this.duration, this.status});

  factory Elements.fromJson(Map<String, dynamic> json) => _$ElementsFromJson(json);

  Map<String, dynamic> toJson() => _$ElementsToJson(this);
}
