part of 'all_business_location_map_view.dart';

class AllBusinessLocationMapProvider extends BaseProvider {
  List<BusinessAddress> businessAddressList = [];
  List<EventAddress> eventAddressList = [];
  GoogleMapController? googleMapController;
  double latitude = 0.00;
  double longitude = 0.00;
  String? mapStyle;
  late cm.ClusterManager manager;
  Completer<GoogleMapController> controller = Completer();
  Set<Marker> markers = {};
  List<BusinessTrace> locationItems = [];
  final CustomInfoWindowController customInfoWindowController = CustomInfoWindowController();
  AllBusinessMapArgument businessArgument;

  AllBusinessLocationMapProvider(super.context, {required this.businessArgument}) {
    //myActivityList = businessArgument.myActivityList;
    manager =cm. ClusterManager<BusinessTrace>([], _updateMarkers,
        markerBuilder: markerBuilder,
        extraPercent: 0.01,
        // Optional : This number represents the percentage (0.2 for 20%) of latitude and longitude (in each direction) to be considered on top of the visible map bounds to render clusters. This way, clusters don't "pop out" when you cross the map.
        stopClusteringZoom: 15.0);
  }

  void onCameraMovement() async {
    manager.updateMap();

    LatLngBounds visibleRegion = await googleMapController!.getVisibleRegion();
    LatLng center = LatLng(
      ((visibleRegion.northeast.latitude + visibleRegion.southwest.latitude) / 2).toStringAsFixed(6).toDouble(),
      ((visibleRegion.northeast.longitude + visibleRegion.southwest.longitude) / 2).toStringAsFixed(6).toDouble(),
    );

    notifyListeners();
  }

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    getLocation();
    manager.setMapId(controller.mapId, withUpdate: true);
    notifyListeners();
  }

  void _updateMarkers(Set<Marker> marker) {
    markers = marker;
    //Log.debug('Updated ${markers.length} markers');
    notifyListeners();
  }

  Future<Marker> Function(cm.Cluster<BusinessTrace>) get markerBuilder => (cluster) async {
        ui.FrameInfo? frameInfo;
        td.Uint8List? markerImageBytes;
        try {
          if (!cluster.isMultiple) {
            if (businessAddressList.isEmpty) {
              if ((businessArgument.event?.video ?? []).isEmpty && (businessArgument.event?.image ?? []).isEmpty) {
                ByteData bd = await rootBundle.load(AppImages.eventPngPlaceholder);
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                final response = await http.get(Uri.parse(getEventImage()));
                markerImageBytes = response.bodyBytes;
              }
            } else {
              if (cluster.items.first.image.isNullOrEmpty) {
                ByteData bd = await rootBundle.load(AppImages.businessPngPlaceholder);
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                final response = await http.get(Uri.parse(Singletons.I.environment.config.imageUrl + cluster.items.first.image!));
                markerImageBytes = response.bodyBytes;
              }
            }
            final ui.Codec markerImageCodec = await ui.instantiateImageCodec(markerImageBytes, targetHeight: 80, targetWidth: 80, allowUpscaling: true);
            frameInfo = await markerImageCodec.getNextFrame();
          }
        } catch (e) {
          // ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
          ByteData bd = await rootBundle.load(businessAddressList.isEmpty ? AppImages.eventPngPlaceholder : AppImages.businessPngPlaceholder);
          markerImageBytes = td.Uint8List.view(bd.buffer);
          final ui.Codec markerImageCodec = await ui.instantiateImageCodec(markerImageBytes, targetHeight: 80, targetWidth: 80, allowUpscaling: true);
          frameInfo = await markerImageCodec.getNextFrame();
        }
        return Marker(
          markerId: MarkerId(cluster.isMultiple ? cluster.getId() : cluster.items.first.id.toString()),
          position: cluster.location,
          onTap: () {
            print('---- $cluster');

            if (!cluster.isMultiple) {
              var markerItem = cluster.items.first;

              // //Log.debug("markerItem :::::${jsonEncode(markerItem)}");

              customInfoWindowController.addInfoWindow!(
                ClipPath(
                  clipper: InviteClipper(),
                  clipBehavior: Clip.hardEdge,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 0),
                    // margin: const EdgeInsets.only(top: 60),
                    child: InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (businessArgument.businessAddressList.isNotEmpty) ...[
                                const Gap(8),
                                Text(
                                  markerItem.name ?? "",
                                  style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis),
                                  textAlign: TextAlign.start,
                                ),
                                const Gap(2),
                                Text(
                                  markerItem.locationName,
                                  style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surfaceVariant, letterSpacing: 0.1),
                                  textAlign: TextAlign.start,
                                  maxLines: businessArgument.businessAddressList.isNotEmpty ? 2 : 5,
                                  overflow: TextOverflow.clip,
                                ),
                              ],
                              const Gap(8),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppImage.asset(
                                    AppImages.locationBlack,
                                    fit: BoxFit.cover,
                                    height: 15,
                                    width: 15,
                                    color: context.colorScheme.onSurfaceVariant,
                                  ),
                                  const Gap(8),
                                  Flexible(
                                    child: Text(
                                      markerItem.address ?? "",
                                      style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis),
                                      textAlign: TextAlign.start,
                                      maxLines: businessArgument.businessAddressList.isNotEmpty ? 2 : 5,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ),
                                  const Gap(8),
                                  GestureDetector(
                                    onTap: () async {
                                      Navigator.of(context).pushNamed(
                                        MapRouteView.routeName,
                                        arguments: MapRouteArgument(
                                            source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0, pref.geoTag?.location?.coordinates.first ?? 0),
                                            destination: LatLng(
                                              cluster.location.latitude,
                                              cluster.location.longitude,
                                            ),
                                            cluster: null),
                                      );
                                    },
                                    child: AppImage.asset(
                                      AppImages.navigation,
                                      color: context.colorScheme.primary,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        )),
                  ),
                ),
                cluster.location,
              );
            }
          },
          // infoWindow: const InfoWindow(title: "HELLOOO", anchor: Offset(0.5, 2.0)),
          icon: await _getMarkerBitmap(cluster.isMultiple ? 100 : 90,
              text: cluster.isMultiple ? cluster.count.toString() : "",
              image: cluster.isMultiple ? null : frameInfo?.image,
              color: cluster.isMultiple ? null : businessAddressList.isEmpty ? fromHex(businessArgument.event?.colorCode ?? "") : getColorForMarker(cluster.items.first)),
        );
      };

  Future<BitmapDescriptor> _getMarkerBitmap(int size, {String? text, ui.Image? image, Color? color}) async {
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
    canvas.drawCircle(center, size / 2.8, paint2);
    canvas.drawLine(Offset(size / 2, size - 10), Offset(size / 2, size + 44), paint3);

    if (image != null) {
      var drawImageWidth = 5.0;
      var drawImageHeight = (-size.toDouble() * .0001) + 5;

      Path path = Path()..addOval(Rect.fromCenter(center: center, width: (image.width / 1.25).toDouble(), height: (image.height / 1.25).toDouble()));

      canvas.clipPath(path);
      canvas.drawImage(image, Offset(drawImageWidth, drawImageHeight), Paint());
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

  getColorForMarker(BusinessTrace place) {
    return AppColor.pinSky;
  }

  void getLocation() async {
    /*var locationPermission = await PermissionHelper.location(context).checkPermission();

    if (locationPermission) {
      //Log.debug("PermissionGranted");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;
    } else {
      latitude = -26.204444;
      longitude = 28.045556;
    }*/

    if (businessArgument.businessAddressList.isNotEmpty) {
      longitude = businessAddressList.first.location?.coordinates.first ?? 28.045556;
      latitude = businessAddressList.first.location?.coordinates.last ?? -26.204444;
    } else {
      longitude = eventAddressList.first.location?.coordinates.first ?? 28.045556;
      latitude = eventAddressList.first.location?.coordinates.last ?? -26.204444;
    }

    moveMapCamera(LatLng(latitude, longitude));
    notifyListeners();
  }

  Future<void> moveMapCamera(LatLng latLng) async {
    if (googleMapController != null) {
      await googleMapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: latLng,
            zoom: 17.0,
          ),
        ),
      );
      createMarkers();
    }
  }

  void createMarkers() {
    locationItems.clear();
    //Log.debug("GetBusinessLocationListLength: ${businessAddressList.length}");
    if (businessAddressList.isNotEmpty) {
      List<BusinessTrace> items = List.from(
        businessAddressList.mapIndexed(
          (e, index) => BusinessTrace(
              id: e.id,
              name: e.businessName,
              locationName: e.businessLocationName ?? "",
              image: e.image ?? "",
              latLng: LatLng(e.location!.coordinates.last, e.location!.coordinates.first),
              area: e.businessLocationName,
              address: e.physicalAddress),
        ),
      );

      locationItems.addAll(List.from(items));
    } else {
      List<BusinessTrace> items = List.from(
        eventAddressList.mapIndexed(
          (e, index) => BusinessTrace(
              id: e.id,
              name: "",
              locationName: e.physicalAddress ?? "",
              image: "",
              latLng: LatLng(e.location!.coordinates.last, e.location!.coordinates.first),
              area: "",
              address: e.physicalAddress),
        ),
      );

      locationItems.addAll(List.from(items));
    }

    manager.setItems(locationItems);
    notifyListeners();
  }

  String getEventImage() {
    var event = businessArgument.event!;
    var image = (event.image ?? []).isNotEmpty
        ? (event.image ?? []).first
        : (event.video ?? []).isNotEmpty
            ? (event.video ?? []).first.thumbnail
            : "";
    return "${Singletons.I.environment.config.imageVideo}$image";
  }
}

class BusinessTrace with cm.ClusterItem {
  String? id;
  String? address;
  String? name;
  String? area;
  String image;
  String locationName;
  final LatLng latLng;

  BusinessTrace({
    this.id,
    this.address,
    this.area,
    required this.latLng,
    this.name,
    required this.image,
    required this.locationName,
  });

  @override
  LatLng get location => latLng;
}
