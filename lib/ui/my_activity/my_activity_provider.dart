part of 'my_activity_view.dart';

class MyActivityProvider extends BaseProvider {
  List<MyActivity> myActivityList = [];
  String? index;
  String? mapStyle;
  GoogleMapController? googleMapController;
  Set<Marker> markers = {};
  DateFormat? date;
  String? formatted;
  String? time;
  Map<String, List<MyActivity>> myData = {};
  double? lat;
  double? long;
  Completer<GoogleMapController> controller = Completer();
  late cm.ClusterManager manager;
  final CustomInfoWindowController customInfoWindowController = CustomInfoWindowController();
  final TrackTrace? trackTrace;

  final UserRepository _userRepository = Singletons.I<UserRepository>();

  MyActivityProvider(super.context, this.trackTrace) {
    //Log.debug("type :: ${trackTrace?.type}");
    if (trackTrace?.type == "Profile") {
      getMyActivity();
    } else {
      //Log.debug("userId  :: ${trackTrace?.userId}");
      getUserActivity(trackTrace?.userId);
    }

    notificationRead(NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION.value);
  }

  Future<void> getMyActivity() async {
    await processData<List<MyActivity>>(_userRepository.getMyActivity(), onSuccess: (response) {
      myActivityList.addAll(response);
      for (var element in myActivityList) {
        DateTime y = DateTime.parse(element.createdAt!).toLocal();
        date = DateFormat('dd/MM/yyyy');
        formatted = date!.format(y);
        element.formattedDate = formatted;

        DateTime t = DateTime.parse(element.createdAt!).toLocal();
        date = DateFormat('HH:mm a');
        time = date!.format(t);
        element.formattedTime = time;
      }

      myData = myActivityList.groupBy((MyActivity e) {
        lat = e.locations?.location?.coordinates.last;
      //  Log.success("Latitude ::- ${e.locations?.location?.coordinates.last}");
     //   Log.success("Longitude ::- $long");
        long = e.locations?.location?.coordinates.first;
        time = e.formattedTime!;
        return e.formattedDate!;
      });
    });
    notifyListeners();
  }

  Future<void> getUserActivity(String? userId) async {
    await processData<dynamic>(_userRepository.getUserActivity(userId), onSuccess: (response) {
      myActivityList.addAll(response);
      for (var element in myActivityList) {
        DateTime y = DateTime.parse(element.createdAt!).toLocal();
        date = DateFormat('dd/MM/yyyy');
        formatted = date!.format(y);
        element.formattedDate = formatted;

        DateTime t = DateTime.parse(element.createdAt!).toLocal();
        date = DateFormat('HH:mm a');
        time = date!.format(t);
        element.formattedTime = time;
      }

      myData = myActivityList.groupBy((MyActivity e) {
        lat = e.locations?.location?.coordinates.last;
        long = e.locations?.location?.coordinates.first;
        time = e.formattedTime!;
        return e.formattedDate!;
      });
    });
    notifyListeners();
  }

  onTapOpenMap(value) {
    index = value;
    notifyListeners();
  }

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
    canvas.drawCircle(center, size / 2.8, paint2);
    canvas.drawLine(Offset(size / 2, size - 10), Offset(size / 2, size + 44), paint3);

    if (image != null) {
      var drawImageWidth = 5.0;
      var drawImageHeight = (-size.toDouble() * .0001) + 5;

      Path path = Path()..addOval(Rect.fromCenter(center: center, width: (image.width / 1.25).toDouble(), height: (image.height / 1.25).toDouble()));

      canvas.clipPath(path);
      canvas.drawImage(image, Offset(drawImageWidth, drawImageHeight), Paint());
      canvas.save();
    }

    final img = await pictureRecorder.endRecording().toImage(size, size + 12);
    final data = await img.toByteData(format: ui.ImageByteFormat.png) as ByteData;

    return BitmapDescriptor.fromBytes(data.buffer.asUint8List());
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
          position: LatLng(lat!, long!),
          icon: await getMarkerBitmap(cluster.isMultiple ? 100 : 90,
              text: cluster.isMultiple ? cluster.count.toString() : "",
              image: cluster.isMultiple ? null : frameInfo?.image,
              color: cluster.isMultiple ? null : getColorForMarker(cluster.items.first)),
        );
      };

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("info");
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    markers.add(await getStartMarker());
    notifyListeners();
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
        position: LatLng(lat!, long!),
        icon: await getMarkerBitmap(
          90,
          text: "",
          image: frameInfo.image,
        ),
        visible: true);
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

  void _updateMarkers(Set<Marker> marker) {
    markers = marker;
    //Log.debug('Updated ${markers.length} markers');
    notifyListeners();
  }

  void onTapDirection(index) {
    var activity = myData.keys.toList()[index];
  //  Log.error("info ::${json.encode(myData[activity])}");
  //  Log.error("info ::${json.encode(myData[activity.length])}");
    Navigator.of(context).pushNamed(MyLocationMapView.routeName,
        arguments: LocationMapArgument(
            myData: myData[activity] ?? [],
            userImage: trackTrace?.userImage ?? "",
            type: 'onDate',
            name: trackTrace!.name,
            userId: trackTrace?.userId,
            permissions: trackTrace?.permissions));
  }

  void onTapShowAllDirection() {
   // Log.error("infos ::${json.encode(myActivityList)}");
    Navigator.of(context).pushNamed(MyLocationMapView.routeName,
        arguments: LocationMapArgument(
            myData: myActivityList,
            type: 'allDate',
            userImage: trackTrace?.userImage ?? "",
            name: trackTrace!.name,
            userId: trackTrace?.userId,
            permissions: trackTrace?.permissions));
  }

  void notificationRead(String types) {
    processData<dynamic>(_userRepository.readAllNotificationByType(types), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == types) {
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
      notifyListeners();
    });
  }
}
