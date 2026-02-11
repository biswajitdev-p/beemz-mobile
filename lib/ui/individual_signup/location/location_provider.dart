part of 'location.dart';

class LocationProvider extends BaseProvider {
  Completer<GoogleMapController> mapController = Completer();
  TextEditingController locationController = TextEditingController();
  BitmapDescriptor? customIcon;
  Set<Marker> markers = {};

  //Position? position;
  PickResult? selectedPlace;
  LatLng? updateAddress;
  GoogleMapController? googleMapController;
  dynamic latitude;
  dynamic longitude;
  double? searchLat;
  double? searchLong;
  String? mapStyle;
  AddressArgument? argument;
  // String apiKey = "AIzaSyC5SwiM0cp2RTcV0oImhD1AU-eCgQygdkg";
  String apiKey = AppConstants.googleApiKey;
  TextEditingController searchController = TextEditingController();
  double mapZoom = 14;
  var locationPermission = false;

  LocationProvider(BuildContext context, {this.argument}) : super(context) {
    getLocation();
  }

  addressView() {
    //Log.debug(
    //  'Goto Address return location ${Addresses(latitude: searchLat ?? latitude, longitude: searchLong ?? longitude)}');
    Navigator.pop(
        context,
        Addresses(
            latitude: updateAddress?.latitude == null
                ? searchLat ?? latitude
                : updateAddress!.latitude,
            longitude: updateAddress?.longitude == null
                ? searchLong ?? longitude
                : updateAddress!.longitude));
    // notifyListeners();
  }

  void onCameraMovement() async {
    LatLngBounds visibleRegion = await googleMapController!.getVisibleRegion();
    LatLng center = LatLng(
      ((visibleRegion.northeast.latitude + visibleRegion.southwest.latitude) /
              2)
          .toStringAsFixed(6)
          .toDouble(),
      ((visibleRegion.northeast.longitude + visibleRegion.southwest.longitude) /
              2)
          .toStringAsFixed(6)
          .toDouble(),
    );

    num distance = SphericalUtils.computeDistanceBetween(
        Point(center.latitude, center.longitude),
        Point(searchLat ?? latitude, searchLong ?? longitude));
    //Log.debug("GetDistance: $distance");
    notifyListeners();
  }

  setMarkers() async {
    if (argument?.type != 'updateAddress') {
      //if (position != null) {
      markers.add(
        Marker(
            markerId: const MarkerId("1"),
            position: LatLng(searchLat ?? latitude, searchLong ?? longitude),
            flat: false,
            consumeTapEvents: true,
            draggable: true,
            visible: true,
            icon: await getMarkerIcon(AppImages.backArrow)),
      );
      //}
    } else {
      markers.add(
        Marker(
            markerId: const MarkerId("1"),
            position: (argument!.bulkLatitude.isNullOrEmpty &&
                    argument!.bulkLongitude.isNullOrEmpty)
                ? LatLng(argument!.latitude, argument!.longitude)
                : LatLng(double.parse(argument!.bulkLatitude!),
                    double.parse(argument!.bulkLongitude!)),
            flat: false,
            consumeTapEvents: true,
            draggable: true,
            visible: true,
            icon: await getMarkerIcon(AppImages.backArrow)),
      );
    }
    notifyListeners();
  }

  onTapMap(LatLng latLng) async {
    //Log.debug("GetMapLatLong: ${latLng.latitude},${latLng.longitude}");
    markers.add(
      Marker(
        markerId: const MarkerId("1"),
        position: LatLng(latLng.latitude, latLng.longitude),
        flat: false,
        consumeTapEvents: true,
        draggable: true,
        visible: true,
        icon: await getMarkerIcon(AppImages.backArrow),
      ),
    );

    updateAddress = LatLng(latLng.latitude, latLng.longitude);
    notifyListeners();
  }

/*  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;
    getLocation();
    notifyListeners();
  }*/

  void currentLocation() {
    googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        bearing: 0,
        target: LatLng(latitude, longitude),
        zoom: mapZoom,
      ),
    ));
    notifyListeners();
  }

  void defaultLocation() {
    latitude = -26.204444;
    longitude = 28.045556;
    //Log.debug("PermissionDenyLAT_LNG:- Lat: $latitude, Long: $longitude");
    //Log.debug("AddressType: ${argument?.type}");
    moveMapCamera(LatLng(latitude, longitude));
    if (argument?.type != 'updateAddress') {
      moveMapCamera(LatLng(latitude, longitude));
    }
    notifyListeners();
  }

  void getLocation() async {
    //defaultLocation();
    var isPermissionGranted =
        await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context)
                .checkPermission(showDeniedDialog: true);
            //Log.debug("PermissionGranted $locationPermission");
          }
          setLatLong();
        });
      } else {
        locationPermission = await PermissionHelper.location(context)
            .checkPermission(showDeniedDialog: true);
        setLatLong();
      }
    } else {
      locationPermission = true;
      setLatLong();
    }
  }

  void setLatLong() async {
    /*var locationPermission = await PermissionHelper.location(context).checkPermission(showDeniedDialog: false);
    //Log.debug("PermissionGranted $locationPermission");*/

    if (locationPermission) {
      if (!pref.isLocationTimerStart) {
        eventBus.fire(AppConstants.locationPermissionGranted);
      }
      //Log.debug("PermissionGranted");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;
      //Log.debug("PermissionGrantedLAT_LNG:- Lat: $latitude, Long: $longitude");
      if (argument?.type != 'updateAddress') {
        moveMapCamera(LatLng(latitude, longitude));
      }
      onLocationTap();
      notifyListeners();
    } else {
      defaultLocation();
    }
  }

  Future<void> moveMapCamera(LatLng latLng) async {
    if (googleMapController != null) {
      await googleMapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: latLng,
            zoom: mapZoom,
          ),
        ),
      );
    }
  }

  Future<BitmapDescriptor> getMarkerIcon(String image) async {
    return BitmapDescriptor.defaultMarker;
  }

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    if (argument?.type != 'updateAddress') {
      onCurrentLocation();
    } else {
      setMarkers();
    }
    notifyListeners();
  }

  onLocationTap() async {
    try {
      var locationPermission =
          await PermissionHelper.location(context).checkPermission();
      if (locationPermission) return onCurrentLocation();
    } catch (e) {
      //Log.debug('e :: $e');
    }
  }

  onCurrentLocation() async {
    try {
      var position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      latitude = position.latitude;
      longitude = position.longitude;
      setMarkers();
      notifyListeners();
    } catch (e) {
      //Log.debug('E : $e');
    }
  }

  void onPlaceSelect(Prediction? prediction) {
    context.hideKeyboard();
    //Log.debug("GetSearchLatLong: Lat: ${prediction?.lat}, Long: ${prediction?.lng}");
    searchController.text = prediction?.description ?? "";

    searchLat = prediction?.lat.toDouble() ?? 0;
    searchLong = prediction?.lng.toDouble() ?? 0;

    googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        bearing: 0,
        target: LatLng(searchLat ?? latitude, searchLong ?? longitude),
        zoom: mapZoom,
      ),
    ));
    onTapMap(LatLng(searchLat ?? latitude, searchLong ?? longitude));
    notifyListeners();
    searchController.selection = TextSelection.fromPosition(
        TextPosition(offset: (prediction?.description ?? "").length));
  }

  bool isLocationPermissionGranted() {
    if ((pref.userData?.permissions?.location.withPublic ?? true) ||
        locationPermission) {
      if (latitude == -26.204444 || longitude == 28.045556) {
        return false;
      } else {
        return true;
      }
    } else {
      return false;
    }
  }
}
