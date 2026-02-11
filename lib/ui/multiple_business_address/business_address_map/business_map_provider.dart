part of 'business_map_view.dart';

class BusinessMapProvider extends BaseProvider {
  GoogleMapController? googleMapController;
  Set<Marker> markers = {};
  double lat = 0.0;
  double long = 0.0;
  BusinessMapProvider(super.context);

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;

    markers.add(await getStartMarker());
    notifyListeners();
  }

  Future<Marker> getStartMarker() async {
    return Marker(
      markerId: const MarkerId("1"),
      position: LatLng(lat, long),
      icon: BitmapDescriptor.defaultMarker,
    );
  }
}
