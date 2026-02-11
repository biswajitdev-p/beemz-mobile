part of 'map_route_view.dart';

enum DrivingMode { driving, walking, bicycling, transit }

class MapRouteProvider extends BaseProvider {
  final CustomInfoWindowController customInfoWindowController = CustomInfoWindowController();
  Set<Marker> markers = {};
  Set<Polyline> polyLines = {};
  Completer<GoogleMapController> controller = Completer();
  GoogleMapController? googleMapController;
  double latitude = 0.0;
  late LatLng source = const LatLng(0.0, 0.0);
  late LatLng destination = const LatLng(0.0, 0.0);
  double longitude = 0.0;
  String? mapStyle;
  String? distance = '';
  String? duration = '';
  cm.ClusterManager? manager;
  late MapRouteArgument argument;
  cm.Cluster<Place>? cluster;
  Dio dio = Dio();
  MapRoute? mapRoute;
  late final Uint8List _markerIcon;
  DrivingMode drivingMode = DrivingMode.driving;

  MapRouteProvider(super.context, this.argument);

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    manager?.setMapId(controller.mapId, withUpdate: true);
    markers.add(await getStartMarker());
    markers.add(await getSourceMarker());
    // markers.add(await getDestinationMarker(cluster!));
    notifyListeners();
  }

  Future<void> onCreateRoute(LatLng start, LatLng end) async {
    var distanceMatrix = await dio.get(
      "https://maps.googleapis.com/maps/api/distancematrix/json",
      queryParameters: {
        "origins": "${start.latitude},${start.longitude}",
        "destinations": "${end.latitude},${end.longitude}",
        "mode": drivingMode == DrivingMode.bicycling ? DrivingMode.driving : drivingMode.name,
        "key": AppConstants.distanceAndPlaceKey
      },
    );

    DistanceMatrixResponse distanceMatrixResponse = DistanceMatrixResponse.fromJson(distanceMatrix.data);

    distance = distanceMatrixResponse.rows![0].elements![0].distance?.text;
    duration = distanceMatrixResponse.rows![0].elements![0].duration?.text;

   // Log.success("Distance Are ::- $distance");
   // Log.success("Duration Are ::- $duration");

    var data = {
      "origin": "${start.latitude},${start.longitude}",
      "destination": "${end.latitude},${end.longitude}",
      "mode": drivingMode == DrivingMode.bicycling ? DrivingMode.driving : drivingMode.name,
      "key": AppConstants.distanceAndPlaceKey
    };

    var response = await dio.get(
      "https://maps.googleapis.com/maps/api/directions/json",
      queryParameters: data,
    );
    mapRoute = MapRoute.fromJson(response.data);

 //   Log.success(mapRoute);
    if ((mapRoute?.routes ?? []).isNotEmpty) {
      createRoute(mapRoute!.routes![0].overviewPolyline!.points!);
      //Log.debug("GetDirectionRoute: ${mapRoute!.routes}");
    } else {
      //Log.debug("NoDirectionRouteFound");
      showRouteNotFound();
    }
  }

  Future<void> onTapDrivingMode(DrivingMode mode) async {
    drivingMode = mode;
    switch (drivingMode) {
      case DrivingMode.driving:
       // Log.success("Mode Are ::- ${drivingMode.name}");
        break;
      case DrivingMode.bicycling:
      //  Log.success("Mode Are ::- ${drivingMode.name}");
        break;
      case DrivingMode.walking:
      //  Log.success("Mode Are ::- ${drivingMode.name}");
        break;
      case DrivingMode.transit:
       // Log.success("Mode Are ::- ${drivingMode.name}");
        break;
    }
    onCreateRoute(source, destination);
    notifyListeners();
  }

  void onCameraMovement() async {
    manager?.updateMap();

    LatLngBounds visibleRegion = await googleMapController!.getVisibleRegion();
    LatLng center = LatLng(
      ((visibleRegion.northeast.latitude + visibleRegion.southwest.latitude) / 2).toStringAsFixed(6).toDouble(),
      ((visibleRegion.northeast.longitude + visibleRegion.southwest.longitude) / 2).toStringAsFixed(6).toDouble(),
    );

    notifyListeners();
  }

  Future<void> onNavigateTap() async {
    var directionUrl = "";

    if (Platform.isAndroid) {
        directionUrl =  "google.navigation:q=${destination.latitude},${destination.longitude}&mode=${drivingMode == DrivingMode.bicycling ? DrivingMode.driving : drivingMode.name.substring(0, 1)}";
    }

    if (Platform.isIOS) {
      // directionUrl = "comgooglemapsurl://maps.google.com/?q=${destination.latitude},${destination.longitude}&directionsmode=${drivingMode == DrivingMode.bicycling ? DrivingMode.driving : drivingMode.name.toString()}";
        directionUrl =
            "maps://http://maps.apple.com/?daddr=${destination.latitude},${destination.longitude}&dirflg=${drivingMode == DrivingMode.walking ? "w" : drivingMode == DrivingMode.transit ? "r" : "d"}";
    }

    await launchUrl(directionUrl);
  }

  Future<Marker> getStartMarker() async {
    ui.FrameInfo? frameInfo;
    td.Uint8List? markerImageBytes;
    ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
    markerImageBytes = td.Uint8List.view(bd.buffer);
    final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
      markerImageBytes,
      targetWidth: 80,
    );
    frameInfo = await markerImageCodec.getNextFrame();
    return Marker(
        markerId: const MarkerId("1"),
        position: source,
        icon: await getMarkerBitmap(90, text: "", image: frameInfo.image, color: AppColor.red),
        visible: true);
  }

  Future<Marker> getSourceMarker() async {
    ui.FrameInfo? frameInfo;
    td.Uint8List? markerImageBytes;
    ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
    markerImageBytes = td.Uint8List.view(bd.buffer);
    final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
      markerImageBytes,
      targetWidth: 80,
    );
    frameInfo = await markerImageCodec.getNextFrame();
    return Marker(
        markerId: const MarkerId("2"),
        position: destination,
        icon: await getMarkerBitmap(90, text: "", image: frameInfo.image, color: AppColor.beige),
        visible: true);
  }

// Destination Location Marker
  Future<Marker> Function(cm.Cluster<Place>) get getDestinationMarker => (cluster) async {
        ui.FrameInfo? frameInfo;
        td.Uint8List? markerImageBytes;
        ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
        markerImageBytes = td.Uint8List.view(bd.buffer);
        final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
          markerImageBytes,
          targetWidth: 80,
        );
        frameInfo = await markerImageCodec.getNextFrame();
        return Marker(
            markerId: const MarkerId("2"),
            position: destination,
            icon: await getMarkerBitmap(
              90,
              text: "",
              image: frameInfo.image,
              color: cluster.isMultiple ? null : getColorForMarker(cluster.items.first),
            ),
            visible: true);
      };

  Future<BitmapDescriptor> getMarkerBitmap(int size, {String? text, ui.Image? image, Color? color}) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint1 = Paint()
      ..color = color ?? context.colorScheme.primary
      ..strokeWidth = 10;
    final Paint paint2 = Paint()..color = /*image != null ? Colors.transparent : */ Colors.white;

    final Offset center = Offset(size / 2, size / 2);

    var paint3 = Paint()
      ..color = color ?? context.colorScheme.primary
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, size / 2.2, paint1);
    // canvas.drawCircle(center, size / 2.8, paint2);
    canvas.drawLine(Offset(size / 2, size - 10), Offset(size / 2, size + 44), paint3);

    if (image != null) {
      var drawImageWidth = 5.0;
      var drawImageHeight = (-size.toDouble() * .0001) + 5;

      Path path = Path()
        ..addOval(Rect.fromCenter(
            center: center, width: (image.width / 1.25).toDouble(), height: (image.height / 1.25).toDouble()));

      canvas.clipPath(path);
      // canvas.drawImage(image, Offset(drawImageWidth, drawImageHeight), Paint());
      canvas.save();
    } else {
      if (text != null) {
        TextPainter painter = TextPainter(textDirection: TextDirection.ltr);

        painter.text = TextSpan(
          text: text,
          style: TextStyle(fontSize: size / 3, color: context.colorScheme.primary, fontWeight: FontWeight.normal),
        );
        painter.layout();

        painter.paint(
          canvas,
          Offset(size / 2 - painter.width / 2, size / 2 - painter.height / 2),
        );
      }
    }

    final img = await pictureRecorder.endRecording().toImage(size, size + 12);
    final data = await img.toByteData(format: ui.ImageByteFormat.png) as ByteData;

    return BitmapDescriptor.fromBytes(data.buffer.asUint8List());
  }

  getColorForMarker(Place place) {
    if (place.isGoogle) {
      return AppColor.colorGreen;
    }

    if (place.isBusiness) {
      return AppColor.pinSky;
    }

    // else
    if (!place.isGoogle && !place.isBusiness) {
      return null;
    }
  }

  Future<Marker> Function(cm.Cluster<Place>) get markerBuilder => (cluster) async {
        ui.FrameInfo? frameInfo;
        if (!cluster.isMultiple) {
          td.Uint8List? markerImageBytes;

          if (cluster.items.first.image == null) {
            ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
            markerImageBytes = td.Uint8List.view(bd.buffer);
          } else {
            final response = await http.get(Uri.parse(cluster.items.first.image!));
            markerImageBytes = response.bodyBytes;
          }
          final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
            markerImageBytes,
            targetWidth: 80,
          );
          frameInfo = await markerImageCodec.getNextFrame();
        }

        return Marker(
            markerId: MarkerId(cluster.isMultiple ? cluster.getId() : cluster.items.first.name.toString()),
            position: cluster.location,
            icon: await getMarkerBitmap(
              cluster.isMultiple ? 100 : 90,
              text: cluster.isMultiple ? cluster.count.toString() : "",
              image: cluster.isMultiple ? null : frameInfo?.image,
            ));
      };

  void createRoute(String encondedPoly) {
    polyLines.clear();
    polyLines.add(Polyline(
        polylineId: PolylineId(destination.toString()),
        width: 4,
        points: convertToLatLng(decodePoly(encondedPoly)),
        color: Colors.deepPurple));

    notifyListeners();
  }

  List<LatLng> convertToLatLng(List points) {
    List<LatLng> result = [];
    for (int i = 0; i < points.length; i++) {
      if (i % 2 != 0) {
        result.add(LatLng(points[i - 1], points[i]));
      }
    }
    return result;
  }

// DECODE POLY
  List decodePoly(String poly) {
    var list = poly.codeUnits;
    var lList = [];
    int index = 0;
    int len = poly.length;
    int c = 0;

    do {
      var shift = 0;
      int result = 0;

      do {
        c = list[index] - 63;
        result |= (c & 0x1F) << (shift * 5);
        index++;
        shift++;
      } while (c >= 32);

      if (result & 1 == 1) {
        result = ~result;
      }
      var result1 = (result >> 1) * 0.00001;
      lList.add(result1);
    } while (index < len);

    for (var i = 2; i < lList.length; i++) {
      lList[i] += lList[i - 2];
    }

    return lList;
  }

  void showRouteNotFound() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).routeNotAvailable,
                    style: context.textTheme.displayLarge,
                  ),
                  /*const Gap(16),
                  Text(
                    S.of(context).noAnyRouteAvailableForYourDestination,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),*/
                  const Gap(22),
                  InkWell(
                    onTap: (){
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 36),
                      decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).btnOkay,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
