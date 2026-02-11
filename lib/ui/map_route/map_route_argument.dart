import 'package:beemz/ui/home/home_page_view.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapRouteArgument {
  final LatLng source;
  final LatLng destination;
  cm.Cluster<Place>? cluster;
  final String name;
  final String placeId;

  MapRouteArgument({
    this.source = const LatLng(0.0, 0.0),
    this.destination = const LatLng(0.0, 0.0),
    this.cluster,
    this.name = "",
    this.placeId = "",
  });
}
