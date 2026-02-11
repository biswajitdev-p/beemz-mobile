part of 'my_location_map_view.dart';

class MyLocationMapProvider extends BaseProvider {
  GoogleMapController? googleMapController;
  double latitude = -26.204444;
  double longitude = 28.045556;
  String? mapStyle;
  String day = '';
  List<AllDay> days = [];
  bool isLocation = true;

  late cm.ClusterManager manager;
  Completer<GoogleMapController> controller = Completer();
  Set<Marker> markers = {};
  final CustomInfoWindowController customInfoWindowController = CustomInfoWindowController();
  Map<String, List<MyActivity>> myData = {};
  List<MyActivity> myActivityList = [];
  MyActivity? selectedMyActivity;
  List<Trace> locationItems = [];

  LocationMapArgument locationArgs;

  final List<StreamSubscription> listStreamSubscription = [];
  var locationPermission = false;

  MyLocationMapProvider(super.context, this.locationArgs) {
    manager = cm.ClusterManager<Trace>([], _updateMarkers,
        markerBuilder: markerBuilder,
        extraPercent: 0.01,
        // Optional : This number represents the percentage (0.2 for 20%) of latitude and longitude (in each direction) to be considered on top of the visible map bounds to render clusters. This way, clusters don't "pop out" when you cross the map.
        stopClusteringZoom: 15.0);

    listStreamSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
    //createMarkers();
  }

  Future<void> _onBusEvent(BusEvent event) async {
    switch (event.tag) {
      case "submitLocation":
        setLocationInMap(event.data);
        break;
      case "submitLocationNotFound":
        /*ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("location is not available")),
        );*/
        Navigator.of(context).pop(false);
        break;
    }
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

  getColorForMarker(Trace place) {
    //Log.debug("SelectedData: ${place.formattedDate}");
    final dateName = format.DateFormat('EEEE').format(format.DateFormat("dd/MM/yyyy").parse(place.formattedDate ?? ""));
   // Log.success("Day Name ::- $dateName");
    switch (dateName) {
      case "Sunday":
        return AppColor.red.shade500;
      case "Monday":
        return AppColor.orange;
      case "Tuesday":
        return AppColor.pinSky;
      case "Wednesday":
        return AppColor.error;
      case "Thursday":
        return AppColor.lightBlue;
      case "Friday":
        return AppColor.pink;
      case "Saturday":
        return AppColor.colorGreen;
    }
  }

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    handleLoader(true);
    if (locationArgs.type == "liveLocation") {
      // loading please wait a few seconds
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("loading please wait a few seconds")),
      );
      //Log.debug("GetSetGo");
      currentLocationRequest();
      //createMarkers();
    }
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    getLocation();
    manager.setMapId(controller.mapId, withUpdate: true);
    notifyListeners();
  }

  void getLocation() async {
    var isPermissionGranted = await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context).checkPermission(showDeniedDialog: true);
            //Log.debug("PermissionGranted $locationPermission");
          }
          setLatLong();
        });
      } else {
        locationPermission = await PermissionHelper.location(context).checkPermission(showDeniedDialog: true);
        setLatLong();
      }
    } else {
      locationPermission = true;
      setLatLong();
    }
  }

  void setLatLong() async {
    // var locationPermission = await PermissionHelper.location(context).checkPermission(showDeniedDialog: false);

    if (locationPermission) {
      if (!pref.isLocationTimerStart) {
        eventBus.fire(AppConstants.locationPermissionGranted);
      }
      //Log.debug("PermissionGranted");
      //Position position = await Geolocator.getCurrentPosition();
      if (locationArgs.type != "liveLocation" && locationArgs.type != "fromChat") {
        longitude = myActivityList.first.locations?.location?.coordinates.first ?? 0.0;
        latitude = myActivityList.first.locations?.location?.coordinates.last ?? 0.0;
      }
    } else {
      if (locationArgs.type != "liveLocation" && locationArgs.type != "fromChat") {
        longitude = myActivityList.first.locations?.location!.coordinates.first ?? 28.045556;
        latitude = myActivityList.first.locations?.location!.coordinates.last ?? -26.204444;
      }
    }
    moveMapCamera(LatLng(latitude, longitude));
    isLocation = false;
    notifyListeners();
  }

  Future<void> moveMapCamera(LatLng latLng, {bool isFromClick = false}) async {
    handleLoader(false);
    if (googleMapController != null) {
      /*if (locationArgs.type == "liveLocation") {
        //Log.debug("Get Set Go");
        currentLocationRequest();
        createMarkers();
      } else*/
      if (locationArgs.type == "fromChat") {
        chatUserLocation();
      } else {
        await googleMapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: latLng,
              zoom: isFromClick ? 19.0 : 17.0,
            ),
          ),
        );
        if (!isFromClick) {
          createMarkers(onSuccess: (moved) {});
        }
      }
    }
  }

  Future<void> chatUserLocation() async {
    var geoTag = locationArgs.geoTag;
    //Log.debug("GetGeoTagData: ${geoTag?.toJson()}");
    locationItems.add(Trace(
        latLng: LatLng(
          geoTag?.coordinates.last ?? 0,
          geoTag?.coordinates.first ?? 0,
        ),
        id: locationArgs.userId,
        formattedDate: format.DateFormat('dd/MM/yyyy').format(DateTime.now()),
        locations: ActivityLocation(address: geoTag?.name ?? geoTag?.address, type: "", location: Location(coordinates: geoTag!.coordinates))));

    await googleMapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(geoTag.coordinates.last, geoTag.coordinates.first),
          zoom: 17.0,
        ),
      ),
    );

    manager.setItems(locationItems);
    notifyListeners();
  }

  Future<Marker> Function(cm.Cluster<Trace>) get markerBuilder => (cluster) async {
        ui.FrameInfo? frameInfo;
        td.Uint8List? markerImageBytes;

        try {
          if (!cluster.isMultiple) {
            if(locationArgs.type == 'fromAllEvent' || locationArgs.type == 'fromEvent'){
              if ((locationArgs.event?.video ?? []).isEmpty && (locationArgs.event?.image ?? []).isEmpty) {
                ByteData bd = await rootBundle.load(AppImages.eventPngPlaceholder);
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                final response = await http.get(Uri.parse(getEventImage()));
                markerImageBytes = response.bodyBytes;
              }
            } else {
              if (locationArgs.userImage.isNullOrEmpty) {
                ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                final response = await http.get(Uri.parse(Singletons.I.environment.config.imageUrl + (locationArgs.userImage ?? "")));
                markerImageBytes = response.bodyBytes;
              }
            }

            final ui.Codec markerImageCodec = await ui.instantiateImageCodec(markerImageBytes, targetHeight: 80, targetWidth: 80, allowUpscaling: true);
            frameInfo = await markerImageCodec.getNextFrame();
            // ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
            // markerImageBytes = td.Uint8List.view(bd.buffer);
            // final ui.Codec markerImageCodec = await ui.instantiateImageCodec(markerImageBytes, targetHeight: 80, targetWidth: 80, allowUpscaling: true);
            // frameInfo = await markerImageCodec.getNextFrame();
          }
        } catch (e) {
          ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
          markerImageBytes = td.Uint8List.view(bd.buffer);
          final ui.Codec markerImageCodec = await ui.instantiateImageCodec(markerImageBytes, targetHeight: 80, targetWidth: 80, allowUpscaling: true);
          frameInfo = await markerImageCodec.getNextFrame();
        }
        return Marker(
          markerId: MarkerId(cluster.isMultiple ? cluster.getId() : cluster.items.first.id.toString()),
          position: cluster.location,
          onTap: () {
        //    print('---- $cluster');

            if (!cluster.isMultiple) {
              var markerItem = cluster.items.first;

              customInfoWindowController.addInfoWindow!(
                ClipPath(
                  clipper: InviteClipper(onDate: locationArgs.type == 'onDate'),
                  clipBehavior: Clip.hardEdge,
                  child: Container(
                    color: Colors.white,
                    padding: EdgeInsets.only(top: locationArgs.type == 'onDate' ? 8 : 36, left: 16, right: 16, bottom: 0),
                    // margin: const EdgeInsets.only(top: 60),
                    child: InkWell(
                      onTap: () {},
                      child: locationArgs.type == 'onDate'
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if ((markerItem.formattedTime ?? "").isNotEmpty) ...[
                                    CircleAvatar(
                                      backgroundColor: context.colorScheme.outline,
                                      radius: 15,
                                      child: AppImage.asset(
                                        AppImages.time,
                                        fit: BoxFit.cover,
                                        height: 15,
                                        width: 15,
                                        color: context.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const Gap(8),
                                  ],
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if ((markerItem.formattedTime ?? "").isNotEmpty) ...[
                                          Text(
                                            markerItem.formattedTime ?? "",
                                            style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis),
                                            textAlign: TextAlign.start,
                                          ),
                                          const Gap(8),
                                        ],
                                        Text(
                                          markerItem.locations?.address ?? "",
                                          style: context.textTheme.labelSmall!.copyWith(fontSize: 12, color: context.colorScheme.onSurfaceVariant),
                                        )
                                      ],
                                    ),
                                  ),
                                  const Gap(8),
                                  GestureDetector(
                                    onTap: () async {
                                      if (!(pref.userData?.permissions?.location.notShared ?? false)) {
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
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
                                        );
                                      }
                                    },
                                    child: AppImage.asset(
                                      AppImages.navigation,
                                      color: context.colorScheme.primary,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                ],
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: context.colorScheme.outline,
                                    radius: 15,
                                    child: const AppImage.asset(
                                      AppImages.calendar,
                                      fit: BoxFit.fill,
                                      height: 15,
                                      width: 15,
                                    ),
                                  ),
                                  const Gap(8),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          markerItem.formattedDate ?? "",
                                          style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis),
                                          textAlign: TextAlign.start,
                                        ),
                                        if ((markerItem.formattedTime ?? "").isNotEmpty) ...[
                                          const Gap(8),
                                          Text(
                                            markerItem.formattedTime ?? "",
                                            style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis),
                                            textAlign: TextAlign.start,
                                          ),
                                        ],
                                        const Gap(8),
                                        Text(
                                          markerItem.locations?.address ?? "",
                                          maxLines: 5,
                                          style: context.textTheme.labelSmall!.copyWith(fontSize: 12, color: context.colorScheme.onSurfaceVariant,overflow: TextOverflow.ellipsis),
                                        )
                                      ],
                                    ),
                                  ),
                                  const Gap(8),
                                  GestureDetector(
                                    onTap: () async {
                                      if (!(pref.userData?.permissions?.location.notShared ?? false)) {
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
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
                                        );
                                      }
                                    },
                                    child: AppImage.asset(
                                      AppImages.navigation,
                                      color: context.colorScheme.primary,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                ],
                              ),
                            ),
                    ),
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
              color: cluster.isMultiple ? null : locationArgs.type == 'fromAllEvent' || locationArgs.type == 'fromEvent' ? fromHex(locationArgs.event?.colorCode ?? "") : getColorForMarker(cluster.items.first)),
        );
      };

  void _updateMarkers(Set<Marker> marker) {
    markers = marker;
    //Log.debug('Updated ${markers.length} markers');
    notifyListeners();
  }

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

  Future<void> createMarkers({LatLng? latLng, String? id, required void Function(bool moved) onSuccess}) async {
    //Log.debug("CallCreateMarkers");
    locationItems.clear();
    if (latLng != null) {
      var locationData = myActivityList.firstWhere((element) => element.id == id);
      /* myActivityList.remove(locationData);
      myActivityList.insert(0, locationData);*/
      Trace trace = Trace(
          id: selectedMyActivity?.id,
          locations: selectedMyActivity?.locations,
          latLng: LatLng(selectedMyActivity?.locations?.location?.coordinates.last ?? 0.0, selectedMyActivity?.locations?.location?.coordinates.first ?? 0.0),
          distance: selectedMyActivity?.distance,
          createdAt: selectedMyActivity?.createdAt,
          formattedDate: selectedMyActivity?.formattedDate,
          formattedTime: selectedMyActivity?.formattedTime);
      locationItems.add(trace);
      manager.setItems(locationItems);
    } else {
      List<Trace> items = [];
      Future(() {
        items = List.from(myActivityList.mapIndexed((e, index) => Trace(
            id: e.id,
            locations: e.locations,
            latLng: LatLng(e.locations?.location?.coordinates.last ?? 0.0, e.locations?.location?.coordinates.first ?? 0.0),
            distance: e.distance,
            createdAt: e.createdAt,
            formattedDate: e.formattedDate,
            formattedTime: e.formattedTime)));
      }).then((value) {
        locationItems.addAll(List.from(items));
        manager.setItems(locationItems);
      });
    }

    if (locationItems.isNotEmpty) {
      handleLoader(true);
      await googleMapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: latLng ?? locationItems.first.location,
            zoom: 19.0,
          ),
        ),
      );
      handleLoader(false);
      onSuccess(true);
    }
  }

  Future<void> currentLocationRequest() async {
   // Log.success("UserId ::- ${locationArgs.type}");

    if (locationArgs.userId != null) {
      var userId = locationArgs.userId;
      RequestLocation requestLocation = RequestLocation(to: userId ?? "", from: pref.userData?.id ?? "");
      var jsonData = requestLocation.toJson();
      //Log.debug("GetRequestLocationData: $jsonData");
      socket.emit("requestLocation", jsonData);
    } else {
      RequestLocation requestLocation = RequestLocation(to: pref.userData?.id ?? "", from: pref.userData?.id ?? "");
      var jsonData = requestLocation.toJson();
      //Log.debug("GetRequestLocationData: $jsonData");
      socket.emit("requestLocation", jsonData);
    }
  }

  void setLocationInMap(data) {
    handleLoader(false);
    //Log.debug("GetSubmitLocation: $data");
    if (data != null) {
      GeoTag geoTag = GeoTag.fromJson(data["location"] ?? {});
      var from = data["from"];

      locationItems.add(Trace(
          latLng: LatLng(
            geoTag.coordinates.last,
            geoTag.coordinates.first,
          ),
          id: from,
          formattedDate:
              data["createdAt"] == null ? format.DateFormat('dd/MM/yyyy').format(DateTime.now()) : getConvertTime(data["createdAt"], format: 'dd/MM/yyyy'),
          formattedTime: data["createdAt"] == null ? format.DateFormat('HH:mm a').format(DateTime.now()) : getConvertTime(data["createdAt"], format: 'HH:mm a'),
          locations: ActivityLocation(address: geoTag.name ?? geoTag.address, type: "", location: Location(coordinates: geoTag.coordinates))));
      //notifyListeners();

      googleMapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(
              geoTag.coordinates.last,
              geoTag.coordinates.first,
            ),
            zoom: 17.0,
          ),
        ),
      );
    }
  }

  String getSubTitle() {
    /*(context.read<MyLocationMapProvider>().locationArgs.type == 'onDate' && widget.argument.name != null)
        ? setLocationSubTitle("${widget.argument.myData.first.formattedDate}")
        : context.read<MyLocationMapProvider>().locationArgs.type == 'liveLocation'
        ? setLocationSubTitle("current location")
        : widget.argument.myData.isNotEmpty && (widget.argument.name ?? "").isNotEmpty
        ? setLocationSubTitle(
        "${widget.argument.myData.last.formattedDate} - ${widget.argument.myData.first.formattedDate}")
        : widget.argument.myData.isNotEmpty && context.read<MyLocationMapProvider>().locationArgs.type == 'allDate'
        ? setLocationSubTitle(
        "${widget.argument.myData.last.formattedDate} - ${widget.argument.myData.first.formattedDate}")
        : widget.argument.myData.isNotEmpty && (widget.argument.name ?? "").isEmpty
        ? setLocationSubTitle("${widget.argument.myData.first.formattedDate}")
        : const SizedBox.shrink(),*/
    if (locationArgs.type == 'onDate' && locationArgs.name != null) {
      return "${locationArgs.myData.first.formattedDate}";
    } else if (locationArgs.type == 'fromPost' && locationArgs.name != null) {
      return "${locationArgs.myData.first.formattedDate}";
    } else if (locationArgs.type == 'fromEvent' && locationArgs.name != null) {
      return "${locationArgs.myData.first.formattedDate}";
    } else if (locationArgs.type == 'fromAllEvent' && locationArgs.name != null) {
      return "event locations";
    } else if (locationArgs.type == 'liveLocation') {
      return "current location";
    } else if ((locationArgs.myData.isNotEmpty && (locationArgs.name ?? "").isNotEmpty) || locationArgs.myData.isNotEmpty && locationArgs.type == 'allDate') {
      return "${locationArgs.myData.last.formattedDate} - ${locationArgs.myData.first.formattedDate}";
    }
    /*else if(locationArgs.myData.isNotEmpty && locationArgs.type == 'allDate'){
      return "${locationArgs.myData.last.formattedDate} - ${locationArgs.myData.first.formattedDate}";
    }*/
    else if (locationArgs.myData.isNotEmpty && (locationArgs.name ?? "").isEmpty) {
      return "${locationArgs.myData.first.formattedDate}";
    } else {
      return "";
    }
  }

  void showBottomSheet() {
    myActivityList.sort((a, b) {
      return (b.createdAt ?? "").compareTo(a.createdAt ?? "");
    });

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.4,
          maxChildSize: 0.4,
          minChildSize: 0.25,
          builder: (BuildContext context, ScrollController scrollController) {
            return ListView.builder(
              controller: scrollController,
              physics: const ScrollPhysics(),
              padding: const EdgeInsets.only(top: 20),
              itemCount: myActivityList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () async {
                    double longitude = myActivityList[index].locations?.location?.coordinates.first ?? 0.0;
                    double latitude = myActivityList[index].locations?.location?.coordinates.last ?? 0.0;
                    selectedMyActivity = myActivityList[index];
                    notifyListeners();
                    createMarkers(
                      latLng: LatLng(latitude, longitude),
                      id: myActivityList[index].id,
                      onSuccess: (moved) {
                        Navigator.of(context).pop();
                      },
                    );
                  },
                  child: Column(
                    children: [
                      if ((index == 0 || (index != 0 && myActivityList[index].formattedDate != myActivityList[index - 1].formattedDate)) &&
                          locationArgs.type != 'onDate' && locationArgs.type != 'fromPost' && locationArgs.type != 'fromEvent'&& locationArgs.type != 'fromAllEvent') ...[
                        const Padding(
                          padding: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 10),
                          child: Divider(
                            thickness: 4,
                            color: AppColor.lightGrey,
                          ),
                        ),
                        Text(
                          myActivityList[index].formattedDate ?? "",
                          style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 10),
                          child: Divider(
                            thickness: 4,
                            color: AppColor.lightGrey,
                          ),
                        ),
                        const Gap(10),
                      ],
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                myActivityList[index].locations?.address ?? "",
                                style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Gap(10),
                            Text(
                              myActivityList[index].formattedTime ?? "",
                              style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void closeSelectedLocation() {
    selectedMyActivity = null;
    createMarkers(
      onSuccess: (moved) {},
    );
    notifyListeners();
  }

  void navigate() {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
            source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0, pref.geoTag?.location?.coordinates.first ?? 0),
            destination: LatLng(
              selectedMyActivity?.locations?.location?.coordinates.last ?? 0.0,
              selectedMyActivity?.locations?.location?.coordinates.first ?? 0.0,
            ),
            cluster: null),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
    }
  }

  String getEventImage() {
    var event = locationArgs.event!;
    var image = (event.image ?? []).isNotEmpty ? (event.image ?? []).first :  (event.video ?? []).isNotEmpty ? (event.video ?? []).first.thumbnail : "";
    return "${Singletons.I.environment.config.imageVideo}$image";
  }
}

class Trace with cm.ClusterItem {
  String? id;
  ActivityLocation? locations;
  double? distance;
  String? createdAt;
  String? formattedDate;
  String? formattedTime;
  final LatLng latLng;

  Trace({this.id, this.locations, this.distance, this.createdAt, this.formattedDate, this.formattedTime, required this.latLng});

  @override
  LatLng get location => latLng;
}
