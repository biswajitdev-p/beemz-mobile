part of 'home_page_view.dart';

class HomePageProvider extends BaseProvider {
  //List<CategoryData> categoryList = [];
  GoogleMapController? googleMapController;

  // Lat: -26.204444,
  // Long:  28.045556
  double latitude = 0.0;
  double longitude = 0.0;
  double appOpenLatitude = 0.00;
  double appOpenLongitude = 0.00;
  double? lastLatitude;
  double circleRadius = 0.0;
  bool _isDisposed = false; // Flag to track if the provider is disposed
  String selectedProfileId = '0';
  double? lastLongitude;
  String? mapStyle;
  late cm.ClusterManager manager;
  int selectedIndex = 0;
  String selectedMessageSubject = "";
  Marker currentMarker = const Marker(markerId: MarkerId(""));

  Completer<GoogleMapController> controller = Completer();
  Set<Marker> markers = {};
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final CustomInfoWindowController customInfoWindowController =
      CustomInfoWindowController();
  TextEditingController reasonController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  bool _searchArea = false;
  bool isShowMap = true;
  bool isNoDataFound = false;
  double googleSearchLatitude = 0.00;
  double googleSearchLongitude = 0.00;
  List<AddMoreData> addMoreList = [];
  List<LocationUserData> locationUserDataList = [];
  List<LocationUserData> locationFilterUserDataList = [];
  List<LocationBusinessData> locationBusinessDataList = [];
  List<LocationBusinessData> locationFilterBusinessDataList = [];
  List<LocationBothData> locationBothDataList = [];
  final List<StreamSubscription> listStreamSubscription = [];
  List<GroupMembers> listGroupMember = [];
  List<GroupMembers> listFilterGroupMember = [];
  List<Place> locationItems = [];
  List<BusinessCategoryData> categoryListData = [];
  List<BusinessSubjectCategoryData> businesssubjectcategoryListData = [];
  List<SubjectCategoryData> subjectListData = [];
  List<SubjectListData> filterSubjectListData = [];
  Dio dio = Dio();
  NearBySearch? nearBySearch;
  BusinessCategoryData? selectedCategory;
  var eventDateFormat = "yyyy-MM-dd HH:mm:ss";

  int status = 1;
  double filterDistance = 20;
  bool isHomeSelect = true;
  bool isSocialsSelect = false;
  bool isChatSelect = false;
  bool isEventsSelect = false;
  bool isRideSelect = false;
  bool locationPermission = false;
  bool locationAlwaysPermission = false;

  double mapZoom = 18;

  int notificationCount = 0;

  static List<Widget> widgetOptions = <Widget>[
    const HomePageView(),
    const SizedBox.shrink(),
    const InboxListView(),
    const SizedBox.shrink(),
    const SizedBox.shrink(),
  ];

  List<TrustRating> ratingList = [
    TrustRating(id: 1),
    TrustRating(id: 2),
    TrustRating(id: 3),
    TrustRating(id: 4),
    TrustRating(id: 5),
  ];
  bool isFilterApply = false;
  bool isCustomDistance = false;
  bool isFirstTime = true;
  String trustLevel = "";
  List<SocialsData> postList = [];

  // SocialsData socialsData;
  List<AllEventData> eventList = [];
  List<AllEventData> eventFilterList = [];

  Timer? _timer;

  TextEditingController searchController = TextEditingController();

  HomePageProvider(super.context) {
    manager = cm.ClusterManager<Place>([], _updateMarkers,
        markerBuilder: markerBuilder,
        extraPercent: 0.001,
        // Optional : This number represents the percentage (0.2 for 20%) of latitude and longitude (in each direction) to be considered on top of the visible map bounds to render clusters. This way, clusters don't "pop out" when you cross the map.
        stopClusteringZoom: mapZoom);

    listStreamSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);

    if (pref.isLogin) {
      updatePushToken();
      getLocationFromBG();
      // initPlatformState();
      getSubjectList();
      getBusinesssubjectcategorylist();
    }
  }

  @override
  void onCreate() {
    print(
        '2222222222222222222222222222222yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy2222222222');
    _getiplocation();
    _getCurrentPosition();
    if (pref.isLogin) {
      print(
          '2222222222222222222222222222222yyrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrryyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy2222222222');
      unReadNotificationCount();
      getUserProfile();
      getBusinesssubjectcategorylist();
      getConfigurable();
      if (pref.isAppleLoginFirst) {
        showUserNameDialog();
      }
      // getGroup();
    }
    print("data is check == ${pref.isBusinessSelect}");
    if (pref.isBusinessSelect) {
      getBusinessProfile(
          isBusinessProfileSelect: true,
          businessId: pref.userData?.businessId,
          showLoading: false);
      print("data is to check == ${pref.isBusinessSelect}");
    }
    super.onCreate();
  }

  @override
  void dispose() {
    _isDisposed = true; //
    for (var subscription in listStreamSubscription) {
      subscription.cancel();
    }
    _timer?.cancel();
    super.dispose();
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Location services are disabled. Please enable the services')));
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permissions are denied')));
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Location permissions are permanently denied, we cannot request permissions.')));
      return false;
    }
    return true;
  }

  Future<void> _getiplocation() async {
    final locationData = await lookupUserLocation();
    lat = locationData['latitude'];
    long = locationData['longitude'];
    latitude = locationData['latitude'];
    longitude = locationData['longitude'];
    notifyListeners();
  }

  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();
    print("$hasPermission 99999999999999999999999999999999");

    if (!hasPermission) {
      return;
//     final locationData = await lookupUserLocation();
//       lat = locationData['latitude'];
//       long = locationData['longitude'];

// print("latitudelongitude${latitude}${longitude}");
    } else {
      await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high)
          .then((Position position) {
        lat = position.latitude ?? 0.0;
        long = position.longitude ?? 0.0;
      }).catchError((e) {
        debugPrint(e);
      });
    }
  }

//   Future<void> _getCurrentPosition() async {
//   //     final locationData = await lookupUserLocation();
//   //     lat = locationData['latitude'];
//   //     long = locationData['longitude'];
//   //       appOpenLatitude = lat;
//   // appOpenLongitude = long;
//     final hasPermission = await _handleLocationPermission();
//     print("$hasPermission 99999999999999999999999999999999");

//     if (!hasPermission) {
// //     final locationData = await lookupUserLocation();
// //       lat = locationData['latitude'];
// //       long = locationData['longitude'];
// //       latitude=locationData['latitude'];
// //       longitude=locationData['longitude'];
// // print("latitudelongitude${latitude}${longitude}");
//     }
//     else{
//     await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
//         .then((Position position) {
//       lat = position.latitude ?? 0.0;
//       long = position.longitude ?? 0.0;
//     }).catchError((e) {
//       debugPrint(e);
//     });
//     }
//   }

  Future<void> _onBusEvent(BusEvent event) async {
    switch (event.tag) {
      case AppConstants.updateEvent:
        getEventList(isFromBusEvent: true);
        break;
      case AppConstants.friendStatusChanged:
        onFriendStatusChanged(event.data);
        break;
      case AppConstants.backgroundNotificationFetch:
        getLocation();
        break;
      case AppConstants.openPersonalGlobalNotificationDialog:
        PersonalGlobalNotification notificationData =
            event.data as PersonalGlobalNotification;
        pref.personalGlobalNotification = null;

        personalGlobalNotification(
          context,
          title: notificationData.title,
          desc: notificationData.body,
        );
        //readNotification(id: notificationData.id);

        break;
      case AppConstants.checkLocationTimeDifference:
        checkLocationDifference();
        break;
      case "app_in_foreground":
        getUserListFromLocation();
        getGroup(callBusiness: false);
        getEventList(showLoading: false);
        //  getPostList(lastId: "", showLoading: false);
        break;
      case "online":
        //Log.debug("GetOnlineData");

        var userId = event.data["from"];
        var status = event.data["status"];

        ///List Data
        var locationDataList =
            List<LocationBothData>.from(locationBothDataList);
        var listIndex =
            locationDataList.indexWhere((element) => element.id == userId);

        if (listIndex != -1) {
          var chat = locationDataList[listIndex].copyWith(online: status == 1);

          //Log.debug(
          //  "GetListOnlineUserName: ${locationDataList[listIndex].fullName}, ${locationDataList[listIndex].name}, $status");

          locationDataList
            ..removeAt(listIndex)
            ..insert(listIndex, chat);

          locationBothDataList = List<LocationBothData>.from(locationDataList);

          notifyListeners();
        }

        ///Map Data
        var locationMapList = List<Place>.from(locationItems);
        var mapIndex =
            locationMapList.indexWhere((element) => element.id == userId);

        if (mapIndex != -1) {
          var chat = locationMapList[mapIndex].copyWith(online: status == 1);

          //Log.debug(
          // "GetOnlineUserName: ${locationMapList[mapIndex].userName}, ${locationMapList[mapIndex].name}");

          locationMapList
            ..removeAt(mapIndex)
            ..insert(mapIndex, chat);

          locationItems = List<Place>.from(locationMapList);

          notifyListeners();
        }

        /*var chats = event.data as List<dynamic> */
        /*["chats"] as List<dynamic>*/
        /*;

        var listChats = List<LocationBothData>.from(locationBothDataList);

        listChats = listChats.map((e) {
          var chat = chats.firstWhere((element) => element["senderId"] == e.id, orElse: () => null);
          //Log.debug("GetOnlineData: $chat");
          if (chat != null) {
            e = e.copyWith(online: chat["status"] == 1);
          }
          return e;
        }).toList();

        locationBothDataList = listChats;

        var locationsList = List<Place>.from(locationItems);

        listChats = listChats.map((e) {
          var chat = chats.firstWhere((element) => element["senderId"] == e.id, orElse: () => null);
          //Log.debug("GetOnlineLocationData: $chat");
          if (chat != null) {
            e = e.copyWith(online: chat["status"] == 1);
          }
          return e;
        }).toList();

        locationItems = locationsList;

        notifyListeners();*/
        break;
      case "notificationCountUpdating":
        unReadNotificationCount();
        break;
    }
  }

  Future<void> readNotification({required String id}) async {
    processData<dynamic>(
      _userRepository.readNotification(id: id),
      showLoading: false,
      onSuccess: (response) async {},
    );
  }

  void getSubjectList() {
    processData<List<SubjectCategoryData>>(_authRepository.getSubjectList(),
        showLoading: false, onSuccess: (onSuccess) {
      subjectListData = List<SubjectCategoryData>.from(onSuccess);
      print(
          '--eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee----------------->>>>>>>>subjectListData-----');
      //  inspect(subjectListData);
      print(
          '--------eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee----------->>>>>>>>subjectListData-----');
      pref.subjectData = SubjectData(subjectCategoryList: subjectListData);
      notifyListeners();
    });
  }

  void getBusinesssubjectcategorylist() {
    processData<List<BusinessSubjectCategoryData>>(
        _authRepository.getBusinesssubjectcategorylist(),
        showLoading: false, onSuccess: (onSuccess) {
      businesssubjectcategoryListData =
          List<BusinessSubjectCategoryData>.from(onSuccess);

      notifyListeners();
    });
  }

  void getAllBusiness() {
    processData<List<BusinessListModel>>(
      _authRepository.getListBusiness(),
      showLoading: false,
      onSuccess: (data) {
        data.insert(
          0,
          BusinessListModel(
            name: pref.userData?.fullName.toString() ?? "",
            image: pref.userData?.profilePic.toString() ?? "",
            id: "0",
            isSelected: false,
          ),
        );

        var businessListData = BusinessListData(businessListModel: data);
        pref.businessListData = businessListData;
        if (!_isDisposed) {
          notifyListeners();
        }
      },
    );
  }

  void getLocation() async {
    var isPermissionGranted =
        await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context)
                .checkPermission(showDeniedDialog: true);
            //Log.debug("PermissionGranted $locationPermission");
            checkAlwaysLocationPermission();
          } else {
            print("455555555");
            setLatLong();
          }
        });
      } else {
        locationPermission = await PermissionHelper.location(context)
            .checkPermission(showDeniedDialog: true);
        checkAlwaysLocationPermission();
      }
    } else {
      locationPermission = true;
      checkAlwaysLocationPermission();
    }
  }

  Future<void> checkAlwaysLocationPermission() async {
    if (locationPermission) {
      locationAlwaysPermission = await PermissionHelper.locationAlways(context)
          .checkPermission(isFromAlwaysLocation: true, showDeniedDialog: false);
      setLatLong();
    } else {
      setLatLong();
    }
  }

  void setLatLong() async {
    if (locationPermission) {
      if (!pref.isLocationTimerStart) {
        eventBus.fire(AppConstants.locationPermissionGranted);
      }
      /*lc.Location().enableBackgroundMode(enable: true);
      lc.Location().changeNotificationOptions(iconName:"@drawable/ic_notification");*/
      //Log.debug("PermissionGranted");
      print("1111111111111111111111111111111111111111111111111ififif");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;

      appOpenLatitude = latitude;
      appOpenLongitude = longitude;
      //Log.debug("PermissionGranted LAT_LNG: $latitude, $longitude,");

      /*lc.Location().onLocationChanged.listen((locationData) {
        //Log.debug("GetChangedLocation: ${locationData.latitude}, ${locationData.longitude}");
        // longitude = locationData.longitude ?? 0;
        // latitude = locationData.latitude ?? 0;
        getAndSaveGeoTag(latitude: locationData.latitude ?? 0, longitude: locationData.longitude ?? 0);
      });*/

      moveMapCamera(LatLng(latitude, longitude));
      submitLocation();
      setCurrentMarker();
      /*if (isFirstTime) {
        getContacts(); // todo Contact Permission
      }*/
      if (!_isDisposed) {
        notifyListeners();
      }
    } else {
      // Lat: -26.204444,
      // Long:  28.045556
      print("1111111111111111111111111111111111111111111111111elseesle");

      final locationData = await lookupUserLocation();
      latitude = locationData['latitude'];
      longitude = locationData['longitude'];
      print("latitudelongitude${latitude}${longitude}");
      appOpenLatitude = latitude;
      appOpenLongitude = longitude;
      await moveMapCamera(LatLng(latitude, longitude));
      submitLocation();
      await setCurrentMarker();
      // by ajay - if not having permission we are not going to save
      //submitLocation();
      /*if (isFirstTime) {
        getContacts(); // todo Contact Permission
      }*/
      if (!_isDisposed) {
        notifyListeners();
      }
    }

    //Log.debug("PermissionGrantedLAT_LNG231: $latitude, $longitude");

    LocationInterval locationInterval1 =
        LocationInterval(longitude: longitude, latitude: latitude);
    pref.currentLocation = locationInterval1;
    pref.globalSearchLocation = locationInterval1;
    //Log.debug(
    //   "PermissionGrantedLAT_LNG231123: ${pref.globalSearchLocation?.longitude}, ${pref.globalSearchLocation?.latitude}");
  }

  Future<Map<String, dynamic>> lookupUserLocation() async {
    final response = await http
        .get(Uri.parse('https://api.ipregistry.co?key=tmfeo32hmi80xmyn'));

    if (response.statusCode == 200) {
      // return json.decode(response.body)['location']['country']['name'];
      final data = jsonDecode(response.body)["location"];
      print(data);
      return {
        'latitude': data['latitude'],
        'longitude': data['longitude'],
      };
    } else {
      throw Exception('Failed to get user country from IP address');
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
      searchArea();
    }
  }

  getUserProfile() {
    print(
        "getUserProfile ----------------home provider-------------------------------");

    processData<UserData>(
      _authRepository.getUserProfile(), showLoading: false,
      onSuccess: (data) {
        print(
            "getUserProfile --dataaaaaaaa--------------home provider-------------------------------");
        print("${data}dataaaaaaaa-------------------------------");
        pref.userData = data;
        if (pref.userData?.isProfileComplete == 0 && !pref.isProfileShow) {
          showCompleteUserProfileDialog();
        }
        getAllBusiness();
      },
      // showErrorMsg: true,
      // onFailure: (exception) {
      //   // if (exception is UnauthorizedException) {
      //     Navigator.of(context).pushReplacementNamed(LoginView.routeName);
      //   // }
      //   notifyListeners();
      // }
    );
  }

  getBusinessProfile(
      {bool isBusinessProfileSelect = false,
      bool showLoading = true,
      String? businessId}) {
    processData<BusinessData>(
        _authRepository.getBusinessProfile(
            id: businessId ?? selectedProfileId.toString()),
        showLoading: showLoading, onSuccess: (data) {
      
      if (data.isApprove == 1 && data.docsUploadStatus == 1) {
        pref.isBusinessVerify = true;
      } else {
        pref.isBusinessVerify = false;
      }

      if (data.docsUploadStatus == 0) {
        pref.isBusinessDocumentVerify = true;
        print("data docs == ${pref.isBusinessDocumentVerify}");
      }else{
        pref.isBusinessDocumentVerify = false;
        print("data 1 docs == ${pref.isBusinessDocumentVerify}");  
      }
      notifyListeners();
    });
  }

  void onCameraMovement() async {
    manager.updateMap();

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
        Point(lastLatitude ?? latitude, lastLongitude ?? longitude));
    //Log.debug("GetDistance: $distance");
    //Log.debug("LastLatLong: $lastLatitude, $lastLongitude, $isFirstTime");
    //Log.debug("UserDataListLength: ${locationUserDataList.length}");
    //Log.debug("CenterLatLong: ${center.latitude},${center.longitude}");

    LocationInterval locationInterval1 = LocationInterval(
        longitude: center.longitude, latitude: center.latitude);
    pref.globalSearchLocation = locationInterval1;

    /*if (!isFirstTime) {
      if (locationUserDataList.isEmpty && locationBusinessDataList.isEmpty) {
        _searchArea = true;
      } else {
        if ((distance / 1000) > 30) {
          _searchArea = true;
        } else {
          _searchArea = false;
        }
      }
    }*/
    if ((distance / 1000) > 30) {
      _searchArea = true;
      setGoogleSearch(isFromReset: true);
    } else {
      _searchArea = false;
      //Log.debug("CheckLocationItemsForManageList: ${locationItems.length}");
      if (!searchController.text.isNullOrEmpty && locationItems.isEmpty) {
        setGoogleSearch(
            isFromReset: false,
            latitude: center.latitude,
            longitude: center.longitude);
      }
    }
    context.hideKeyboard();
    notifyListeners();
  }

  void searchArea([bool search = false]) async {
    _searchArea = false;
    customInfoWindowController.hideInfoWindow?.call();

    LatLngBounds visibleRegion = await googleMapController!.getVisibleRegion();

    LatLng centerLatLng = LatLng(
      visibleRegion.southwest.latitude +
          (visibleRegion.northeast.latitude -
                  visibleRegion.southwest.latitude) /
              2,
      visibleRegion.southwest.longitude +
          (visibleRegion.northeast.longitude -
                  visibleRegion.southwest.longitude) /
              2,
    );

    int totalDistance = 0;
    totalDistance += calculateDistance(
            centerLatLng.latitude,
            centerLatLng.longitude,
            visibleRegion.northeast.latitude,
            visibleRegion.northeast.longitude)
        .toInt();

    if (search) {
      lastLongitude = centerLatLng.longitude;
      lastLatitude = centerLatLng.latitude;

      latitude = centerLatLng.latitude;
      longitude = centerLatLng.longitude;

      LocationInterval locationInterval1 = LocationInterval(
          longitude: centerLatLng.longitude, latitude: centerLatLng.latitude);
      pref.globalSearchLocation = locationInterval1;
    }

    //Log.debug(
    // "GetCurrentLatLong: $centerLatLng, TotalDistance: $totalDistance");
    //Log.debug("GetLastLatLong: $lastLongitude, $lastLatitude");
    //Log.debug("GetNewLatLong: $longitude, $latitude");
    getUserListFromLocation(
        latitude: search ? centerLatLng.latitude : latitude,
        longitude: search ? centerLatLng.longitude : longitude);
    getGroup(
        latitude: search ? centerLatLng.latitude : latitude,
        longitude: search ? centerLatLng.longitude : longitude);
    getEventList(
        latitude: search ? centerLatLng.latitude : latitude,
        longitude: search ? centerLatLng.longitude : longitude);
    // getPostList(lastId: "");
    notifyListeners();
  }

  void getBusinessListFromLocation({double? latitude, double? longitude}) {
    var locationData = LocationDataReq(
      lat: latitude ?? this.latitude,
      long: longitude ?? this.longitude,
      range: 50,
      search: searchController.text,
      skipId: "", /*pref.userData?.id*/
    );
    processData<List<LocationBusinessData>>(
      _authRepository.getBusinessListFromLocation(locationData),
      showLoading: false,
      onSuccess: (data) async {
        data = List<LocationBusinessData>.from(
            data.distinctBy((selector) => selector.businessAddressId));
        locationBusinessDataList.clear();
        locationBusinessDataList = List<LocationBusinessData>.from(data);

        //if (categoryListData.isEmpty) {
        manageCategoryList(
          businessDataList: isFilterApply
              ? locationFilterBusinessDataList
              : locationBusinessDataList,
          userDataList:
              isFilterApply ? locationFilterUserDataList : locationUserDataList,
          groupDataList:
              isFilterApply ? listFilterGroupMember : listGroupMember,
          eventDataList: isFilterApply ? eventList : eventList,
          postDataList: isFilterApply ? postList : postList,
        );

        manageList(
          latitude: latitude,
          longitude: longitude,
          userList:
              isFilterApply ? locationFilterUserDataList : locationUserDataList,
          businessList: isFilterApply
              ? locationFilterBusinessDataList
              : locationBusinessDataList,
          groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
          eventList: isFilterApply ? eventList : eventList,
        );
      },
    );
  }

  void getUserListFromLocation(
      {bool callBusiness = true, double? latitude, double? longitude}) {
    var locationData = LocationDataReq(
        lat: latitude ?? this.latitude,
        long: longitude ?? this.longitude,
        range: 30,
        search: searchController.text.trim().toLowerCase(),
        skipId: pref.userData?.id);
    //  Log.success("Response Data Change");
    processData<List<LocationUserData>>(
      _authRepository.getUserListFromLocation(locationData),
      showLoading: false,
      onSuccess: (data) async {
        locationUserDataList.clear();
        locationUserDataList = List<LocationUserData>.from(data);
        if (callBusiness) {
          getBusinessListFromLocation(
              latitude: latitude ?? this.latitude,
              longitude: longitude ?? this.longitude);
        } else {
          manageList(
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
            userList: isFilterApply
                ? locationFilterUserDataList
                : locationUserDataList,
            businessList: isFilterApply
                ? locationFilterBusinessDataList
                : locationBusinessDataList,
            groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
            eventList: isFilterApply ? eventList : eventList,
          );
        }
      },
    );
  }

  void _updateMarkers(Set<Marker> marker) {
    //Log.debug(marker);
    markers = marker;
    //Log.debug('Updated ${markers.length} markers');
    notifyListeners();
  }

  Future<BitmapDescriptor> _getMarkerBitmap(int size,
      {String? text, ui.Image? image, Color? color}) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint1 = Paint()
      ..color = color ?? context.colorScheme.primary
      ..strokeWidth = 10;
    final Paint paint2 = Paint()
      ..color = /*image != null ? Colors.transparent : */ Colors.white;

    final Offset center = Offset(size / 2, size / 2);

    var paint3 = Paint()
      ..color = color ?? context.colorScheme.primary
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, size / 2.2, paint1);
    canvas.drawCircle(center, size / 2.8, paint2);
    canvas.drawLine(
        Offset(size / 2, size - 10), Offset(size / 2, size + 44), paint3);

    if (image != null) {
      var drawImageWidth = 5.0;
      var drawImageHeight = (-size.toDouble() * .0001) + 5;

      Path path = Path()
        ..addOval(Rect.fromCenter(
            center: center,
            width: (image.width / 1.25).toDouble(),
            height: (image.height / 1.25).toDouble()));

      canvas.clipPath(path);
      canvas.drawImage(image, Offset(drawImageWidth, drawImageHeight), Paint());
      canvas.save();
    } else {
      if (text != null) {
        TextPainter painter = TextPainter(textDirection: TextDirection.ltr);

        painter.text = TextSpan(
          text: text,
          style: TextStyle(
              fontSize: size / 3,
              color: context.colorScheme.primary,
              fontWeight: FontWeight.normal),
        );
        painter.layout();

        painter.paint(
          canvas,
          Offset(size / 2 - painter.width / 2, size / 2 - painter.height / 2),
        );
      }
    }

    final img = await pictureRecorder.endRecording().toImage(size, size + 12);
    final data =
        await img.toByteData(format: ui.ImageByteFormat.png) as ByteData;

    return BitmapDescriptor.fromBytes(data.buffer.asUint8List());
  }

  Future<Marker> Function(cm.Cluster<Place>) get markerBuilder =>
      (cluster) async {
        ui.FrameInfo? frameInfo;
        td.Uint8List? markerImageBytes;
        try {
          //Log.debug("markerBuilder info:: ${cluster.items.first.image} ");
          //Log.debug("cluster.isMultiple:: ${cluster.isMultiple} ");

          if (!cluster.isMultiple) {
            if (cluster.items.first.isEvent) {
              if ((cluster.items.first.eventVideo?.thumbnail ?? "").isEmpty &&
                  (cluster.items.first.eventImage ?? "").isEmpty) {
                ByteData bd = await rootBundle
                    .load(getImagePlaceHolder(cluster.items.first));
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                if ((cluster.items.first.eventVideo != null)) {
                  final response = await http.get(Uri.parse(
                      Singletons.I.environment.config.videoThumbNail +
                          (cluster.items.first.eventVideo?.thumbnail ?? "")));
                  markerImageBytes = response.bodyBytes;
                } else {
                  final response = await http.get(Uri.parse(
                      Singletons.I.environment.config.imageVideo +
                          (cluster.items.first.eventImage ?? "")));
                  markerImageBytes = response.bodyBytes;
                }
              }
            } else {
              if (cluster.items.first.image.isNullOrEmpty) {
                ByteData bd = await rootBundle
                    .load(getImagePlaceHolder(cluster.items.first));
                markerImageBytes = td.Uint8List.view(bd.buffer);
              } else {
                if (cluster.items.first.isGoogle) {
                  final response =
                      await http.get(Uri.parse(cluster.items.first.image!));
                  markerImageBytes = response.bodyBytes;
                } else {
                  final response = await http.get(Uri.parse(
                      Singletons.I.environment.config.imageUrl +
                          cluster.items.first.image!));
                  markerImageBytes = response.bodyBytes;
                }
              }
            }
            final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
                markerImageBytes,
                targetHeight: 80,
                targetWidth: 80,
                allowUpscaling: true);
            frameInfo = await markerImageCodec.getNextFrame();
          }
        } catch (e) {
          // ByteData bd = await rootBundle.load(AppImages.userPlaceHolderPinImage);
          ByteData bd =
              await rootBundle.load(getImagePlaceHolder(cluster.items.first));
          markerImageBytes = td.Uint8List.view(bd.buffer);
          final ui.Codec markerImageCodec = await ui.instantiateImageCodec(
              markerImageBytes,
              targetHeight: 80,
              targetWidth: 80,
              allowUpscaling: true);
          frameInfo = await markerImageCodec.getNextFrame();
        }
        return Marker(
          markerId: MarkerId(cluster.isMultiple
              ? cluster.getId()
              : cluster.items.first.isBusiness
                  ? cluster.items.first.businessAddressId.toString()
                  : cluster.items.first.userId.toString()),
          // : cluster.items.first.name.toString()),
          position: cluster.location,
          onTap: () {
            customInfoWindowController.hideInfoWindow?.call();
            // notifyListeners();
            //Log.debug('---->> ${cluster.items.first.id}');
            // manager.updateMap();
            //  manager.setMapId(controller.mapId, withUpdate: true);

            if (!cluster.isMultiple) {
              // var markerItem = cluster.items.first;
              var eventDetail = cluster.items.first;
              String date = "";
              if (eventDetail.isEvent) {
                date = format.DateFormat('dd MMM yyyy').format(
                    format.DateFormat(eventDateFormat)
                        .parse(eventDetail.startDateTime));
              }
              // if (!markerItem.locationPermission.notShared) {
              // //Log.debug('123456>> ${markerItem.name}');
              customInfoWindowController.addInfoWindow!(
                ClipPath(
                  clipper: InviteClipper(),
                  clipBehavior: Clip.hardEdge,
                  child: Container(
                      // color: markerItem.isEvent ? fromHex(markerItem.colorCode ?? ""): Colors.white,
                      color: Colors.white,
                      padding: const EdgeInsets.only(
                          top: 36, left: 16, right: 16, bottom: 0),
                      // margin: const EdgeInsets.only(top: 60),
                      child: /*markerItem.id % 2 == 0 ?*/

                          /*  HomePageCard(
                        eventDetail: markerItem,
                        isFromMap: true,
                      )*/

                          GestureDetector(
                        onTap: () {
                          if (!eventDetail.isGoogle &&
                              !eventDetail.isGroup &&
                              !eventDetail.isEvent) {
                            openUserBusinessView(
                              isBusiness: eventDetail.isBusiness,
                              isGoogle: eventDetail.isGoogle,
                              isEmployee: eventDetail.isEmployee,
                              userId: eventDetail.userId,
                              name: eventDetail.userName,
                              businessAddressId:
                                  eventDetail.businessAddressId ?? "",
                              isValidTime: isValidTimeRange(
                                    eventDetail
                                            .employees?.workHour?.startTime ??
                                        "",
                                    eventDetail.employees?.workHour?.endTime ??
                                        "",
                                  ) &&
                                  isTodayAvailable(eventDetail
                                          .employees?.workDays ??
                                      []) /*&&
                    calculateDistance(
                          appOpenLatitude,
                          appOpenLongitude,
                          eventDetail.location.latitude,
                          eventDetail.location.longitude,
                        ) <=
                        1*/
                              ,
                            );
                          } else if (eventDetail.isGoogle) {
                            openGoogleMapApp(
                              placeId: eventDetail.userId,
                              name: eventDetail.name,
                              latLng: LatLng(
                                eventDetail.location.latitude,
                                eventDetail.location.longitude,
                              ),
                            );
                          } else if (eventDetail.isGroup) {
                            openGroupInfo(
                              groupId: eventDetail.userId,
                            );
                          } else if (eventDetail.isEvent) {
                            Navigator.of(context).pushNamed(
                                EventDetailView.routeName,
                                arguments: EventArgument(
                                    id: eventDetail.eventId ?? ""));
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              // crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                /// Profile Image
                                if ((eventDetail.isEvent)) ...[
                                  SizedBox(
                                    height: 120,
                                    width: 120,
                                    child: (eventDetail.eventVideo != null)
                                        ? Stack(
                                            fit: StackFit.loose,
                                            alignment: Alignment.center,
                                            children: [
                                              AppImage.network(
                                                Singletons.I.environment.config
                                                        .videoThumbNail +
                                                    (eventDetail
                                                        .eventVideo!.thumbnail),
                                                radius: 8,
                                                height: 120,
                                                width: 120,
                                                fit: BoxFit.cover,
                                                placeHolder:
                                                    AppImages.eventPlaceholder,
                                              ),
                                              const CircleAvatar(
                                                child: AppImage.asset(
                                                    AppImages.playIcon),
                                              ),
                                            ],
                                          )
                                        : (eventDetail.eventImage ?? "")
                                                .isNotEmpty
                                            ? AppImage.network(
                                                Singletons.I.environment.config
                                                        .imageVideo +
                                                    (eventDetail.eventImage ??
                                                        ""),
                                                radius: 8,
                                                fit: BoxFit.cover,
                                                placeHolder:
                                                    AppImages.eventPlaceholder,
                                              )
                                            : const AppImage.asset(
                                                AppImages.eventPlaceholder,
                                                fit: BoxFit.cover,
                                                radius: 8,
                                              ),
                                  ),
                                ] else if (eventDetail.isGoogle) ...[
                                  AppImage.network(
                                    (eventDetail.image ?? ""),
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                    radius: 8,
                                    placeHolder: AppImages.businessPlaceholder,
                                  )
                                ] else ...[
                                  AppImage.network(
                                    (eventDetail.visibility.picture)
                                        ? Singletons
                                                .I.environment.config.imageUrl +
                                            (eventDetail.image ?? "")
                                        : "",
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                    radius: 8,
                                    placeHolder: eventDetail.isBusiness
                                        ? AppImages.businessPlaceholder
                                        : AppImages.userProfilePlaceHolder,
                                  )
                                ],
                                const Gap(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      /// Event name, created date and time and event description
                                      if (eventDetail.isEvent) ...[
                                        Row(
                                          children: [
                                            if (eventDetail.isEvent) ...[
                                              AppImage.asset(
                                                eventDetail.eventVisibility == 0
                                                    ? AppImages.iconEarth
                                                    : AppImages.iconLock,
                                                color: context
                                                    .colorScheme.tertiary,
                                                height: 12,
                                                width: 12,
                                              ),
                                              const Gap(4),
                                            ],
                                            Expanded(
                                              child: Text(
                                                eventDetail.eventName
                                                    .toString(),
                                                maxLines: 1,
                                                style: context
                                                    .textTheme.headlineLarge
                                                    ?.copyWith(
                                                        fontSize: 12,
                                                        overflow: TextOverflow
                                                            .ellipsis),
                                              ),
                                            ),
                                            if (eventDetail.userId ==
                                                Singletons
                                                    .I.pref.userData?.id) ...[
                                              const Gap(4),
                                              InkWell(
                                                onTap: () {
                                                  getEventDetails(
                                                      eventDetail.eventId ??
                                                          "");
                                                },
                                                child: Container(
                                                  height: 18,
                                                  width: 18,
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                      color: context.colorScheme
                                                          .onPrimary,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              100)),
                                                  child: AppImage.asset(
                                                    AppImages.statusIcon,
                                                    color: context.colorScheme
                                                        .onBackground,
                                                    height: 8,
                                                    width: 8,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        const Gap(5),
                                        Text(
                                          // "$date at ${format.DateFormat('h:mm a').format(format.DateFormat("HH:mm:ss").parse(eventDetail.eventTime ?? "")).toString()}",
                                          "$date at ${format.DateFormat('h:mm a').format(format.DateFormat(eventDateFormat).parse(eventDetail.startDateTime ?? "")).toString()}",
                                          maxLines: 1,
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(
                                            color:
                                                context.colorScheme.onSurface,
                                            letterSpacing: 0,
                                            overflow: TextOverflow.ellipsis,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const Gap(5),
                                        Text(
                                          eventDetail.eventDescription
                                              .toString(),
                                          maxLines: 1,
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                                  fontSize: 12,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                        ),
                                      ],

                                      /// Name of group, event, user and business
                                      if (!eventDetail.isEvent) ...[
                                        const Gap(5),
                                        Row(
                                          children: [
                                            if (eventDetail.isGroup) ...[
                                              AppImage.asset(
                                                eventDetail.private
                                                    ? AppImages.iconLock
                                                    : AppImages.iconEarth,
                                                color: context
                                                    .colorScheme.tertiary,
                                                height: 12,
                                                width: 12,
                                              ),
                                              const Gap(4),
                                            ],
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Text(
                                                    eventDetail.name,
                                                    maxLines: 1,
                                                    style: context
                                                        .textTheme.headlineLarge
                                                        ?.copyWith(
                                                      fontSize: 12,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  if ((eventDetail
                                                              .businessIsApprove !=
                                                          null) &&
                                                      eventDetail
                                                          .isBusiness) ...[
                                                    const Gap(8),
                                                    AppImage.asset(
                                                      AppImages.verify,
                                                      height: 18,
                                                      width: 18,
                                                      color: eventDetail
                                                                  .businessIsApprove ==
                                                              1
                                                          ? Colors.blue
                                                          : Colors.orange,
                                                    ),
                                                  ]
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],

                                      /// Trust Level
                                      if (!eventDetail.isGroup &&
                                          !eventDetail.isEvent &&
                                          !eventDetail.isBusiness &&
                                          !eventDetail.isEmployee) ...[
                                        const Gap(5),
                                        Row(
                                          children: [
                                            Text(
                                              eventDetail.isGoogle
                                                  ? "rating"
                                                  : S
                                                      .of(context)
                                                      .dynamicTrustLevel,
                                              style: context
                                                  .textTheme.bodyMedium
                                                  ?.copyWith(fontSize: 12),
                                            ),
                                            const Gap(4),
                                            RatingBarIndicator(
                                              itemBuilder: (context, index) =>
                                                  const AppImage.asset(
                                                AppImages.fullRating,
                                                height: 15,
                                                width: 15,
                                              ),
                                              itemCount: 5,
                                              rating: eventDetail.trustLevel
                                                  .toDouble(),
                                              itemSize: 15,
                                              itemPadding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 2),
                                              unratedColor: AppColor.grey,
                                            )
                                          ],
                                        ),
                                      ],

                                      /// Business Bio
                                      /*if ((eventDetail.businessBio ?? "").isNotEmpty) ...[
                      const Gap(6),
                      Text(
                        "bio : ${eventDetail.businessBio ?? ""}",
                        maxLines: 1,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],*/

                                      /// Group creator name
                                      if (eventDetail.isGroup) ...[
                                        /*const Gap(5),
                      Text(
                        "by ${eventDetail.createdBy?.name}",
                        style: context.textTheme.labelLarge?.copyWith(
                          fontSize: 12,
                        ),
                      ),*/
                                        const Gap(5),
                                        Text(
                                          eventDetail.description ?? "",
                                          style: context.textTheme.displayMedium
                                              ?.copyWith(
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  color:
                                                      AppColor.textPrimaryLight,
                                                  fontSize: 12),
                                        ),
                                      ],

                                      /// Business/Google email or mobile
                                      if ((eventDetail.isGoogle ||
                                              eventDetail.isBusiness) &&
                                          (eventDetail.mobile ?? "")
                                              .isNotEmpty) ...[
                                        const Gap(5),
                                        Row(
                                          children: [
                                            Text(
                                              "mo :",
                                              maxLines: 1,
                                              style: context
                                                  .textTheme.labelLarge
                                                  ?.copyWith(
                                                color: context.colorScheme
                                                    .onSurfaceVariant,
                                                fontSize: 12,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const Gap(4),
                                            InkWell(
                                              onTap: () {
                                                callOnNumber(
                                                    eventDetail.mobile ?? "");
                                              },
                                              child: Text(
                                                eventDetail.mobile ?? "",
                                                maxLines: 1,
                                                style: context
                                                    .textTheme.labelLarge
                                                    ?.copyWith(
                                                  color: context.colorScheme
                                                      .onSurfaceVariant,
                                                  fontSize: 12,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ] else if ((eventDetail.isBusiness) &&
                                          (eventDetail.email ?? "")
                                              .isNotEmpty) ...[
                                        const Gap(5),
                                        InkWell(
                                          onTap: () {
                                            sendBusinessEmail(
                                                eventDetail.email ?? "",
                                                Singletons.I.pref.userData
                                                        ?.fullName ??
                                                    Singletons.I.pref.userData
                                                        ?.userName ??
                                                    "");
                                          },
                                          child: Text(
                                            "email :${eventDetail.email}",
                                            maxLines: 1,
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                              color: context
                                                  .colorScheme.onSurfaceVariant,
                                              fontSize: 12,
                                              overflow: TextOverflow.ellipsis,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        )
                                      ],

                                      /// Employee Designation
                                      // if (eventDetail
                                      //         .isEmployee /*&&
                                      //     eventDetail.visibility.designation &&
                                      //     isValidTimeRange(eventDetail.employees?.workHour?.startTime ?? "", eventDetail.employees?.workHour?.endTime ?? "") &&
                                      //     isTodayAvailable(eventDetail.employees?.workDays ??
                                      //         [])*/
                                      //     ) ...[
                                      if (eventDetail.designation != null &&
                                          eventDetail.designation!.isNotEmpty &&
                                          eventDetail
                                              .visibility.designation) ...[
                                        const Gap(4),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            AppImage.asset(
                                              AppImages.bagIcon,
                                              height: 16,
                                              width: 16,
                                              fit: BoxFit.cover,
                                              color:
                                                  context.colorScheme.primary,
                                            ),
                                            const Gap(4),
                                            Expanded(
                                                child: SizedBox(
                                              height: 12,
                                              child: Marquee(
                                                text:
                                                    "${eventDetail.businessName} ${eventDetail.visibility.designation ? "(${eventDetail.designation})" : ""}",
                                                style: context
                                                    .textTheme.labelLarge
                                                    ?.copyWith(
                                                  color: context
                                                      .colorScheme.primary,
                                                  fontSize: 12,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                fadingEdgeEndFraction: 1,
                                                blankSpace: 12,
                                              ),
                                            ))
                                          ],
                                        ),
                                      ],

                                      /// User/Business status
                                      if ((eventDetail.userStatus ?? "")
                                              .isNotEmpty &&
                                          (eventDetail.visibility.status)) ...[
                                        const Gap(6),
                                        Text(
                                          eventDetail.userStatus ?? "",
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                            color: context
                                                .colorScheme.onSurfaceVariant,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],

                                      /// User or business address
                                      // if (/*!eventDetail.isGroup &&*/ !eventDetail
                                      //         .isEvent &&
                                      //     (eventDetail.address ?? "")
                                      //         .isNotEmpty) ...[
                                      //   if (!(Singletons
                                      //               .I
                                      //               .pref
                                      //               .userData
                                      //               ?.permissions
                                      //               ?.location
                                      //               .notShared ??
                                      //           false) &&
                                      //       locationPermission) ...[
                                      //     const Gap(5),
                                      //     Text(
                                      //       eventDetail.address ?? "",
                                      //       overflow: TextOverflow.ellipsis,
                                      //       style: context.textTheme.labelMedium
                                      //           ?.copyWith(
                                      //         letterSpacing: 0,
                                      //         color: AppColor.primaryDark,
                                      //         fontSize: 12,
                                      //       ),
                                      //       maxLines: 1,
                                      //     ),
                                      //   ],
                                      // ],

                                      /// Event Locations
                                      if (eventDetail.isEvent) ...[
                                        const Gap(5),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                eventDetail.address ?? "",
                                                overflow: TextOverflow.ellipsis,
                                                style: context
                                                    .textTheme.labelMedium
                                                    ?.copyWith(
                                                  letterSpacing: 0,
                                                  color: AppColor.primaryDark,
                                                  fontSize: 12,
                                                ),
                                                maxLines: 1,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],

                                      /// Location Distance
                                      //if (eventDetail.isEvent) ...[
                                      const Gap(5),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const AppImage.squareAsset(
                                            size: 12,
                                            AppImages.location2,
                                            color: AppColor.primaryDark,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          const Gap(5),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                if (!(Singletons
                                                            .I
                                                            .pref
                                                            .userData
                                                            ?.permissions
                                                            ?.location
                                                            .notShared ??
                                                        false) &&
                                                    locationPermission) ...[
                                                  Expanded(
                                                    child: Text(
                                                      // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                                      getKmAwayOnMap(
                                                          eventDetail),
                                                      textAlign:
                                                          TextAlign.start,
                                                      maxLines: 1,
                                                      style: context.textTheme
                                                          .displaySmall
                                                          ?.copyWith(
                                                              color: AppColor
                                                                  .black,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                    ),
                                                  ),
                                                ] else ...[
                                                  Text(
                                                    S
                                                        .of(context)
                                                        .noLocationAvailable,
                                                    textAlign: TextAlign.start,
                                                    style: context
                                                        .textTheme.displaySmall
                                                        ?.copyWith(
                                                            color:
                                                                AppColor.black),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      //],

                                      /// Event Cancel Label
                                      if (eventDetail.eventIsCancel == 1) ...[
                                        const Gap(8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 2, horizontal: 12),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            color: ((eventDetail.colorCode ??
                                                        "")
                                                    .isNotEmpty)
                                                ? fromHex(
                                                    eventDetail.colorCode ?? "")
                                                : context.colorScheme.primary
                                                    .withOpacity(0.5),
                                          ),
                                          child: Text(
                                            S.of(context).cancelled,
                                            textAlign: TextAlign.right,
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle: FontStyle.italic,
                                                    // color: context.colorScheme.error,
                                                    color: AppColor.lightCard,
                                                    fontSize: 12),
                                          ),
                                        )
                                      ],

                                      /// Chat, navigate and ride icon
                                      if (!eventDetail.isEvent) ...[
                                        const Gap(4),
                                        Row(
                                          mainAxisAlignment: /*eventDetail.isGroup ? MainAxisAlignment.end :*/
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            /// Chat Icon
                                            if (((eventDetail.isLinked ||
                                                    eventDetail.chatPermission
                                                        .public) &&
                                                eventDetail.businessUserId !=
                                                    Singletons.I.pref.userData
                                                        ?.id)) ...[
                                              getChatButton(eventDetail,
                                                  isFromJoinGroup:
                                                      eventDetail.isGroup,
                                                  isFromMap: true),
                                            ],
                                            if (!eventDetail.isGroup) ...[
                                              /// Navigation Icon
                                              if ((eventDetail.isLinked ||
                                                  eventDetail.locationPermission
                                                      .withPublic)) ...[
                                                GestureDetector(
                                                  onTap: () {
                                                    openNavigateRoute(
                                                      source: LatLng(
                                                          appOpenLatitude,
                                                          appOpenLongitude),
                                                      destination: LatLng(
                                                          eventDetail.location
                                                              .latitude,
                                                          eventDetail.location
                                                              .longitude),
                                                    );
                                                  },
                                                  child:
                                                      getNavigateButtonForList(
                                                    isBeemzOnly: eventDetail
                                                        .locationPermission
                                                        .whileUsingApp,
                                                    isNotSharing: eventDetail
                                                        .locationPermission
                                                        .notShared,
                                                    isPublic: eventDetail
                                                        .locationPermission
                                                        .withPublic,
                                                    isLinkedContact: eventDetail
                                                        .locationPermission
                                                        .withLinkedContact,
                                                    isNavigation: eventDetail
                                                        .visibility
                                                        .navigationLocation,
                                                    contact: eventDetail
                                                            .selfAsContact
                                                        ? 1
                                                        : 0,
                                                    friendStatus: eventDetail
                                                        .friendStatus,
                                                    height: 26,
                                                    width: 26,
                                                    iconHeight: 16,
                                                    fit: BoxFit.cover,
                                                    color: AppColor.lightCard,
                                                    iconColor: AppColor
                                                        .textPrimaryDark,
                                                    // iconColor: AppColor.colorDarkGreen.withOpacity(0.7),
                                                    margin:
                                                        const EdgeInsets.only(
                                                            top: 4, right: 8),
                                                  ),
                                                ),
                                              ],
                                              GestureDetector(
                                                onTap: () {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content: Text(S
                                                            .of(context)
                                                            .thisFeaturesIsNotAvailable)),
                                                  );
                                                },
                                                child: getRideButtonForList(
                                                  buildContext: context,
                                                  isBeemzOnly: eventDetail
                                                      .locationPermission
                                                      .whileUsingApp,
                                                  isNotSharing: eventDetail
                                                      .locationPermission
                                                      .notShared,
                                                  isPublic: eventDetail
                                                      .locationPermission
                                                      .withPublic,
                                                  isLinkedContact: eventDetail
                                                      .locationPermission
                                                      .withLinkedContact,
                                                  contact:
                                                      eventDetail.selfAsContact
                                                          ? 1
                                                          : 0,
                                                  friendStatus:
                                                      eventDetail.friendStatus,
                                                  height: 26,
                                                  width: 26,
                                                  iconHeight: 16,
                                                  fit: BoxFit.cover,
                                                  bgColor: AppColor.lightCard,
                                                  color:
                                                      AppColor.textPrimaryDark,
                                                  margin: const EdgeInsets.only(
                                                      top: 4),
                                                ),
                                              ),
                                            ],
                                          ],
                                        )
                                      ] else if (!isEventExpire(
                                              eventDetail.endDateTime,
                                              endUtcDateTime: (eventDetail
                                                      .eventDates.last.endUtc ??
                                                  "")) &&
                                          eventDetail.isEvent &&
                                          eventDetail.eventIsCancel == 0) ...[
                                        /// Rsvp and interested Icon for event
                                        const Gap(8),
                                        /*Row(
                                          children: [
                                            if (eventDetail.userId == Singletons.I.pref.userData?.id ||
                                                eventDetail.invitedStatus == EventActionStatus.youInterestedForEvent.value ||
                                                eventDetail.invitedStatus == EventActionStatus.youRsvpMemberForEvent.value ||
                                                eventDetail.invitedStatus == EventActionStatus.eventRejected.value ||
                                                eventDetail.invitedStatus == EventActionStatus.eventAccepted.value) ...[
                                              getInterestedView(eventDetail),
                                              if (eventDetail.eventVisibility == 0) ...[
                                                getRsvpView(eventDetail),
                                              ],
                                            ] else if (eventDetail.invitedStatus == EventActionStatus.acceptOrRejectRequest.value) ...[
                                              getAcceptButton(eventDetail),
                                              const Gap(6),
                                              getRejectButton(eventDetail),
                                            ] else if (eventDetail.invitedStatus == -1) ...[
                                              getInterestedView(eventDetail),
                                              if (eventDetail.eventVisibility == 0) ...[
                                                getRsvpView(eventDetail),
                                              ],
                                            ],
                                          ],
                                        ),*/
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )

                      //   : InkWell(
                      //       onTap: () {
                      //         if (!markerItem.isGoogle && !markerItem.isGroup) {
                      //           openUserBusinessView(
                      //             isBusiness: markerItem.isBusiness,
                      //             isGoogle: markerItem.isGoogle,
                      //             isEmployee: markerItem.isEmployee,
                      //             userId: markerItem.userId,
                      //             name: markerItem.userName,
                      //             businessAddressId: markerItem.businessAddressId ?? "",
                      //             isValidTime: isValidTimeRange(
                      //                   markerItem.employees?.workHour?.startTime ?? "",
                      //                   markerItem.employees?.workHour?.endTime ?? "",
                      //                 ) &&
                      //                 isTodayAvailable(markerItem.employees?.workDays ?? []) &&
                      //                 calculateDistance(
                      //                       appOpenLatitude,
                      //                       appOpenLongitude,
                      //                       markerItem.location.latitude,
                      //                       markerItem.location.longitude,
                      //                     ) <=
                      //                     1,
                      //           );
                      //         } else if (markerItem.isGoogle) {
                      //           openGoogleMapApp(
                      //             placeId: markerItem.userId,
                      //             name: markerItem.name,
                      //             latLng: LatLng(
                      //               markerItem.location.latitude,
                      //               markerItem.location.longitude,
                      //             ),
                      //           );
                      //         } else if (markerItem.isGroup) {
                      //           openGroupInfo(
                      //             groupId: markerItem.userId,
                      //           );
                      //         }
                      //       },
                      //       child: Column(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //           const Gap(8),
                      //           Row(
                      //             children: [
                      //               AppImage.circleNetwork(
                      //                 (markerItem.visibility.picture) ? Singletons.I.environment.config.imageUrl + (markerItem.image ?? "") : "",
                      //                 fit: BoxFit.cover,
                      //                 size: 40,
                      //                 placeHolder: AppImages.userProfilePlaceHolder,
                      //               ),
                      //               const Gap(8),
                      //               Expanded(
                      //                 child: Text(
                      //                   markerItem.name,
                      //                   style: context.textTheme.displayLarge?.copyWith(overflow: TextOverflow.ellipsis),
                      //                   textAlign: TextAlign.start,
                      //                 ),
                      //               ),
                      //               if (markerItem.isGroup) ...[
                      //                 const Gap(5),
                      //                 Text(
                      //                   markerItem.private ? S.of(context).private : S.of(context).public,
                      //                   style: context.textTheme.displayMedium?.copyWith(overflow: TextOverflow.ellipsis, color: AppColor.textPrimaryLight),
                      //                 ),
                      //               ],
                      //               const Gap(8),
                      //               ((markerItem.isLinked || markerItem.chatPermission.public) && markerItem.businessUserId != pref.userData?.id)
                      //                   ? getChatButton(markerItem, isFromJoinGroup: markerItem.isGroup)
                      //                   : const SizedBox.shrink(),
                      //             ],
                      //           ),
                      //           /*
                      // const Gap(8),
                      // Row(
                      //   children: [
                      //     Expanded(
                      //       child: Row(
                      //         children: [
                      //           Expanded(
                      //             child: Text(
                      //               markerItem.name,
                      //               style: context.textTheme.displayLarge?.copyWith(overflow: TextOverflow.ellipsis),
                      //               textAlign: TextAlign.start,
                      //             ),
                      //           ),
                      //           if (markerItem.isGroup) ...[
                      //             const Gap(5),
                      //             Text(
                      //               markerItem.private ? S.of(context).private : S.of(context).public,
                      //               style: context.textTheme.displayMedium
                      //                   ?.copyWith(overflow: TextOverflow.ellipsis, color: AppColor.textPrimaryLight),
                      //             ),
                      //           ],
                      //         ],
                      //       ),
                      //     ),
                      //     ((markerItem.isLinked || markerItem.chatPermission.public) && markerItem.businessUserId != pref.userData?.id)
                      //         ? getChatButton(markerItem, isFromJoinGroup: markerItem.isGroup)
                      //         : const SizedBox.shrink(),
                      //   ],
                      // ),*/
                      //           if (markerItem.isGroup) ...[
                      //             const Gap(8),
                      //             Text(
                      //               markerItem.description ?? "",
                      //               style: context.textTheme.labelLarge?.copyWith(
                      //                 color: context.colorScheme.onSurfaceVariant,
                      //                 fontSize: 12,
                      //                 overflow: TextOverflow.ellipsis,
                      //                 fontWeight: FontWeight.w500,
                      //               ),
                      //               textAlign: TextAlign.start,
                      //               maxLines: 2,
                      //               overflow: TextOverflow.ellipsis,
                      //             ),
                      //           ],
                      //           if (!markerItem.isBusiness && /*!markerItem.isGoogle &&*/
                      //               !markerItem.isGroup) ...[
                      //             const Gap(8),
                      //             Row(
                      //               children: [
                      //                 Text(
                      //                   markerItem.isGoogle ? S.of(context).googleRating : S.of(context).dynamicTrustLevel,
                      //                   style: context.textTheme.labelLarge?.copyWith(
                      //                     color: context.colorScheme.onSurfaceVariant,
                      //                     fontSize: 12,
                      //                     overflow: TextOverflow.ellipsis,
                      //                     fontWeight: FontWeight.w500,
                      //                   ),
                      //                 ),
                      //                 const Gap(8),
                      //                 RatingBarIndicator(
                      //                   itemBuilder: (context, index) => const AppImage.asset(
                      //                     AppImages.fullRating,
                      //                     height: 15,
                      //                     width: 15,
                      //                   ),
                      //                   // itemCount: markerItem.isGoogle ? 5 : 6,
                      //                   itemCount: 5,
                      //                   itemSize: 15,
                      //                   rating: markerItem.trustLevel,
                      //                   unratedColor: AppColor.grey,
                      //                 )
                      //               ],
                      //             ),
                      //           ],
                      //           const Gap(4),
                      //           (markerItem.employees == null && markerItem.designation.isEmptyOrNull)
                      //               ? markerItem.isGoogle || markerItem.isBusiness
                      //                   ? const SizedBox.shrink()
                      //                   : Text(
                      //                       markerItem.isGroup
                      //                           ? "created by ${markerItem.createdBy?.name}"
                      //                           : (markerItem.userName).isNullOrEmpty
                      //                               ? "@${markerItem.name}"
                      //                               : "@${markerItem.userName}",
                      //                       style: context.textTheme.labelLarge?.copyWith(
                      //                         color: context.colorScheme.onSurfaceVariant,
                      //                         fontSize: 12,
                      //                         overflow: TextOverflow.ellipsis,
                      //                         fontWeight: FontWeight.w500,
                      //                       ),
                      //                       textAlign: TextAlign.start,
                      //                       maxLines: 2,
                      //                       overflow: TextOverflow.ellipsis,
                      //                     )
                      //               : markerItem.isEmployee &&
                      //                       markerItem.visibility.designation &&
                      //                       isValidTimeRange(
                      //                           markerItem.employees?.workHour?.startTime ?? "", markerItem.employees?.workHour?.endTime ?? "") &&
                      //                       isTodayAvailable(markerItem.employees?.workDays ?? []) &&
                      //                       calculateDistance(
                      //                             appOpenLatitude,
                      //                             appOpenLongitude,
                      //                             markerItem.location.latitude,
                      //                             markerItem.location.longitude,
                      //                           ) <=
                      //                           1
                      //                   ? Column(
                      //                       children: [
                      //                         const Gap(8),
                      //                         Row(
                      //                           crossAxisAlignment: CrossAxisAlignment.center,
                      //                           children: [
                      //                             const AppImage.asset(AppImages.bagIcon, height: 16, width: 16, fit: BoxFit.cover),
                      //                             const Gap(4),
                      //                             Expanded(
                      //                               child: Text(
                      //                                   "${markerItem.businessName} ${markerItem.visibility.designation ? "(${markerItem.designation})" : ""}",
                      //                                   style: context.textTheme.labelLarge?.copyWith(
                      //                                     color: context.colorScheme.onSurfaceVariant,
                      //                                     fontSize: 12,
                      //                                     overflow: TextOverflow.ellipsis,
                      //                                     fontWeight: FontWeight.w500,
                      //                                   ),
                      //                                   textAlign: TextAlign.start,
                      //                                   maxLines: 2,
                      //                                   overflow: TextOverflow.ellipsis),
                      //                             )
                      //                           ],
                      //                         ),
                      //                       ],
                      //                     )
                      //                   : const SizedBox.shrink(),
                      //           if ((markerItem.isGoogle || markerItem.isBusiness) && (markerItem.mobile ?? "").isNotEmpty) ...[
                      //             // if ((!markerItem.isGroup) && (markerItem.mobile ?? "").isNotEmpty) ...[
                      //             const Gap(8),
                      //             Row(
                      //               children: [
                      //                 Text(
                      //                   S.of(context).phoneNo,
                      //                   maxLines: 1,
                      //                   style: context.textTheme.labelLarge?.copyWith(
                      //                     color: context.colorScheme.onSurfaceVariant,
                      //                     fontSize: 12,
                      //                     overflow: TextOverflow.ellipsis,
                      //                     fontWeight: FontWeight.w500,
                      //                   ),
                      //                 ),
                      //                 const Gap(4),
                      //                 InkWell(
                      //                   onTap: () {
                      //                     callOnNumber(markerItem.mobile ?? "");
                      //                   },
                      //                   child: Text(
                      //                     markerItem.mobile ?? "",
                      //                     maxLines: 1,
                      //                     style: context.textTheme.labelLarge?.copyWith(
                      //                       color: context.colorScheme.onSurfaceVariant,
                      //                       fontSize: 12,
                      //                       overflow: TextOverflow.ellipsis,
                      //                       fontWeight: FontWeight.w500,
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ] else if ((markerItem.isBusiness) && (markerItem.email ?? "").isNotEmpty) ...[
                      //             // ] else if ((!markerItem.isGroup && !markerItem.isGoogle) && (markerItem.email ?? "").isNotEmpty) ...[
                      //             const Gap(8),
                      //             InkWell(
                      //               onTap: () {
                      //                 sendBusinessEmail(
                      //                     markerItem.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
                      //               },
                      //               child: Text(
                      //                 "email : ${markerItem.email}",
                      //                 maxLines: 2,
                      //                 style: context.textTheme.labelLarge?.copyWith(
                      //                   color: context.colorScheme.onSurfaceVariant,
                      //                   fontSize: 12,
                      //                   overflow: TextOverflow.ellipsis,
                      //                   fontWeight: FontWeight.w500,
                      //                 ),
                      //               ),
                      //             )
                      //           ],
                      //           // if (markerItem.isGoogle || (markerItem.isBusiness && (markerItem.address ?? "").isNotEmpty)) ...[
                      //           if (!markerItem.isGroup) ...[
                      //             if ((markerItem.address ?? "").isNotEmpty) ...[
                      //               const Gap(8),
                      //               Text(
                      //                 markerItem.address ?? "",
                      //                 maxLines: 2,
                      //                 style: context.textTheme.labelLarge?.copyWith(
                      //                   color: context.colorScheme.onSurfaceVariant,
                      //                   fontSize: 12,
                      //                   overflow: TextOverflow.ellipsis,
                      //                   fontWeight: FontWeight.w500,
                      //                 ),
                      //               ),
                      //             ],
                      //           ],
                      //           /*if (markerItem.isGoogle && (markerItem.website ?? "").isNotEmpty) ...[
                      //   const Gap(8),
                      //   InkWell(
                      //     onTap: () {
                      //       launchUrlBrowser(markerItem.website ?? "");
                      //     },
                      //     child: Text(
                      //       markerItem.website ?? "",
                      //       maxLines: 1,
                      //       style: context.textTheme.labelLarge?.copyWith(
                      //         color: context.colorScheme.onSurfaceVariant,
                      //         fontSize: 12,
                      //         overflow: TextOverflow.ellipsis,
                      //         fontWeight: FontWeight.w500,
                      //       ),
                      //     ),
                      //   ),
                      // ],*/
                      //           const Gap(8),
                      //           Row(
                      //             children: [
                      //               const Icon(
                      //                 Icons.location_on_rounded,
                      //                 color: AppColor.black,
                      //                 size: 18,
                      //               ),
                      //               const Gap(8),
                      //               if (!(pref.userData?.permissions?.location.notShared ?? false) && locationPermission) ...[
                      //                 Expanded(
                      //                   child: Text(
                      //                     // S.of(context).textKmAway((markerItem.distance / (markerItem.isGoogle ? 1000 : 1)).round()),
                      //                     getKmAwayOnMap(markerItem),
                      //                     textAlign: TextAlign.start,
                      //                     style: context.textTheme.displaySmall?.copyWith(color: AppColor.black),
                      //                   ),
                      //                 ),
                      //               ] else ...[
                      //                 Expanded(
                      //                   child: Text(
                      //                     S.of(context).noLocationAvailable,
                      //                     textAlign: TextAlign.start,
                      //                     style: context.textTheme.displaySmall?.copyWith(color: AppColor.black),
                      //                   ),
                      //                 ),
                      //               ],
                      //               if (!markerItem.isGroup) ...[
                      //                 (markerItem.isLinked || markerItem.locationPermission.withPublic)
                      //                     ? GestureDetector(
                      //                         onTap: () {
                      //                           /*Navigator.of(context).pushNamed(
                      //                     MapRouteView.routeName,
                      //                     arguments: MapRouteArgument(
                      //                       source: LatLng(latitude, longitude),
                      //                       destination:
                      //                           LatLng(cluster.location.latitude, cluster.location.longitude),
                      //                     ),
                      //                   );*/
                      //                           openNavigateRoute(
                      //                             source: LatLng(appOpenLatitude, appOpenLongitude),
                      //                             destination: LatLng(cluster.location.latitude, cluster.location.longitude),
                      //                           );
                      //                         },
                      //                         child: getNavigateButtonForList(
                      //                           isBeemzOnly: markerItem.locationPermission.whileUsingApp,
                      //                           isNotSharing: markerItem.locationPermission.notShared,
                      //                           isPublic: markerItem.locationPermission.withPublic,
                      //                           isLinkedContact: markerItem.locationPermission.withLinkedContact,
                      //                           isNavigation: markerItem.visibility.navigationLocation,
                      //                           contact: markerItem.selfAsContact ? 1 : 0,
                      //                           friendStatus: markerItem.friendStatus,
                      //                           decoration: const BoxDecoration(),
                      //                           height: 25,
                      //                           width: 25,
                      //                           fit: BoxFit.cover,
                      //                           margin: const EdgeInsetsDirectional.all(0),
                      //                         ),
                      //                         /*AppImage.asset(
                      //                 AppImages.navigation,
                      //                 height: 25,
                      //                 width: 25,
                      //                 color: context.colorScheme.primary,
                      //                 fit: BoxFit.cover,
                      //               )*/
                      //                       )
                      //                     : const SizedBox.shrink(),
                      //                 const Gap(5),
                      //                 GestureDetector(
                      //                   onTap: () {
                      //                     ScaffoldMessenger.of(context).showSnackBar(
                      //                       SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
                      //                     );
                      //                   },
                      //                   child: getRideButtonForList(
                      //                     buildContext: context,
                      //                     isBeemzOnly: markerItem.locationPermission.whileUsingApp,
                      //                     isNotSharing: markerItem.locationPermission.notShared,
                      //                     isPublic: markerItem.locationPermission.withPublic,
                      //                     isLinkedContact: markerItem.locationPermission.withLinkedContact,
                      //                     contact: markerItem.selfAsContact ? 1 : 0,
                      //                     friendStatus: markerItem.friendStatus,
                      //                     decoration: const BoxDecoration(),
                      //                     height: 25,
                      //                     width: 25,
                      //                     fit: BoxFit.cover,
                      //                     margin: const EdgeInsetsDirectional.all(0),
                      //                   ),
                      //                   /*AppImage.asset(
                      //           AppImages.bottomRide,
                      //           height: 25,
                      //           width: 25,
                      //           color: context.colorScheme.primary,
                      //           fit: BoxFit.cover,
                      //         ),*/
                      //                 )
                      //               ],
                      //             ],
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      ),
                ),
                cluster.location,
              );
              //}
            }
          },
          // infoWindow: const InfoWindow(title: "HELLOOO", anchor: Offset(0.5, 2.0)),
          icon: await _getMarkerBitmap(cluster.isMultiple ? 100 : 90,
              text: cluster.isMultiple ? cluster.count.toString() : "",
              image: cluster.isMultiple ? null : frameInfo?.image,
              color: cluster.isMultiple
                  ? AppColor.lightPurple
                  : getColorForMarker(cluster.items.first)),
        );
      };

  Future<void> mapCreated(GoogleMapController controller) async {
    //Log.debug("mapCreatedFromHome");
    googleMapController = controller;
    controller.setMapStyle(mapStyle);
    getLocation();
    manager.setMapId(controller.mapId, withUpdate: true);
    notifyListeners();
  }

  /*Future<void> onTapMap(Cluster<Place> cluster, Place place) async {
    await processData<dynamic>(_userRepository.trackUser(place.userId), onSuccess: (response) {
      switch (response['userTrace']) {
        case 1:
          onTapRequestSend(response['message']);
          break;
        case 2:
          showSTraceLocationDialog(place.userId);
          break;
        case 3:
          //Log.debug("userId  :: ${place.userId}");
          Navigator.of(context)
              .pushNamed(MyActivityView.routeName, arguments: TrackTrace(type: "Home", userId: place.userId));
          break;
        */ /*case 4:
          requestAlreadySend(response['message']);
          break;*/ /*
      }
    });
  }*/

  /*Future<void> onTapMapForList(*/ /*String userId*/ /* cluster) async {
    */ /* await processData<dynamic>(_userRepository.trackUser(userId), onSuccess: (response) {
      switch (response['userTrace']) {
        case 1:
          onTapRequestSend(response['message']);
          break;
        case 2:
          showSTraceLocationDialog(userId);
          break;
        case 3:
          //Log.debug("userId  :: ${userId}");
          Navigator.of(context).pushNamed(MyActivityView.routeName, arguments: TrackTrace(type: "Home", userId: userId));
          break;
        */ /* */ /*case 4:
          requestAlreadySend(response['message']);
          break;*/ /* */ /*
      }
    });*/ /*


  }*/

  showCompleteProfileDialog() {
    pref.isCompleteProfileShow = true;
    var completeProfileMessage = (pref.userData?.message ?? "").toLowerCase();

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
                    S.of(context).textTrustLevel,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    completeProfileMessage.isEmpty
                        ? S.of(context).descCompleteProfile
                        : completeProfileMessage,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: OutlinedButton.styleFrom(
                              backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S.of(context).btnSkipForNow),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                          flex: 2,
                          child: ElevatedButton(
                              onPressed: () {
                                if (pref.isBusinessSelect) {
                                  pref.isBusinessSelect = false;
                                }
                                Navigator.of(context).pushReplacementNamed(
                                    ProfileView.routeName);
                              },
                              child: Text(S.of(context).titleTrustSettings)))
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  showSTraceLocationDialog(String id) {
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
                    S.of(context).trackLocation,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    S.of(context).areYouWantToTrackMoreUser,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  DropdownButtonFormField<int>(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: context.colorScheme.outline, width: 1),
                          borderRadius: BorderRadius.circular(8)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: context.colorScheme.outline, width: 1),
                          borderRadius: BorderRadius.circular(8)),
                      filled: true,
                    ),
                    items:
                        <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10].map((int value) {
                      return DropdownMenuItem<int>(
                        value: value,
                        child: Text(
                          "$value",
                          style: context.textTheme.labelSmall?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.onSurfaceVariant),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      status = value!;
                    },
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: OutlinedButton.styleFrom(
                              backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S.of(context).btnCancel),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            onTapYes(id);
                          },
                          child: Text(S.of(context).btnContinue),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  onTapRequestSend(String message) {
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
                    S.of(context).appName,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                        backgroundColor: context.colorScheme.onPrimary),
                    child: Text(S.of(context).ok),
                  )
                ],
              ),
            ),
          );
        });
  }

  requestAlreadySend(String message) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    S.of(context).appName,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                        backgroundColor: context.colorScheme.onPrimary),
                    child: Text(S.of(context).ok),
                  )
                ],
              ),
            ),
          );
        });
  }

  onTapYes(String id) async {
    return await processData(
        _userRepository.traceUserRequest(id: id, status: status),
        onSuccess: (response) {
      Navigator.of(context).pop();
      notifyListeners();
    });
  }

  Future<void> currentLocation() async {
    Position position = await Geolocator.getCurrentPosition();
    longitude = position.longitude;
    latitude = position.latitude;

    appOpenLongitude = position.longitude;
    appOpenLatitude = position.latitude;

    LocationInterval locationInterval1 =
        LocationInterval(longitude: longitude, latitude: latitude);
    pref.currentLocation = locationInterval1;

    googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        bearing: 0,
        target: LatLng(appOpenLatitude, appOpenLongitude),
        zoom: mapZoom,
      ),
    ));
    notifyListeners();
  }

  void onCategorySelect(int index) {
    // if (index == categoryListData.length - 1 && postList.isNotEmpty) {
    if (index ==
            categoryListData.indexWhere((element) => element.id == "100") &&
        postList.isNotEmpty) {
      pref.postFilterData = PostFilterData(
        locationData: LocationData(coordinates: [longitude, latitude]),
        trustLevel: isFilterApply ? trustLevel : "",
        filterDistance: isFilterApply ? filterDistance : 3,
        searchText: searchController.text.trim(),
        isCustomDistance: isCustomDistance,
        isOpenFromCategory: true,
        ratingList: ratingList,
      );
      context.read<MainProvider>().selectedIndex = 1;
      // Navigator.of(context).pushNamed(FeedView.routeName,arguments: LatLng(latitude, longitude));
    } else {
      categoryListData[selectedIndex].isSelected = false;
      selectedCategory = categoryListData[index];
      selectedIndex = index;
      //Log.debug("Selected Address Are ::- $selectedIndex");
      categoryListData[index].isSelected = true;
      manageSubjectFilterList(categoryListData[index].id ?? "");
      notifyListeners();
      //if (selectedIndex == (categoryListData.length - 1) || selectedIndex == 0) {
      managedListBySelectedIndex();
    }
    customInfoWindowController.hideInfoWindow!();
  }

  Future<void> manageBusinessList(
      {required List<LocationBusinessData> businessDataList,
      double? latitude,
      double? longitude}) async {
    locationItems.clear();
    var businessList = businessDataList
        .where((element) =>
            element.category?.id == categoryListData[selectedIndex].id)
        .toList();

    List<Place> items = List.from(businessList.mapIndexed((e, index) => Place(
          id: index + 1,
          userId: e.businessId ?? "",
          businessBio: e.businessBio ?? "",
          businessUserId: e.businessUserId,
          businessAddressId: e.businessAddressId ?? "",
          name: e.businessName,
          userName: e.businessName,
          userStatus: e.businessStatus ?? "",
          latLng:
              LatLng(e.location.coordinates.last, e.location.coordinates.first),
          image: e.image,
          distance: double.parse((e.distance).toString()),
          trustLevel: e.trustLevel,
          isBusiness: true,
          friendStatus: e.status,
          address: e.physicalAddress,
          mobile: e.mobile,
          email: e.email,
          /*isEmployee: e.employees != null ? true : false,
          businessName: e.employees?.businessName ?? "",
          designation: e.employees?.designation ?? "",
          locationName: e.employees?.businessLocationName ?? "",*/
          isLinked: e.status == 3,
          selfAsContact: false,
          chatPermission: e.chatPermission ?? ChatPermission(),
          visibility: e.visibility ?? VisibilityPermission(),
          locationPermission: e.locationPermission ?? LocPermission(),
          openCloseBusiness: e.openCloseBusiness,
          businessIsApprove: e.businessIsApprove,
        )));
    locationBothDataList.clear();

    locationBothDataList.addAll(businessList.map((e) => LocationBothData(
          id: e.businessId ?? "",
          businessUserId: e.businessUserId,
          businessAddressId: e.businessAddressId,
          businessBio: e.businessBio ?? "",
          address: e.physicalAddress ?? "",
          mobile: e.mobile ?? "",
          email: e.email ?? "",
          location: e.location,
          image: e.image ?? "",
          name: e.businessName,
          userStatus: e.businessStatus ?? "",
          status: e.status,
          distance: double.parse((e.distance).toString()),
          isBusiness: true,
          // isEmployee: e.employees != null ? true : false,
          trustLevel: e.trustLevel,
          contact: 0,
          chatPermission: e.chatPermission,
          visibility: e.visibility,
          locationPermission: e.locationPermission,
          openCloseBusiness: e.openCloseBusiness,
          businessIsApprove: e.businessIsApprove,
        )));
    locationItems.addAll(List.from(items));

    locationItems.filter((e) => e.distance <= filterDistance && e.isBusiness
        ? true
        : getTrustFilter(e.trustLevel.toInt()));

    //Log.debug(
    // "CheckLocationItemsForBusinessManageList: ${locationItems.length}");
    if (!searchController.text.isNullOrEmpty && locationItems.isEmpty) {
      setGoogleSearch(
          isFromReset: false, latitude: latitude, longitude: longitude);
      // showGoogleResultDialog(latitude: latitude, longitude: longitude);
      // await onGooglePlaces(latitude: latitude, longitude: longitude);
    } else {
      setGoogleSearch(isFromReset: true);
    }

    manager.setItems(locationItems);
    notifyListeners();
  }

  onTapFilter() async {
    dynamic result =
        await Navigator.of(context).pushNamed(FilterView.routeName, arguments: {
      "ratingList": ratingList,
      "distance": filterDistance,
      "isFilterApply": isFilterApply,
      "isCustomDistance": isCustomDistance
    });
    if (result != true) {
      //Log.debug("CheckFilterData: $result");
      isFilterApply = result["isFilterApply"];
      isCustomDistance = result["isCustomDistance"];
      ratingList = result["ratingList"];

      if (isFilterApply) {
        for (var element in ratingList) {
          //Log.debug("RatingData: ${element.id} ${element.isSelected}");
        }

        List<TrustRating> selectedList = List<TrustRating>.from(
            ratingList.where((e) => e.isSelected).toList());
        trustLevel = selectedList.map((e) => e.id).join(",");

        var selectedDistance = result["distance"].toString().split(" ").first;

        if (isCustomDistance) {
          filterDistance = result["distance"].toString().toDouble();
          //Log.debug("CheckFilterDistance: $filterDistance");
        } else {
          if (selectedDistance.equalsIgnoreCase('1')) {
            filterDistance = 1;
          } else if (selectedDistance.equalsIgnoreCase('3')) {
            filterDistance = 3;
          } else if (selectedDistance.equalsIgnoreCase('5')) {
            filterDistance = 5;
          } else if (selectedDistance.equalsIgnoreCase('10')) {
            filterDistance = 10;
          } else if (selectedDistance.equalsIgnoreCase('20')) {
            filterDistance = 20;
          } else if (selectedDistance.equalsIgnoreCase('30')) {
            filterDistance = 30;
          } else if (selectedDistance.equalsIgnoreCase('6500')) {
            filterDistance = 6500;
          }
        }

        if (filterDistance > 0 && filterDistance <= 10) {
          mapZoom = 18;
        } else if (filterDistance > 10 && filterDistance <= 30) {
          mapZoom = 16;
        } else if (filterDistance > 30 && filterDistance <= 50) {
          mapZoom = 14;
        } else if (filterDistance > 50 && filterDistance <= 6500) {
          //Log.debug("ZOOM :6500");
          mapZoom = 2;
        } else {
          mapZoom = 12;
        }

        //getPostList(lastId: "");

        var items = locationItems.filter((e) {
          return e.distance.round() <= filterDistance &&
              (e.isBusiness && e.isGroup
                  ? true
                  : getTrustFilter(e.trustLevel.toInt()));
        });

        listFilterGroupMember.clear();
        locationFilterBusinessDataList.clear();
        locationFilterUserDataList.clear();

        locationFilterBusinessDataList =
            locationBusinessDataList.filter((element) {
          return element.distance.round() <= filterDistance;
        });

        locationFilterUserDataList = locationUserDataList.filter((element) {
          return element.distance.round() <= filterDistance &&
              getTrustFilter(element.trustLevel.toInt());
        });

        listFilterGroupMember =
            List<GroupMembers>.from(listGroupMember.filter((element) {
          return (element.distance ?? 0).round() <= filterDistance;
        }));

        manageCategoryList(
          businessDataList: isFilterApply
              ? locationFilterBusinessDataList
              : locationBusinessDataList,
          userDataList:
              isFilterApply ? locationFilterUserDataList : locationUserDataList,
          groupDataList:
              isFilterApply ? listFilterGroupMember : listGroupMember,
          eventDataList: isFilterApply ? eventList : eventList,
          postDataList: isFilterApply ? postList : postList,
        );
        manageBothDataListFromFilter(locationFilterBusinessDataList,
            locationFilterUserDataList, listFilterGroupMember);

        //Log.debug("GetItemsListLength- ${items.length}");
        //Log.debug(
        //   "GetFilterUserListLength- ${locationFilterUserDataList.length}");
        //Log.debug(
        //  "GetFilterBusinessListLength- ${locationFilterBusinessDataList.length}");
        //Log.debug(
        // "GetFilterGroupListLength- ${listFilterGroupMember.length}, ${listGroupMember.length}");

        if (items.isNotEmpty) {
          //Log.debug(
          //  "GetLocationItem: ${items.first.name}: $latitude, $longitude");
          googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
            CameraPosition(
              bearing: 0,
              target: LatLng(latitude, longitude),
              // target: LatLng(items.first.location.latitude, items.first.location.longitude),
              zoom: mapZoom,
            ),
          ));
        }

        manager.setItems(items);
      } else {
        filterDistance = 3;
        trustLevel = "";
        mapZoom = 18;
        manager.setItems(locationItems);
        manageCategoryList(
          businessDataList: isFilterApply
              ? locationFilterBusinessDataList
              : locationBusinessDataList,
          userDataList:
              isFilterApply ? locationFilterUserDataList : locationUserDataList,
          groupDataList:
              isFilterApply ? listFilterGroupMember : listGroupMember,
          eventDataList: isFilterApply ? eventList : eventList,
          postDataList: isFilterApply ? postList : postList,
        );
        manageBothDataListFromFilter(
            locationBusinessDataList, locationUserDataList, listGroupMember);
      }
      if (categoryListData.isNotEmpty) {
        selectedIndex = 0;
        onCategorySelect(selectedIndex);
      }
      notifyListeners();
    }
  }

  void openProfile() async {
    if (pref.isLogin) {
      // pref.isBusinessSelect = false;
      var result =
          await Navigator.of(context).pushNamed(ProfileView.routeName) as int?;
      if (result != null) {
        notificationCount = result;
        notifyListeners();
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void userLink(int index) {
    // var peopleData = locationUserDataList[index];
    if (pref.isLogin) {
      var peopleData = locationBothDataList[index];
      if (peopleData.status == 0 || peopleData.status == 4) {
        if (peopleData.isBusiness) {
          processData(
            _linkListRepository.linkedBusiness(businessId: peopleData.id),
            onSuccess: (data) {
              locationBothDataList[index].status = 3;
              // locationBusinessDataList[index].status = 1;
              notifyListeners();
            },
          );
        } else {
          processData(
            _linkListRepository.linkedUser(userId: peopleData.id),
            onSuccess: (data) {
              locationBothDataList[index].status = 1;
              var updateIndex = locationUserDataList
                  .indexWhere((element) => element.userId == peopleData.id);
              locationUserDataList[updateIndex].status = 1;
              notifyListeners();
            },
          );
        }
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void onFriendStatusChanged(data) {
    //Log.debug("FriendStatusChangedFromHome: $data");
    var userIndex =
        locationUserDataList.indexWhere((element) => element.userId == data);
    if (userIndex == -1) {
      var businessIndex = locationBusinessDataList
          .indexWhere((element) => element.businessId == data);
      //Log.debug("ChangedBusinessIndex: $businessIndex");
      if (businessIndex != -1) {
        locationBusinessDataList[businessIndex].status = 3;
        notifyListeners();
      }
    } else {
      //Log.debug("ChangedUserIndex: $userIndex");
      locationUserDataList[userIndex].status = 1;
      notifyListeners();
    }
    managedListBySelectedIndex();
  }

  void changedView() {
    isShowMap = !isShowMap;
    notifyListeners();
  }

  void onPressed() async {
    var getOtpReq = GetOtpReq(
      username: {
        UserNameType.email.index.toString(): pref.userData?.email,
      },
      device: Platform.isAndroid ? 1 : 2,
      reason: ResendOtpType.forForgotPassword.name,
    );
    processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
      var mobileData = MobileData(
          email: pref.userData?.email,
          loginOrSignUp: LoginSignUpVerify.email,
          userComeFrom: UserComeFrom.signup,
          isMobile: false);
      Navigator.of(context)
          .pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
    });
  }

  void openInboxList() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          Navigator.of(context).pushNamed(InboxListView.routeName);
        }
      } else {
        Navigator.of(context).pushNamed(InboxListView.routeName);
      }
    }
  }

  Future<void> manageList(
      {required List<LocationUserData> userList,
      required List<LocationBusinessData> businessList,
      required List<GroupMembers> groupList,
      required List<AllEventData> eventList,
      double? latitude,
      double? longitude}) async {
    locationItems.clear();
    // Log.error("LOCATION_ITEM ");
    // Log.error("UserListLength: ${userList.length}");
    // Log.error("GroupListLengthFilter: ${groupList.length}");
    // Log.error("BusinessListLength: ${businessList.length}");
    // Log.error("selectedCategory: ${selectedCategory?.id}");

    // if (selectedIndex == 0)
    /// All Category
    if (selectedCategory?.id == "1") {
      locationBothDataList.clear();

      ///Business List
      List<Place> items = List.from(businessList.mapIndexed((e, index) => Place(
            id: index + 1,
            businessAddressId: e.businessAddressId ?? "",
            businessUserId: e.businessUserId,
            businessBio: e.businessBio ?? "",
            userId: e.businessId ?? "",
            name: e.businessName,
            userName: e.businessName,
            userStatus: e.businessStatus ?? "",
            address: e.physicalAddress,
            mobile: e.mobile,
            email: e.email,
            latLng: LatLng(
                e.location.coordinates.last, e.location.coordinates.first),
            image: e.image,
            distance: double.parse((e.distance).toString()),
            trustLevel: e.trustLevel,
            friendStatus: e.status,
            isBusiness: true,
            isLinked: e.status == 3,
            selfAsContact: false,
            businessIsApprove: e.businessIsApprove,
            openCloseBusiness: e.openCloseBusiness,
            chatPermission: e.chatPermission ?? ChatPermission(),
            visibility: e.visibility ?? VisibilityPermission(),
            locationPermission: e.locationPermission ?? LocPermission(),
          )));

      locationBothDataList.addAll(businessList.map((e) => LocationBothData(
            id: e.businessId ?? "",
            businessUserId: e.businessUserId,
            address: e.physicalAddress ?? "",
            businessBio: e.businessBio ?? "",
            mobile: e.mobile ?? "",
            email: e.email ?? "",
            businessAddressId: e.businessAddressId,
            location: e.location,
            image: e.image ?? "",
            name: e.businessName,
            distance: double.parse((e.distance).toString()),
            userStatus: e.businessStatus ?? "",
            status: e.status,
            isBusiness: true,
            isEmployee: false,
            contact: 0,
            selfAsContact: false,
            chatPermission: e.chatPermission,
            visibility: e.visibility,
            locationPermission: e.locationPermission,
            businessIsApprove: e.businessIsApprove,
            openCloseBusiness: e.openCloseBusiness,
          )));

      locationBothDataList.forEach((element) {
        //Log.debug(
        // "locationBothDataList.forEac :${jsonEncode(element.openCloseBusiness)}");
      });

      locationItems.addAll(List.from(items));

      ///User List
      List<Place> itemsUsers =
          List.from(userList.mapIndexed((e, index) => Place(
                id: index + 1,
                userId: e.userId,
                name: e.fullName ?? e.name ?? "",
                userName: e.name ?? "",
                userStatus: e.userStatus ?? "",
                address: e.address ?? "",
                email: e.email ?? "",
                mobile: e.mobile ?? "",
                latLng: LatLng(
                    e.location.coordinates.last, e.location.coordinates.first),
                image: e.profilePic,
                distance: double.parse((e.distance).toString()),
                friendStatus: e.status,
                trustLevel: e.trustLevel,
                /*isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    isValidTimeRange(e.employees?.workHour?.startTime ?? "", e.employees?.workHour?.endTime ?? "") &&
                    isTodayAvailable(e.employees?.workDays ??
                        [])
                ? true
                : false,*/
                isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    checkIsEmployeeOrNot(
                      employeeData: e.employees,
                      isDesignationShow: e.visibility?.designation ?? true,
                      designationShowType:
                          e.designation?.showDesignationOn ?? 1,
                      employeeLocation: LatLng(e.location.coordinates.last,
                          e.location.coordinates.first),
                    ),
                businessName: e.employees?.businessName ?? "",
                employees: e.employees,
                designation: e.employees?.designation ?? "",
                locationName: e.employees?.businessLocationName ?? "",
                isLinked: e.status == 3,
                selfAsContact: e.contact == 1,
                chatPermission: e.chatPermission ?? ChatPermission(),
                visibility: e.visibility ?? VisibilityPermission(),
                locationPermission: e.locationPermission ?? LocPermission(),
              )));

      locationBothDataList.addAll(userList.map((e) => LocationBothData(
            id: e.userId,
            address: e.address ?? "",
            location: e.location,
            image: e.profilePic ?? "",
            name: e.name ?? "",
            email: e.email ?? "",
            mobile: e.mobile ?? "",
            userStatus: e.userStatus ?? "",
            status: e.status,
            trustLevel: e.trustLevel,
            distance: double.parse((e.distance).toString()),
            contact: e.contact,
            /*isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    isValidTimeRange(e.employees?.workHour?.startTime ?? "", e.employees?.workHour?.endTime ?? "") &&
                    isTodayAvailable(e.employees?.workDays ??
                        [])
                ? true
                : false,*/
            isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                checkIsEmployeeOrNot(
                  employeeData: e.employees,
                  isDesignationShow: e.visibility?.designation ?? true,
                  designationShowType: e.designation?.showDesignationOn ?? 1,
                  employeeLocation: LatLng(e.location.coordinates.last,
                      e.location.coordinates.first),
                ),
            employees: e.employees,
            selfAsContact: e.contact == 1,
            chatPermission: e.chatPermission,
            visibility: e.visibility,
            locationPermission: e.locationPermission,
            fullName: e.fullName ?? e.name,
          )));

      locationItems.addAll(itemsUsers);

      ///Group List
      await setGroupData(groupList);

      ///Event List
      await setEventData(eventList);
    }
    // else if (selectedIndex == 1 && userList.isNotEmpty) {
    /// People/User Category
    else if (selectedCategory?.id == "2") {
      //Log.debug("PeopleData");
      List<Place> itemsUsers =
          List.from(userList.mapIndexed((e, index) => Place(
                id: index + 1,
                userId: e.userId,
                name: e.fullName ?? e.name ?? "",
                userName: e.name ?? "",
                userStatus: e.userStatus ?? "",
                address: e.address ?? "",
                email: e.email ?? "",
                mobile: e.mobile ?? "",
                latLng: LatLng(
                    e.location.coordinates.last, e.location.coordinates.first),
                image: e.profilePic,
                distance: double.parse((e.distance).toString()),
                friendStatus: e.status,
                trustLevel: e.trustLevel,
                /*isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    isValidTimeRange(e.employees?.workHour?.startTime ?? "", e.employees?.workHour?.endTime ?? "") &&
                    isTodayAvailable(e.employees?.workDays ??
                        [])
                ? true
                : false,*/
                isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    checkIsEmployeeOrNot(
                      employeeData: e.employees,
                      isDesignationShow: e.visibility?.designation ?? true,
                      designationShowType:
                          e.designation?.showDesignationOn ?? 1,
                      employeeLocation: LatLng(e.location.coordinates.last,
                          e.location.coordinates.first),
                    ),
                employees: e.employees,
                businessName: e.employees?.businessName ?? "",
                designation: e.employees?.designation ?? "",
                locationName: e.employees?.businessLocationName ?? "",
                isLinked: e.status == 3,
                selfAsContact: e.contact == 1,
                chatPermission: e.chatPermission ?? ChatPermission(),
                visibility: e.visibility ?? VisibilityPermission(),
                locationPermission: e.locationPermission ?? LocPermission(),
              )));

      locationBothDataList.clear();
      locationBothDataList.addAll(userList.map((e) => LocationBothData(
            id: e.userId,
            address: e.address ?? "",
            location: e.location,
            image: e.profilePic ?? "",
            name: e.name ?? "",
            email: e.email ?? "",
            mobile: e.mobile ?? "",
            status: e.status,
            userStatus: e.userStatus ?? "",
            distance: double.parse((e.distance).toString()),
            trustLevel: e.trustLevel,
            /*isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                    isValidTimeRange(e.employees?.workHour?.startTime ?? "", e.employees?.workHour?.endTime ?? "") &&
                    isTodayAvailable(e.employees?.workDays ??
                        [])
                ? true
                : false,*/
            isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                checkIsEmployeeOrNot(
                  employeeData: e.employees,
                  isDesignationShow: e.visibility?.designation ?? true,
                  designationShowType: e.designation?.showDesignationOn ?? 1,
                  employeeLocation: LatLng(e.location.coordinates.last,
                      e.location.coordinates.first),
                ),
            employees: e.employees,
            contact: e.contact,
            selfAsContact: e.contact == 1,
            chatPermission: e.chatPermission,
            visibility: e.visibility,
            locationPermission: e.locationPermission,
            fullName: e.fullName ?? e.name,
          )));
      locationItems.addAll(itemsUsers);

      for (var e in locationItems) {
        // Log.error("LOCATION_ITEM ${jsonEncode(e.chatPermission)}");
      }
    }
    // else if ((selectedIndex == 1) && groupList.isNotEmpty && userList.isEmpty) {
    /// Group Category
    else if (selectedCategory?.id == "3") {
      //Log.debug("GroupData");
      locationBothDataList.clear();
      setGroupData(groupList);
    }

    /// Event Category
    else if (selectedCategory?.id == "4") {
      //Log.debug("EventData");
      locationBothDataList.clear();
      setEventData(eventList);
    }

    /// Business Category
    else {
      List<Place> items = List.from(businessList.mapIndexed((e, index) => Place(
            id: index + 1,
            businessUserId: e.businessUserId,
            businessAddressId: e.businessAddressId ?? "",
            businessBio: e.businessBio ?? "",
            userId: e.businessId ?? "",
            name: e.businessName,
            userName: e.businessName,
            userStatus: e.businessStatus ?? "",
            latLng: LatLng(
                e.location.coordinates.last, e.location.coordinates.first),
            image: e.image,
            distance: double.parse((e.distance).toString()),
            friendStatus: e.status,
            trustLevel: e.trustLevel,
            isLinked: e.status == 3,
            address: e.physicalAddress,
            mobile: e.mobile,
            email: e.email,
            businessIsApprove: e.businessIsApprove,
            isBusiness: true,
            /*isEmployee: e.employees != null ? true : false,
            businessName: e.employees?.businessName ?? "",
            designation: e.employees?.designation ?? "",
            locationName: e.employees?.businessLocationName ?? "",*/
            selfAsContact: e.contact == 1,
            chatPermission: e.chatPermission ?? ChatPermission(),
            visibility: e.visibility ?? VisibilityPermission(),
            locationPermission: e.locationPermission ?? LocPermission(),
            openCloseBusiness: e.openCloseBusiness,
          )));
      locationBothDataList.clear();
      locationBothDataList.addAll(businessList.map((e) => LocationBothData(
            id: e.businessId ?? "",
            businessUserId: e.businessUserId,
            address: e.physicalAddress ?? "",
            businessBio: e.businessBio ?? "",
            mobile: e.mobile ?? "",
            email: e.email ?? "",
            businessAddressId: e.businessAddressId,
            location: e.location,
            image: e.image ?? "",
            name: e.businessName,
            status: e.status,
            userStatus: e.businessStatus ?? "",
            distance: double.parse((e.distance).toString()),
            isBusiness: true,
            businessIsApprove: e.businessIsApprove,
            // isEmployee: e.employees != null ? true : false,
            selfAsContact: e.contact == 1,
            trustLevel: e.trustLevel,
            contact: 0,
            chatPermission: e.chatPermission,
            visibility: e.visibility,
            locationPermission: e.locationPermission,
            openCloseBusiness: e.openCloseBusiness,
          )));
      locationItems.addAll(List.from(items));
    }

    locationBothDataList.sort((a, b) {
      return (a.distance).compareTo((b.distance));
    });

    locationItems.filter((e) =>
        /*SphericalUtils.computeDistanceBetween(Point(e.latLng.latitude, e.latLng.longitude), Point(latitude, longitude))*/
        e.distance <= filterDistance && e.isBusiness
            ? true
            : getTrustFilter(e.trustLevel.toInt()));

    //Log.debug("CheckLocationItemsForManageList: ${locationItems.length}");
    if (!searchController.text.isNullOrEmpty && locationItems.isEmpty) {
      setGoogleSearch(
          isFromReset: false, latitude: latitude, longitude: longitude);
      // showGoogleResultDialog(latitude: latitude, longitude: longitude);
      // await onGooglePlaces(latitude: latitude, longitude: longitude);
    } else {
      setGoogleSearch(isFromReset: true);
    }

    manager.setItems(locationItems);
    notifyListeners();
  }

  Future<List<LocationBothData>> setGroupData(
      List<GroupMembers> listGroupMember) async {
    List<Place> itemsGroups = List.from(listGroupMember.mapIndexed((e, index) =>
        Place(
            trustLevel: 0,
            id: index + 1,
            userId: e.sId ?? "",
            name: e.name ?? "",
            userName: e.name ?? "",
            private: e.private ?? false,
            latLng: LatLng(e.location?.coordinates.last ?? 0,
                e.location?.coordinates.first ?? 0),
            image: e.image,
            distance: double.parse((e.distance ?? 0.0).toString()),
            friendStatus: 0,
            description: e.description ?? "",
            chatPermission: ChatPermission(),
            visibility: VisibilityPermission(),
            locationPermission: LocPermission(),
            isGroup: true,
            address: e.addressData?.address,
            createdBy: e.createdBy)));

    locationBothDataList.addAll(listGroupMember.map((e) => LocationBothData(
          id: e.sId ?? "",
          chatId: e.chatId ?? "",
          address: e.addressData?.address ?? "",
          location: e.location ??
              LocationData(
                  type: "type", coordinates: [latitude ?? 0, longitude ?? 0]),
          image: e.image ?? "",
          name: e.name ?? "",
          userStatus: "",
          description: e.description,
          private: e.private,
          distance: double.parse((e.distance ?? 0.0).toString()),
          chatPermission: ChatPermission(),
          visibility: VisibilityPermission(),
          locationPermission: LocPermission(),
          fullName: e.name,
          isGroup: true,
          members: e.members,
          admins: e.admins,
          createdBy: e.createdBy,
          addressData: e.addressData,
        )));

    locationItems.addAll(itemsGroups);
    //Log.debug("GetGroupLocationItems: $itemsGroups");
    return locationBothDataList;
  }

  Future<List<LocationBothData>> setEventData(List<AllEventData> eventListData,
      {bool isFromUpdate = false}) async {
    List<Place> itemsGroups =
        List.from(eventListData.mapIndexed((e, index) => Place(
              id: index + 1,
              userId: e.userId ?? "",
              name: e.userName ?? "",
              invitedUserId: e.invitedUserId ?? "",
              userName: e.userName ?? "",
              latLng: LatLng(e.location?.coordinates.last ?? 0,
                  e.location?.coordinates.first ?? 0),
              image: (e.image ?? []).isNotEmpty
                  ? e.image?.first
                  : (e.video ?? []).isNotEmpty
                      ? e.video?.first.thumbnail
                      : "",
              distance: e.distance,
              friendStatus: 0,
              description: e.description ?? "",
              visibility: VisibilityPermission(
                status: e.permission?.visibility.status ?? true,
                designation: e.permission?.visibility.designation ?? true,
                navigationLocation:
                    e.permission?.visibility.navigationLocation ?? true,
                picture: e.permission?.visibility.picture ?? true,
                post: e.permission?.visibility.post ?? true,
              ),
              locationPermission: LocPermission(
                notShared: e.permission?.location.notShared ?? false,
                whileUsingApp: e.permission?.location.whileUsingApp ?? false,
                withLinkedContact:
                    e.permission?.location.withLinkedContact ?? false,
                withPublic: e.permission?.location.withPublic ?? true,
              ),
              chatPermission: ChatPermission(
                contact: e.permission?.acceptMessage.contact ?? true,
                marketing: e.permission?.acceptMessage.marketing ?? true,
                public: e.permission?.acceptMessage.public ?? true,
              ),
              isEvent: true,
              address: e.physicalAddress,
              businessName: e.businessName,
              businessUserId: e.userId,
              businessAddressId: e.businessId,
              trustLevel: e.trust.toDouble(),
              eventName: e.title,
              eventId: e.eId,
              eventImage:
                  (e.image ?? []).isNotEmpty ? e.image?.first ?? "" : "",
              eventVideo: (e.video ?? []).isNotEmpty ? e.video?.first : null,
              eventDescription: e.description,
              colorCode: e.colorCode,
              status: e.status,
              eventDate: e.eventDate,
              eventTime: e.time,
              eventDuration: e.duration,
              eventNoOfGuest: e.noOfGuest ?? 0,
              eventVisibility: e.visibility,
              eventIsCancel: e.isCancel,
              eventIsDelete: e.isDelete,
              invitedStatus: e.invitedStatus,
              interestedUserCount: e.interestedUserCount,
              rsvpUserCount: e.rsvpUserCount,
              startDateTime: e.startDateTime,
              endDateTime: e.endDateTime,
              eventDates: e.eventDates,
              rsvpDate: e.rsvpDate ?? "",
            )));

    locationBothDataList.addAll(eventListData.map((e) => LocationBothData(
          id: e.userId ?? "",
          invitedUserId: e.invitedUserId ?? "",
          address: e.physicalAddress ?? "",
          location: e.location ??
              LocationData(coordinates: [
                e.location?.coordinates.last ?? 0,
                e.location?.coordinates.first ?? 0
              ]),
          image: e.profilePic ?? "",
          // distance: e.distance,
          distance: double.parse((e.distance / 1000).toString()),
          name: e.userName ?? "",
          userStatus: "",
          description: e.description,
          visibility: VisibilityPermission(
            status: e.permission?.visibility.status ?? true,
            designation: e.permission?.visibility.designation ?? true,
            navigationLocation:
                e.permission?.visibility.navigationLocation ?? true,
            picture: e.permission?.visibility.picture ?? true,
            post: e.permission?.visibility.post ?? true,
          ),
          locationPermission: LocPermission(
            notShared: e.permission?.location.notShared ?? false,
            whileUsingApp: e.permission?.location.whileUsingApp ?? false,
            withLinkedContact:
                e.permission?.location.withLinkedContact ?? false,
            withPublic: e.permission?.location.withPublic ?? true,
          ),
          chatPermission: ChatPermission(
            contact: e.permission?.acceptMessage.contact ?? true,
            marketing: e.permission?.acceptMessage.marketing ?? true,
            public: e.permission?.acceptMessage.public ?? true,
          ),
          fullName: e.title,
          isEvent: true,
          addressData: AddressData(address: e.physicalAddress),
          businessUserId: e.userId,
          businessAddressId: e.businessId,
          eventBusinessName: e.businessName,
          trustLevel: e.trust.toDouble(),
          eventName: e.title,
          eventId: e.eId,
          eventImage: (e.image ?? []).isNotEmpty ? e.image?.first ?? "" : "",
          eventVideo: (e.video ?? []).isNotEmpty ? e.video?.first : null,
          eventDescription: e.description,
          colorCode: e.colorCode,
          status: e.status,
          eventDate: e.eventDate,
          eventTime: e.time,
          eventDuration: e.duration,
          eventNoOfGuest: e.noOfGuest ?? 0,
          eventVisibility: e.visibility,
          eventIsCancel: e.isCancel,
          eventIsDelete: e.isDelete,
          invitedStatus: e.invitedStatus,
          interestedUserCount: e.interestedUserCount,
          rsvpUserCount: e.rsvpUserCount,
          startDateTime: e.startDateTime,
          endDateTime: e.endDateTime,
          eventDates: e.eventDates,
          rsvpDate: e.rsvpDate ?? "",
        )));

    locationItems.addAll(itemsGroups);
    if (isFromUpdate) {
      manager.setItems(locationItems);
      customInfoWindowController.hideInfoWindow?.call();
    }

    //Log.debug("GetEventDataItems: $itemsGroups");
    return locationBothDataList;
  }

  commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  onChatTap(String userId,
      {int convType = 1,
      int employee = 0,
      String employeeId = "",
      String businessAddressId = "",
      bool isFromJoin = false,
      String selectMessage = '',
      String businessChatCatgoryId = ''}) async {
    //Log.debug("CheckLoginStatus: ${pref.isLogin}");

    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {

          print(
              "${convType} convTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvType");
          if (pref.isLogin) {
            if (convType == 1) {
              debugPrint('1111---------------------------->>>>>> ');

              var hasConversation = await database
                  .getConversation(pref.userData?.id, userId, 1)
                  .getSingleOrNull();
              // Log.success("hasConversion $hasConversation");

              if (hasConversation == null) {
                socket.emitWithAck("createConversation",
                    data: {"to": userId, "from": pref.userData?.id, "type": 1},
                    handler: (data) async {
                  //Log.debug("MainProvider.createConversation: $data");
                  data["user"] = ChatUser.fromJson(data["user"]);

                  if (data["createdDate"] == 0) {
                    data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
                  }

                  if (data["updatedDate"] == 0) {
                    data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
                  }

                  data["employee"] = null;
                  data["members"] = null;
                  data["admins"] = null;

                  Conversation conversation = Conversation.fromJson(data);
                  await database.insertConversation(conversation);
                  socket.join([conversation.receiverId ?? ""]);

                  var inbox =
                      await database.getInboxData(pref.userData!.id!, userId);

                  Navigator.of(context)
                      .pushNamed(ChatView.routeName, arguments: inbox);
                  print('------------------->>>>>>>>1111111111');
                });
              } else {
                print('------------------->>>>>>>>2222222');

                var inbox =
                    await database.getInboxData(pref.userData!.id!, userId);

                //Log.debug("INBOX DATA :${jsonEncode(inbox)}");

                Navigator.of(context)
                    .pushNamed(ChatView.routeName, arguments: inbox);
              }
            } else if (convType == 2) {
              print(
                  "${selectMessage} selectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessage");
              // var inbox = await database.getBusinessInboxData(
              //     pref.userData!.id!, userId, selectMessage);
              //  inspect(inbox);
              // database.alterTable("conversations",'businessChatCatgoryId');
              print(
                  "${pref.userData?.id},pref.userData?.id--------------Home-----------------");
              print("${userId},userId-----------Home-------------------");
              print("${convType},convType-----------Home-------------------");
              print(
                  "${selectMessage},selectMessage-----------Home-------------------");
              print(
                  "${employee},employee---!!!!-----------Home-------------------");
              var hasConversation = employee == 1
                  ? await database
                      .getEmployeeBusinessConversation(pref.userData?.id,
                          userId, convType, employeeId, selectMessage)
                      .getSingleOrNull()
                  : await database
                      .getBusinessConversation(
                        pref.userData?.id,
                        userId,
                        convType,
                      )
                      .getSingleOrNull();
              print(
                  '${hasConversation} hasConversation------------------------------');
              if (hasConversation == null) {
                // commonSnackBar("loading, this may take a minute");
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(content: Text('Loading, this may take a minute')),
                // );
                print(
                    'has Conversation------------------------------------------------------------>>>>>>>>');
                createBusinessChat(
                    userId: userId,
                    convType: convType,
                    employee: employee,
                    employeeId: employeeId,
                    businessAddressId: businessAddressId,
                    selectMessage: selectMessage,
                    businessChatCategoryId: businessChatCatgoryId);
              } else {
                print('eeelllseeeeee---------------@@@---->>>>>>>>333333333');
                var inbox = await database.getBusinessInboxData(
                    pref.userData!.id!, userId, selectMessage);
                inbox = inbox?.copyWith(message: selectedMessageSubject);
                print(
                    "INBOX DETAILS------------------------------____ ${inbox?.toJson()}");
                //  if(inbox?.chatCategory != "booking request"  ){

                if (!(inbox?.active ?? false)) {
                  print(
                      "In Create Business Function----------------------------");
                  createBusinessChat(
                    userId: userId,
                    convType: convType,
                    employee: employee,
                    employeeId: employeeId,
                    businessAddressId: businessAddressId,
                    businessChatCategoryId: businessChatCatgoryId,
                  );
                } else {
                  print('------------------->>>>>>>>333333333');
                  //commonSnackBar("loading, this may take a minute");

                  Navigator.of(context)
                      .pushNamed(BusinessChatView.routeName, arguments: inbox);
                }
              }
            } else {
              debugPrint('333333333333333---------------------------->>>>>> ');
              var hasConversation1 =
                  database.getGroupConversation(pref.userData?.id, userId);
              var conversationData = await hasConversation1.get();
              if (conversationData.isEmpty) {
                socket.emitWithAck("createGroupConversation", data: {
                  "userId": pref.userData?.id,
                  "groupId": userId,
                  "isJoin": isFromJoin,
                }, handler: (data) async {
                  data["senderId"] = pref.userData?.id;
                  data["groupData"] = Group.fromJson(data["groupData"]);
                  if (data["members"] != null) {
                    data["members"] = (data["members"] as List)
                        .map((e) => ChatUser.fromJson(e))
                        .toList();
                  }
                  if (data["admins"] != null) {
                    data["admins"] = (data["admins"] as List)
                        .map((e) => ChatUser.fromJson(e))
                        .toList();
                  }

                  if (data["createdDate"] == 0) {
                    data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
                  }

                  if (data["updatedDate"] == 0) {
                    data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
                  }
                  Conversation conversation = Conversation.fromJson(data);
                  await database.insertConversation(conversation);
                  socket.join([conversation.chatId ?? ""]);

                  var inbox = await database.getGroupInboxData(
                      pref.userData!.id!, userId);
                  inbox = inbox?.copyWith(message: selectedMessageSubject);

                  Navigator.of(context)
                      .pushNamed(GroupChatView.routeName, arguments: inbox);
                });
              } else {
                print('------------------->>>>>>>>555555555555555');

                var inbox = await database.getGroupInboxData(
                    pref.userData!.id!, userId);
                inbox = inbox?.copyWith(message: selectedMessageSubject);
                //      Log.success("INBOX DETAILS ${inbox?.toJson()}");
                Navigator.of(context)
                    .pushNamed(GroupChatView.routeName, arguments: inbox);
              }
            }
          } else {
            showDialog(
              context: context,
              builder: (ctx) => const LoginDialog(),
            );
          }
        }

      }else{

          
        print(
            "${convType} convTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvTypeconvType");
        if (pref.isLogin) {
          if (convType == 1) {
            debugPrint('1111---------------------------->>>>>> ');

            var hasConversation = await database
                .getConversation(pref.userData?.id, userId, 1)
                .getSingleOrNull();
            // Log.success("hasConversion $hasConversation");

            if (hasConversation == null) {
              socket.emitWithAck("createConversation",
                  data: {"to": userId, "from": pref.userData?.id, "type": 1},
                  handler: (data) async {
                //Log.debug("MainProvider.createConversation: $data");
                data["user"] = ChatUser.fromJson(data["user"]);

                if (data["createdDate"] == 0) {
                  data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
                }

                if (data["updatedDate"] == 0) {
                  data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
                }

                data["employee"] = null;
                data["members"] = null;
                data["admins"] = null;

                Conversation conversation = Conversation.fromJson(data);
                await database.insertConversation(conversation);
                socket.join([conversation.receiverId ?? ""]);

                var inbox =
                    await database.getInboxData(pref.userData!.id!, userId);

                Navigator.of(context)
                    .pushNamed(ChatView.routeName, arguments: inbox);
                print('------------------->>>>>>>>1111111111');
              });
            } else {
              print('------------------->>>>>>>>2222222');

              var inbox =
                  await database.getInboxData(pref.userData!.id!, userId);

              //Log.debug("INBOX DATA :${jsonEncode(inbox)}");

              Navigator.of(context)
                  .pushNamed(ChatView.routeName, arguments: inbox);
            }
          } else if (convType == 2) {
            print(
                "${selectMessage} selectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessageselectMessage");
            // var inbox = await database.getBusinessInboxData(
            //     pref.userData!.id!, userId, selectMessage);
            //  inspect(inbox);
            // database.alterTable("conversations",'businessChatCatgoryId');
            print(
                "${pref.userData?.id},pref.userData?.id--------------Home-----------------");
            print("${userId},userId-----------Home-------------------");
            print("${convType},convType-----------Home-------------------");
            print(
                "${selectMessage},selectMessage-----------Home-------------------");
            print(
                "${employee},employee---!!!!-----------Home-------------------");
            var hasConversation = employee == 1
                ? await database
                    .getEmployeeBusinessConversation(pref.userData?.id, userId,
                        convType, employeeId, selectMessage)
                    .getSingleOrNull()
                : await database
                    .getBusinessConversation(
                      pref.userData?.id,
                      userId,
                      convType,
                    )
                    .getSingleOrNull();
            print(
                '${hasConversation} hasConversation------------------------------');
            if (hasConversation == null) {
              // commonSnackBar("loading, this may take a minute");
              // ScaffoldMessenger.of(context).showSnackBar(
              //   SnackBar(content: Text('Loading, this may take a minute')),
              // );
              print(
                  'has Conversation------------------------------------------------------------>>>>>>>>');
              createBusinessChat(
                  userId: userId,
                  convType: convType,
                  employee: employee,
                  employeeId: employeeId,
                  businessAddressId: businessAddressId,
                  selectMessage: selectMessage,
                  businessChatCategoryId: businessChatCatgoryId);
            } else {
              print('eeelllseeeeee---------------@@@---->>>>>>>>333333333');
              var inbox = await database.getBusinessInboxData(
                  pref.userData!.id!, userId, selectMessage);
              inbox = inbox?.copyWith(message: selectedMessageSubject);
              print(
                  "INBOX DETAILS------------------------------____ ${inbox?.toJson()}");
              //  if(inbox?.chatCategory != "booking request"  ){

              if (!(inbox?.active ?? false)) {
                print(
                    "In Create Business Function----------------------------");
                createBusinessChat(
                  userId: userId,
                  convType: convType,
                  employee: employee,
                  employeeId: employeeId,
                  businessAddressId: businessAddressId,
                  businessChatCategoryId: businessChatCatgoryId,
                );
              } else {
                print('------------------->>>>>>>>333333333');
                //commonSnackBar("loading, this may take a minute");

                Navigator.of(context)
                    .pushNamed(BusinessChatView.routeName, arguments: inbox);
              }
            }
          } else {
            debugPrint('333333333333333---------------------------->>>>>> ');
            var hasConversation1 =
                database.getGroupConversation(pref.userData?.id, userId);
            var conversationData = await hasConversation1.get();
            if (conversationData.isEmpty) {
              socket.emitWithAck("createGroupConversation", data: {
                "userId": pref.userData?.id,
                "groupId": userId,
                "isJoin": isFromJoin,
              }, handler: (data) async {
                data["senderId"] = pref.userData?.id;
                data["groupData"] = Group.fromJson(data["groupData"]);
                if (data["members"] != null) {
                  data["members"] = (data["members"] as List)
                      .map((e) => ChatUser.fromJson(e))
                      .toList();
                }
                if (data["admins"] != null) {
                  data["admins"] = (data["admins"] as List)
                      .map((e) => ChatUser.fromJson(e))
                      .toList();
                }

                if (data["createdDate"] == 0) {
                  data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
                }

                if (data["updatedDate"] == 0) {
                  data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
                }
                Conversation conversation = Conversation.fromJson(data);
                await database.insertConversation(conversation);
                socket.join([conversation.chatId ?? ""]);

                var inbox = await database.getGroupInboxData(
                    pref.userData!.id!, userId);
                inbox = inbox?.copyWith(message: selectedMessageSubject);

                Navigator.of(context)
                    .pushNamed(GroupChatView.routeName, arguments: inbox);
              });
            } else {
              print('------------------->>>>>>>>555555555555555');

              var inbox =
                  await database.getGroupInboxData(pref.userData!.id!, userId);
              inbox = inbox?.copyWith(message: selectedMessageSubject);
              //      Log.success("INBOX DETAILS ${inbox?.toJson()}");
              Navigator.of(context)
                  .pushNamed(GroupChatView.routeName, arguments: inbox);
            }
          }
        } else {
          showDialog(
            context: context,
            builder: (ctx) => const LoginDialog(),
          );
        }
      }
    }
  }

  Future<void> onGooglePlaces({double? latitude, double? longitude}) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).searching)),
      );
      //Log.debug("onGooglePlaces Called ${pref.globalSearchLocation?.toJson()}");
      var queryParameters = {
        "location":
            "${pref.globalSearchLocation?.latitude ?? latitude},${pref.globalSearchLocation?.longitude ?? longitude}",
        "keyword": searchController.text.trim(),
        // "key": "AIzaSyC5SwiM0cp2RTcV0oImhD1AU-eCgQygdkg",
        "key": AppConstants.googleApiKey,
        "radius": filterDistance * 1000
      };
      /*var queryParameters = {
        "locationbias": "circle:${filterDistance * 1000}@$latitude,$longitude",
        "inputtype": "textquery",
        "input": searchController.text.trim(),
        "key": AppConstants.googleApiKey,
        "fields": "place_id,formatted_address,name,geometry"
      };*/
      //Log.debug("onGooglePlacesRequest: $queryParameters");
      var response = await dio.get(
          "https://maps.googleapis.com/maps/api/place/nearbysearch/json",
          queryParameters: queryParameters);
      //var response = await dio.get("https://maps.googleapis.com/maps/api/place/findplacefromtext/json", queryParameters: queryParameters);
      //Log.debug("GetGoogleResponse: $response");
      //Log.debug(response.realUri);
      // //Log.debug(response.data);
      nearBySearch = NearBySearch.fromJson(response.data);
      //Log.success("Near By Search ::----> ${nearBySearch?.results![0].geometry?.location?.lat}");

      List<LocationBothData> locationData = [];
      //Log.debug("GetNearBySearchListLength: ${nearBySearch?.results?.length}");
      if ((nearBySearch?.results ?? []).isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).noDataFound)),
        );
        return;
      }

      // var locationList = nearBySearch?.candidates?.take(5).toList();
      // var locationList = nearBySearch?.results?.take(5).toList();
      var locationList = nearBySearch?.results?.toList();
      locationList?.forEach((a) {
        /*var distance1 = SphericalUtils.computeDistanceBetween(
                Point(a.geometry?.location?.lat ?? 0.0, a.geometry?.location?.lng ?? 0.0), Point(this.latitude, this.longitude)) /
            1000;*/
        var distance1 = calculateDistance(a.geometry?.location?.lat ?? 0.0,
            a.geometry?.location?.lng ?? 0.0, this.latitude, this.longitude);
        a.distance = distance1;
      });

      (locationList ?? []).sort((a, b) {
        return (a.distance ?? 0).compareTo((b.distance ?? 0));
      });

      if ((locationList ?? []).length > 5) {
        locationList =
            List<Results>.from((locationList ?? []).take(5).toList());
      }

      locationList?.forEach((e) async {
        //   Log.success("NearBySearch: ${e.toJson()}");
        var queryParameters = {
          "place_id": e.placeId,
          // "key": "AIzaSyC5SwiM0cp2RTcV0oImhD1AU-eCgQygdkg",
          "key": AppConstants.googleApiKey,
          "fields":
              "formatted_phone_number,international_phone_number,website,current_opening_hours"
        };
        var response = await dio.get(
            "https://maps.googleapis.com/maps/api/place/details/json",
            queryParameters: queryParameters);

        var photoUrl =
            "https://maps.googleapis.com/maps/api/place/photo?key=${AppConstants.googleApiKey}&maxwidth=100&photo_reference=";

        // Log.success("GetAllSearchDataFromPlacesAPI: ${response.data}");

        locationData.add(LocationBothData(
          id: e.placeId ?? "",
          address: e.vicinity ?? "",
          location: LocationData(type: "geo", coordinates: [
            e.geometry?.location?.lng ?? 0.0,
            e.geometry?.location?.lat ?? 0.0
          ]),
          image: (e.photos ?? []).isNotEmpty
              ? photoUrl + (e.photos?[0].photoReference ?? "")
              : "",
          // image: "",
          name: e.name ?? "",
          trustLevel: e.rating ?? 0.0,
          userStatus: "",
          contact: 0,
          mobile: response.data["result"]["international_phone_number"] ?? "",
          website: response.data["result"]["website"] ?? "",
          // current_opening_hours: response.data["result"]["current_opening_hours"] != null ? response.data["result"]["current_opening_hours"]["weekday_text"] : {},
          isGoogle: true,
          selfAsContact: false,
          distance: SphericalUtils.computeDistanceBetween(
              Point(e.geometry?.location?.lat ?? 0.0,
                  e.geometry?.location?.lng ?? 0.0),
              Point(this.latitude, this.longitude)),
          chatPermission: ChatPermission(),
          visibility: VisibilityPermission(),
          locationPermission: LocPermission(),
        ));

        if (locationList?.length == locationData.length) {
          locationData.sort((a, b) {
            return (a.distance).compareTo((b.distance));
          });
          locationBothDataList.addAll(locationData);
          List<Place> items = List.from(locationData.mapIndexed((e, index) =>
              Place(
                  id: index + 1,
                  userId: e.id,
                  name: e.fullName ?? e.name,
                  userName: e.name,
                  latLng: LatLng(e.location.coordinates.last,
                      e.location.coordinates.first),
                  image: e.image,
                  distance: double.parse((e.distance).toString()),
                  isGoogle: true,
                  mobile: e.mobile,
                  website: e.website,
                  address: e.address,
                  friendStatus: e.status,
                  isLinked: e.status == 3,
                  selfAsContact: false,
                  trustLevel: e.trustLevel,
                  chatPermission: e.chatPermission ?? ChatPermission(),
                  visibility: e.visibility ?? VisibilityPermission(),
                  locationPermission:
                      e.locationPermission ?? LocPermission())));
          locationItems.addAll(items);
          manager.setItems(locationItems);
          if (items.isNotEmpty) {
            googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
              CameraPosition(
                bearing: 0,
                target: LatLng(
                    pref.globalSearchLocation?.latitude ?? latitude ?? 0,
                    pref.globalSearchLocation?.longitude ?? longitude ?? 0),
                // target: LatLng(items.first.location.latitude, items.first.location.longitude),
                zoom: 14,
              ),
            ));
          }
          notifyListeners();
        }
      });
      if ((locationList ?? []).length > 5) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("5 of the closest results found")),
        );
      } else {
        if ((locationList ?? []).isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(
                    "${(locationList ?? []).length} result/s found nearby")),
          );
        }
      }
    } catch (e) {
      // Log.error("Error Are ::----> ${e.toString()}");
    }
  }

  void onSubmitted(String value) {
    //Log.debug("SearchOnSubmitted: $latitude, $longitude");
    customInfoWindowController.hideInfoWindow?.call();
    onSearch();
    getUserListFromLocation(callBusiness: selectedIndex == 0);
    getGroup();
    // getPostList(lastId: "");
    getEventList();
  }

  void onSearch() {
    if (categoryListData.isNotEmpty) {
      categoryListData[selectedIndex].isSelected = false;
      categoryListData[0].isSelected = true;
      selectedIndex = 0;
      notifyListeners();
    }
  }

  void onChanged(String value) {
    if (value.isEmptyOrNull) {
      context.hideKeyboard();
      customInfoWindowController.hideInfoWindow?.call();
      onSearch();
      getUserListFromLocation(callBusiness: selectedIndex == 0);
      getGroup();
      // getPostList(lastId: "");
      getEventList();
    }
  }

  // void submitLocation() async {
  //   DateTime currentTime = DateTime.now();
  //   //Log.debug("GetCurrentDate: $currentTime");
  //   //Log.debug("GetLastLocationTime: ${pref.lastLocationTime}");

  //   await saveGeoTag();
  //   if (pref.isLocationNotificationClick) {
  //     //Log.debug("CalledLocationIntervalAPIFromNotificationClick");
  //     pref.isLocationNotificationClick = false;
  //     showGetLocationDialog();
  //     checkLocationDifference();
  //   } else {
  //     if (pref.lastLocationTime.isNotEmpty) {
  //       _timer ??=
  //           Timer.periodic(const Duration(minutes: 15), (Timer timer) async {
  //         //Log.debug("TimerCalled");
  //         checkLocationDifference();
  //       });
  //       if (isFirstTime) {
  //         checkLocationDifference();
  //         getContacts(isTimeEmpty: false); // todo Contact Permission
  //       }
  //     } else {
  //       locationInterval();
  //       if (isFirstTime) {
  //         getContacts(isTimeEmpty: true); // todo Contact Permission
  //       }
  //     }
  //   }
  // }

  void submitLocation() async {
    DateTime currentTime = DateTime.now();
    //Log.debug("GetCurrentDate: $currentTime");
    //Log.debug("GetLastLocationTime: ${pref.lastLocationTime}");

    await saveGeoTag();
    if (pref.isLocationNotificationClick) {
      //Log.debug("CalledLocationIntervalAPIFromNotificationClick");
      pref.isLocationNotificationClick = false;
      showGetLocationDialog();
      checkLocationDifference();
    } else {
      if (pref.lastLocationTime.isNotEmpty) {
        _timer ??=
            Timer.periodic(const Duration(minutes: 15), (Timer timer) async {
          //Log.debug("TimerCalled");
          checkLocationDifference();
        });
        if (isFirstTime) {
          checkLocationDifference();
          getContacts(isTimeEmpty: false); // todo Contact Permission
        }
      } else {
        locationInterval();
        if (isFirstTime) {
          getContacts(isTimeEmpty: true); // todo Contact Permission
        }
      }
    }
  }

  void locationInterval({double? latitude, double? longitude}) {
    if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        ((latitude ?? this.latitude) != 0 &&
            (longitude ?? this.longitude) != 0) /*&& Platform.isIOS*/) {
      var locationInterval = LocationIntervalRequest(
          location: LocationInterval(
              latitude: latitude ?? this.latitude,
              longitude: longitude ?? this.longitude),
          address: pref.geoTag?.name);
      processData(
        _authRepository.locationInterval(locationInterval),
        showLoading: false,
        showErrorMsg: false,
        onSuccess: (data) async {
          setCurrentTime();
          // submitLocation();
        },
      );
    }
  }

  /*void openUserBusinessView(bool isBusiness, bool isGoogle, bool isEmployee, String userId, String name,
      [bool isValidTime = false]) {
    //Log.debug("GetSelectedName: $userId");
    var businessData = locationBothDataList.firstWhere((element) => element.name == name);
    //Log.debug("GetSelectedBusiness: ${businessData.id}");
    Navigator.of(context).pushNamed(OtherProfileView.routeName,
        arguments: OtherDataArguments(
          userId: userId,
          isBusiness: isBusiness,
          isGoogle: isGoogle,
          isEmployee: isEmployee,
          isValidTime: isValidTime,
          locationBusinessData: businessData,
        ));
  }*/

  void openUserBusinessView({
    required bool isBusiness,
    required bool isGoogle,
    required bool isEmployee,
    required String userId,
    required String name,
    bool isValidTime = false,
    String businessAddressId = "",
  }) {
    if (pref.isLogin) {
      //Log.debug("GetSelectedName: $userId");
      var businessData =
          locationBothDataList.firstWhere((element) => element.name == name);
      //Log.debug("GetSelectedBusiness: ${businessData.id}");
      //Log.debug("CurrentLatLong: $latitude, $longitude");
      /*LocationInterval locationInterval1 = LocationInterval(longitude: longitude, latitude: latitude);
      pref.currentLocation = locationInterval1;*/
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
          arguments: OtherDataArguments(
              userId: userId,
              isBusiness: isBusiness,
              isGoogle: isGoogle,
              isEmployee: isEmployee,
              isValidTime: isValidTime,
              locationBusinessData: businessData,
              businessAddressId: businessAddressId));
      debugPrint(
          'arguments----------->>>>> ${userId} -------$isBusiness-------$isGoogle-------$isEmployee------$isValidTime------------$businessAddressId------- khtammmmmmm');
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void openGroupInfo({required String groupId}) {
    if (pref.isLogin) {
      //Log.debug("GetGroupId: $groupId");
      if (listGroupMember.isNotEmpty) {
        var index =
            listGroupMember.indexWhere((element) => element.sId == groupId);
        Navigator.of(context).pushNamed(OtherProfileView.routeName,
            arguments: OtherDataArguments(
              userId: groupId,
              groupData: listGroupMember[index],
            ));
      } else {
        showDialog(
          context: context,
          builder: (ctx) => const LoginDialog(),
        );
      }
    }
  }

  void openBusinessChat(
      String userId, String businessName, String businessAddressId) {
    /*Navigator.of(context).pushNamed(BusinessEmployeeListView.routeName,
        arguments: BusinessEmployeeArguments(businessId: userId, businessName: businessName));*/
    showChatConfirmationDialog(userId, businessName, businessAddressId);
  }

  void openEmployeeChat(String userId, String businessName, String employeeId,
      String businessAddressId, String categoryId) {
    print(
        "i am in the openemployeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
    /*Navigator.of(context).pushNamed(BusinessEmployeeListView.routeName,
        arguments: BusinessEmployeeArguments(businessId: userId, businessName: businessName));*/
    showEmployeeSubjectDialog(
        userId, businessName, employeeId, businessAddressId, categoryId);
  }

  getColorForMarker(Place place) {
    if (place.isGoogle) {
      return AppColor.colorGreen;
    }

    if (place.isBusiness) {
      return AppColor.pinSky;
    }

    if (place.isEmployee) {
      // //Log.debug("EmployeeFound: ${place.name}");
      return AppColor.sky;
    }

    if (place.isGroup) {
      // //Log.debug("GroupFound: ${place.name}");
      return AppColor.navyBlue;
    }

    if (place.isEvent) {
      // //Log.debug("GroupFound: ${place.name}");
      return fromHex(place.colorCode ?? "");
    }

    // else
    if (!place.isGoogle &&
        !place.isBusiness &&
        !place.isEmployee &&
        !place.isGroup) {
      // //Log.debug("UserFound: ${place.name}");
      return null;
    }
  }

  getChatButton(Place markerItem,
      {bool isFromJoinGroup = false, bool isFromMap = false}) {
    // Log.error("GET_CHAT_BUTTOn: ${jsonEncode(markerItem.chatPermission)}");
    if (markerItem.chatPermission.contact && markerItem.selfAsContact) {
      //  Log.error("CONTACT_YES");
      return GestureDetector(
        onTap: () async {
          if (pref.isLogin) {
            if (markerItem.isBusiness) {
              openBusinessChat(markerItem.userId, markerItem.name,
                  markerItem.businessAddressId ?? "");
            } else if (markerItem.isEmployee) {
              print(
                  "GetBusinessIdffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1: ${markerItem.employees?.toJson()}");
              openEmployeeChat(
                markerItem.employees?.businessId ?? "",
                markerItem.name,
                markerItem.userId,
                markerItem.businessAddressId ?? "",
                markerItem.employees?.categoryId ?? "",
              );
            } else if (markerItem.isGoogle) {
              clickOnGoogleChat();
            } else {
              onChatTap(markerItem.userId,
                  convType: getConversationType(markerItem),
                  businessAddressId: markerItem.businessAddressId ?? "",
                  isFromJoin: isFromJoinGroup);
            }
          } else {
            showDialog(
              context: context,
              builder: (ctx) => const LoginDialog(),
            );
          }
        },
        child: Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: BoxDecoration(
            color: isFromMap
                ? AppColor.lightCard
                : getIconBGColor(markerItem) ?? AppColor.lightCard,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: Center(
            child: AppImage.asset(
              AppImages.chat,
              height: 16,
              color: isFromMap
                  ? AppColor.textPrimaryDark
                  : getIconColor(markerItem) ?? AppColor.textPrimaryDark,
            ),
          ),
        ),
        // child: const AppImage.asset(AppImages.message),
      );
    } else if (markerItem.chatPermission.public ||
        markerItem.friendStatus == 3 /*&& markerItem.distance <= 1*/) {
      // Log.error("PUBLIC_YES");
      return GestureDetector(
        onTap: () async {
          if (pref.isLogin) {
            if (markerItem.isBusiness) {
              openBusinessChat(markerItem.userId, markerItem.name,
                  markerItem.businessAddressId ?? "");
            } else if (markerItem.isEmployee) {
              print(
                  "GetBusinessIdcategoryyyyyyyyyyyyyyyyyyyyyyyyyyyyyy1: ${markerItem.employees?.businessId}");
              openEmployeeChat(
                markerItem.employees?.businessId ?? "",
                markerItem.name,
                markerItem.userId,
                markerItem.businessAddressId ?? "",
                markerItem.employees?.categoryId ?? "",
              );
            } else if (markerItem.isGoogle) {
              clickOnGoogleChat();
            } else {
              onChatTap(markerItem.userId,
                  convType: getConversationType(markerItem),
                  businessAddressId: markerItem.businessAddressId ?? "");
            }
          } else {
            showDialog(
              context: context,
              builder: (ctx) => const LoginDialog(),
            );
          }
        },
        child: Container(
          margin: const EdgeInsets.only(top: 4, right: 8),
          height: 26,
          width: 26,
          decoration: BoxDecoration(
            color: isFromMap
                ? AppColor.lightCard
                : getIconBGColor(markerItem) ?? AppColor.lightCard,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: Center(
            child: AppImage.asset(
              AppImages.chat,
              height: 16,
              color: isFromMap
                  ? AppColor.textPrimaryDark
                  : getIconColor(markerItem) ?? AppColor.textPrimaryDark,
            ),
          ),
        ),
        // child: const AppImage.asset(AppImages.message),
      );
    } else {
      // Log.error("PUBLIC_NOO");
      return const SizedBox.shrink();
    }
  }

  getChatButtonForList(LocationBothData peopleData) {
    if ((peopleData.chatPermission?.contact ?? false) &&
        peopleData.selfAsContact) {
      return GestureDetector(
        onTap: () {
          if (pref.isLogin) {
            if (peopleData.isBusiness) {
              openBusinessChat(peopleData.id, peopleData.name,
                  peopleData.businessAddressId ?? "");
            } else {
              onChatTap(peopleData.id,
                  convType: getConversationType(peopleData),
                  businessAddressId: peopleData.businessAddressId ?? "");
            }
          } else {
            showDialog(
              context: context,
              builder: (ctx) => const LoginDialog(),
            );
          }
        },
        child: Container(
          margin: const EdgeInsetsDirectional.only(top: 0),
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: context.colorScheme.primary.withOpacity(0.18),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(AppImages.chat),
          ),
        ),
      );
    } else if ((peopleData.chatPermission?.public ??
        false || peopleData.status == 3) /* && peopleData.distance <= 1*/) {
      return GestureDetector(
        onTap: () {
          if (pref.isLogin) {
            if (peopleData.isBusiness) {
              openBusinessChat(peopleData.id, peopleData.name,
                  peopleData.businessAddressId ?? "");
            } else {
              onChatTap(peopleData.id,
                  convType: getConversationType(peopleData),
                  businessAddressId: peopleData.businessAddressId ?? "");
            }
          } else {
            showDialog(
              context: context,
              builder: (ctx) => const LoginDialog(),
            );
          }
        },
        child: Container(
          margin: const EdgeInsetsDirectional.only(top: 0),
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: context.colorScheme.primary.withOpacity(0.18),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(AppImages.chat),
          ),
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  void showChatConfirmationDialog(
      String userId, String businessName, String businessAddressId) {
    var businessData = locationBusinessDataList
        .firstWhere((element) => element.businessId == userId);
    //Log.debug("GetBusinessData: ${businessData.toJson()}");
    manageSubjectFilterList(businessData.category?.id ?? "");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.3,
          maxChildSize: 0.3,
          minChildSize: 0.25,
          expand: false,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(16, 16, 16, context.bottomPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).selectMessageSubject,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Flexible(
                    child: ListView.builder(
                      controller: scrollController,
                      physics: const ScrollPhysics(),
                      itemCount: filterSubjectListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            selectedMessageSubject =
                                filterSubjectListData[index].name.toString();
                            onChatTap(userId,
                                convType: ConvType.business.index + 1,
                                businessAddressId: businessAddressId,
                                selectMessage: filterSubjectListData[index]
                                    .name
                                    .toString(),
                                businessChatCatgoryId:
                                    filterSubjectListData[index]
                                        .subjectId
                                        .toString());
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 12,
                                right: 12,
                                bottom:
                                    index == (filterSubjectListData.length - 1)
                                        ? 0
                                        : 12),
                            child: Text(
                              filterSubjectListData[index].name.toString(),
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void showEmployeeSubjectDialog(String userId, String businessName,
      String employeeId, String businessAddressId, String categoryId) {
    //Log.debug("GetLocationUserDataList : ${locationUserDataList.length}");
    var userData = locationUserDataList
        .firstWhere((element) => element.userId == employeeId);
    //Log.debug("GetUserData: $userData");
    manageSubjectFilterList(userData.employees?.categoryId ?? "");
    getSubjectList();

    //  getBusinesssubjectcategorylist();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.3,
          maxChildSize: 0.3,
          minChildSize: 0.25,
          expand: false,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(16, 16, 16, context.bottomPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).selectMessageSubject,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: filterSubjectListData.length,
                      // itemCount: businesssubjectcategoryListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        //  print(businesssubjectcategoryListData.length,);
                        print(
                            "${filterSubjectListData[index].subjectId}----------------------------------------iddddddddddcategoryListData");
                        // inspect(businesssubjectcategoryListData);
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            selectedMessageSubject =
                                filterSubjectListData[index].name.toString();
                            debugPrint(
                                'filterSubjectListData[index].name.toString();---------------->>>>> ${filterSubjectListData[index].name.toString()}');
                            debugPrint('userId---------------->>>>> ${userId}');
                            debugPrint(
                                'ConvType.business.index + 1;---------------->>>>> ${ConvType.business.index + 1}');
                            debugPrint(
                                'employeeId;---------------->>>>> ${employeeId}');
                            debugPrint(
                                'filterSubjectListData[index].name.toString();---------------->>>>> ${filterSubjectListData[index].name.toString()}');

                            debugPrint(
                                'ffilterSubjectListData[index].subjectId.toString();---------------->>>>> ${filterSubjectListData[index].subjectId.toString()}');

                            onChatTap(userId,
                                convType: ConvType.business.index + 1,
                                employee: 1,
                                employeeId: employeeId,
                                businessAddressId: businessAddressId,
                                selectMessage: filterSubjectListData[index]
                                    .name
                                    .toString(),
                                businessChatCatgoryId:
                                    filterSubjectListData[index]
                                        .subjectId
                                        .toString());
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 12,
                                right: 12,
                                bottom:
                                    index == (filterSubjectListData.length - 1)
                                        ? 0
                                        : 12),
                            child: Text(
                              filterSubjectListData[index].name.toString(),
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Gap(12),
                  InkWell(
                    onTap: () {
                      selectedMessageSubject = "personal message";
                      Navigator.of(context).pop();

                      debugPrint(
                          'ConvType.user.index + 1;---------------->>>>> ${ConvType.user.index + 1}');
                      debugPrint(
                          'employeeId;---------------->>>>> ${employeeId}');
                      onChatTap(employeeId,
                          convType: ConvType.user.index + 1,
                          employee: 1,
                          employeeId: employeeId);
                      // onChatTap(userId, convType: ConvType.user.index + 1, employee: 1, employeeId: employeeId);
                    },
                    child: Text(
                      S.of(context).personalMessage,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Gap(12),
                ],
              ),
            );
          },
        );
      },
    );

    /*showDialog(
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
                      "select message subject",
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                    ),
                    const Gap(8),
                    Expanded(
                      child: ListView.separated(
                        itemCount: userStatusList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                              selectedMessageSubject = userStatusList[index];
                              onChatTap(userId, ConvType.business.index + 1, 1, employeeId);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12, right: 12, bottom: 12),
                              child: Text(
                                userStatusList[index],
                                style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(6),
                      ),
                    ),
                  ],
                )),
          );
        });*/
  }

  openChatView(String userId) async {
    var inbox = await database.getInboxData(pref.userData!.id!, userId);
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
    if (pref.isBusinessSelect) {
      if (pref.isBusinessVerify == false) {
        ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
      } else {
        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      }
      }else{
              Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      }
    }
  }

  Future getContacts({required bool isTimeEmpty}) async {
    if (pref.isLogin) {
      var checkPermission =
          await PermissionHelper.contact(context).checkPermission();
      if (checkPermission) {
        getContactList(isTimeEmpty: isTimeEmpty);
      }
      /*if (isPermissionGranted && !pref.isContactShow) {
        showContactUseDialog();
      } else {
        var checkPermission =
            await PermissionHelper.contact(context).checkPermission();
        if (checkPermission && !pref.isContactShow) {
          showContactUseDialog();
        }
      }
      getContactList(isTimeEmpty: isTimeEmpty);*/
    }
  }

  showContactUseDialog() {
    pref.isContactShow = true;
    if (pref.isLogin) {
      showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "add friends and family",
                      style: context.textTheme.displayLarge,
                    ),
                    const Gap(16),
                    Text(
                      S.of(context).descInviteContactFrd,
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelLarge,
                    ),
                    const Gap(12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /*Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.surfaceVariant,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(S.of(context).cancel),
                        ),
                      ),
                      const Gap(12),*/
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacementNamed(
                                  MyContactView.routeName,
                                  arguments: 1);
                            },
                            child: Text(S.of(context).ok),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          });
    }
  }

  showCompleteUserProfileDialog() {
    pref.isProfileShow = true;
    if (pref.isLogin) {
      showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).btnCompleteProfile,
                      style: context.textTheme.displayLarge,
                    ),
                    const Gap(16),
                    Text(
                      S.of(context).completeProfileDesc,
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelLarge,
                    ),
                    const Gap(12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /*Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.surfaceVariant,
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(S.of(context).cancel),
                        ),
                      ),
                      const Gap(12),*/
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context)
                                  .pushReplacementNamed(ProfileView.routeName);
                            },
                            child: Text(S.of(context).ok),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          });
    }
  }

  getContactList({required bool isTimeEmpty}) async {
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];

    var contacts = await fc.FlutterContacts.getContacts(
        withProperties: true, withPhoto: true, withThumbnail: true);
    await CountryCodes.init();
    CountryDetails details = CountryCodes.detailsForLocale();

    for (var element in contacts) {
      String? email;
      if (element.emails.isNotEmpty) {
        //Log.debug("GetEmail: ${element.emails.first.address}");
        email = element.emails.first.address;
        // , email: (email ?? "").isEmpty ? null : email)
        if (!(email.isNullOrEmpty)) {
          emailList.add(PostContact(
              name: element.displayName.isNullOrEmpty
                  ? email
                  : element.displayName,
              email: (email ?? "").isEmpty ? null : email));
        }
      }

      if (element.phones.isNotEmpty) {
        if (element.phones.first.number.isNotEmpty) {
          var number = element.phones.first.number;
          // //Log.debug("CheckNumberInIos: ${element.displayName} $number");

          number = number.replaceAll(RegExp('[^0-9+]'), '');
          number = checkMobileNumber(number);

          // //Log.debug("CheckNumberInIos: $number");

          if (!number.startsWith("+")) {
            number = "${details.dialCode ?? "+27"}$number";
          }

          // //Log.debug("CheckNumberInIos: $number");

          // contactList.add(PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName, email: (email ?? "").isEmpty ? null : email));
          contactList.add(
            PostContact(
                mobile: number.replaceAll(" ", ""),
                name: element.displayName.isNullOrEmpty
                    ? number.replaceAll(" ", "")
                    : element.displayName),
          );
        }
      }
    }

    isFirstTime = false;
    processData<List<SyncContactDataResponse>>(
        _linkListRepository.syncContacts(
          contactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
          businessId: pref.userData?.businessId,
        ),
        showLoading: false, onSuccess: (data) {
      // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
      pref.phoneContactData = PhoneContactData(
          apiContactList: data,
          phoneContactList: contactList,
          emailList: emailList);
      //Log.debug(
      // "PhoneContactListLengthFromHome: ${pref.phoneContactData?.apiContactList.length}");
      if (!pref.isContactShow) {
        showContactUseDialog();
      }

      manageCompleteProfileDialog(isTimeEmpty: isTimeEmpty);
    }, onFailure: (fail) {
      isFirstTime = true;
    });
    notifyListeners();
  }

  manageCompleteProfileDialog({required bool isTimeEmpty}) {
    if (pref.userData?.isProfileComplete == 0) {
      DateTime currentTime = DateTime.now();
      //Log.debug("GetCurrentDate: $currentTime");
      //Log.debug("LastLocationTime: ${pref.lastLocationTime}");
      var lastLocalTime = pref.lastLocationTime.toDateTime();
      final difference =
          currentTime.difference(lastLocalTime ?? DateTime.now());
      //Log.debug(
      //  "GetTimeDifferenceForCompleteProfileDialog: ${difference.inHours}");
      if (!pref.isCompleteProfileShow) {
        showCompleteProfileDialog();
      } else {
        if (difference.inDays >= 7) {
          showCompleteProfileDialog();
        }
      }
    }
  }

  Future<void> saveGeoTag() async {
    //Log.debug("GetFetchLatitude: $latitude, Longitude: $longitude");
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latitude, longitude);
    if (!placemarks.isEmptyOrNull) {
      if (!(pref.userData?.permissions?.location.notShared ?? false)) {
        pref.geoTag = GeoTag(
            location: LocationData(
              type: "Point",
              coordinates: [longitude, latitude],
            ),
            name:
                "${placemarks.first.locality}, ${placemarks.first.administrativeArea}, ${placemarks.first.isoCountryCode}");

        // workManager();
        // initPlatformState();
      } else {
        pref.removeGeoTag = true;
      }
    }
  }

  void getConfigurable() {
    processData<LimitationData>(
      _authRepository.getConfigurable(),
      showLoading: false,
      onSuccess: (data) {
        pref.limitationData = data;
        //Log.debug("data ::::${jsonEncode(data)}");
        //Log.debug(
        // "pref.limitationData?.event = ${pref.limitationData?.event?.images}");
      },
    );
  }

  void getGroup(
      {bool callBusiness = true, double? latitude, double? longitude}) {
    var locationData = LocationDataReq(
        lat: latitude ?? this.latitude,
        long: longitude ?? this.longitude,
        range: 30,
        search: searchController.text,
        skipId: pref.userData?.id);

    processData<List<GroupMembers>>(
        _userRepository.getGroup(locationDataReq: locationData),
        onSuccess: (data) {
      //Log.debug("GetGroupList: $data");
      listGroupMember.clear();
      listGroupMember.addAll(data);
    }, showLoading: false);
  }

  Future<void> getPostList(
      {required String lastId, bool showLoading = false}) async {
    Map<String, dynamic> map = {};
    map["lat"] = /*pref.filterLocation?.coordinates.last ?? */ lat ?? latitude;
    map["long"] = /*pref.filterLocation?.coordinates.first ?? */
        long ?? longitude;
    map["lastId"] = lastId;
    //map["type"] = 1;
    if (searchController.text.trim().isNotEmpty) {
      map["search"] = searchController.text.trim();
    }

    if (isFilterApply) {
      map["minRange"] = "0";
      map["maxRange"] = filterDistance;
      map["visibility"] = "";
      map["trustLevel"] = trustLevel;
    }

    await processData<List<SocialsData>>(_socialsRepository.postList(data: map),
        onSuccess: (response) {
      //Log.debug("GetPostResponseList: ${response.length}");
      postList.clear();
      response = List<SocialsData>.from(response
          .where((element) =>
              (element.userName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.title ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.physicalAddress ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.businessName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.repost?.title ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()) ||
              (element.repost?.fullName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim()))
          .toList());
      //Log.debug("GetPostResponseFilterList: ${response.length}");
      if (response.isNotEmpty) {
        postList = List<SocialsData>.from(response);

        postData = postList;
        // List<SocialsData> socialsDataList = jsonDataList.map((jsonObject) {
        //   return SocialsData.fromJson(jsonObject);
        // }).toList();
        // jsonDataList= socialsDataList;
        savePostData();

        //manageAllCategory();
      } else {
        var postIndex =
            categoryListData.indexWhere((element) => element.id == "100");
        if (postIndex != -1) {
          categoryListData.removeAt(postIndex);
          manageList(
            userList: isFilterApply
                ? locationFilterUserDataList
                : locationUserDataList,
            businessList: isFilterApply
                ? locationFilterBusinessDataList
                : locationBusinessDataList,
            groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
            eventList: isFilterApply ? eventList : eventList,
          );
        }
      }
      notifyListeners();
    }, showLoading: showLoading);
  }

  savePostData() async {
    String jsonString = jsonEncode(postData);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('key', jsonString);
  }

  getEventList(
      {double? latitude,
      double? longitude,
      bool isFromBusEvent = false,
      bool showLoading = true}) async {
    await processData<List<AllEventData>>(
        _eventListRepository.getEventList(
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
            range: isFilterApply ? filterDistance : 50,
            search: searchController.text.trim(),
            isMap: true),
        showLoading: showLoading, onSuccess: (data) {
      eventList.clear();
      //Log.debug("GetEventListLength: ${data.length}");
      data = List.from(data
          .where((element) =>
              (element.userName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim().toLowerCase()) ||
              (element.title ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim().toLowerCase()) ||
              (element.businessName ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim().toLowerCase()) ||
              (element.eId ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim().toLowerCase()) ||
              (element.physicalAddress ?? "")
                  .toLowerCase()
                  .contains(searchController.text.trim().toLowerCase()))
          .toList());
      //eventList.addAll(data);
      //Log.debug("GetEventListLengthFilter: ${data.length}");

      if (data.isNotEmpty) {
        eventList = List<AllEventData>.from(data);
        // manageAllCategory();
      } else {
        var eventIndex =
            categoryListData.indexWhere((element) => element.id == "4");
        if (eventIndex != -1) {
          categoryListData.removeAt(eventIndex);
          manageList(
            userList: isFilterApply
                ? locationFilterUserDataList
                : locationUserDataList,
            businessList: isFilterApply
                ? locationFilterBusinessDataList
                : locationBusinessDataList,
            groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
            eventList: isFilterApply ? eventList : eventList,
          );
        }
      }

      if (isFromBusEvent && eventList.isNotEmpty) {
        //Log.debug("GetEventListLengthFilterSetData");
        setEventData(eventList);
      }
      notifyListeners();
    });
  }

  bool getTrustFilter(int trustLevel) {
    return ratingList
        .filter((element) => element.isSelected)
        .toList()
        .where((element) {
      return element.id == trustLevel.toInt();
    }).isNotEmpty;
  }

  void manageCategoryList({
    required List<LocationBusinessData> businessDataList,
    required List<LocationUserData> userDataList,
    required List<GroupMembers> groupDataList,
    required List<AllEventData> eventDataList,
    required List<SocialsData> postDataList,
  }) {
    categoryListData.clear();
    if (businessDataList.isNotEmpty) {
      if (userDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "2", name: "people", image: AppImages.people));
      }

      if (postList.isNotEmpty &&
          categoryListData
              .where((element) => element.id == "100")
              .toList()
              .isEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "100", name: S.current.posts, image: AppImages.socials));
      }

      if (eventDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "4", name: "events", image: AppImages.people));
      }

      if (groupDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "3", name: "group chats", image: AppImages.people));
      }

      categoryListData.addAll(businessDataList.map((e) => BusinessCategoryData(
            name: e.category?.name ?? "",
            id: e.category?.id ?? "",
            image: Singletons.I.environment.config.imageUrl +
                (e.category?.image ?? ""),
          )));

      categoryListData = List<BusinessCategoryData>.from(
          categoryListData.distinctBy((selector) => selector.id)
            ..removeWhere((element) => (element.name ?? "").isEmpty));

      manageAllCategory();
    } else {
      if (userDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "2", name: "people", image: AppImages.people));
      }

      if (postList.isNotEmpty &&
          categoryListData
              .where((element) => element.id == "100")
              .toList()
              .isEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "100", name: S.current.posts, image: AppImages.socials));
      }

      if (eventDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "4", name: "events", image: AppImages.people));
      }

      if (groupDataList.isNotEmpty) {
        categoryListData.add(BusinessCategoryData(
            id: "3", name: "group chats", image: AppImages.people));
      }
      manageAllCategory();
    }
    //notifyListeners();
  }

  manageAllCategory() {
    //Log.debug("ManageCategoryForPost: ${postList.length}");
    if (categoryListData.isNotEmpty) {
      if (categoryListData.length > 1) {
        // categoryListData.insert(0, BusinessCategoryData(id: "1", name: "all", isSelected: true, image: AppImages.allCategory));
        if (categoryListData
            .where((element) => element.id == "1")
            .toList()
            .isEmpty) {
          categoryListData.insert(
              0,
              BusinessCategoryData(
                  id: "1", name: "all", image: AppImages.allCategory));
        }
        for (var element in categoryListData) {
          if (element.id != "1") {
            element.isSelected = false;
          } else {
            element.isSelected = true;
          }
        }
      } else {
        var allIndex =
            categoryListData.indexWhere((element) => element.id == "1");
        if (allIndex != -1) {
          categoryListData.removeAt(allIndex);
        }
        //categoryListData[0].isSelected = true;
      }
      selectedCategory = categoryListData[0];
      selectedIndex = 0;
    }
    notifyListeners();
  }

  void manageBothDataListFromFilter(List<LocationBusinessData> businessList,
      List<LocationUserData> userList, List<GroupMembers> groupList) {
    locationBothDataList.clear();
    locationBothDataList.addAll(businessList.map((e) => LocationBothData(
          id: e.businessId ?? "",
          businessUserId: e.businessUserId,
          address: e.physicalAddress ?? "",
          businessBio: e.businessBio ?? "",
          mobile: e.mobile ?? "",
          email: e.email ?? "",
          businessAddressId: e.businessAddressId,
          location: e.location,
          image: e.image ?? "",
          name: e.businessName,
          userStatus: e.businessStatus ?? "",
          status: e.status,
          distance: double.parse((e.distance).toString()),
          isBusiness: true,
          trustLevel: e.trustLevel,
          contact: 0,
          chatPermission: e.chatPermission,
          visibility: e.visibility,
          locationPermission: e.locationPermission,
        )));

    locationBothDataList.addAll(userList.map((e) => LocationBothData(
          id: e.userId,
          address: e.address ?? "",
          location: e.location,
          image: e.profilePic ?? "",
          name: e.name ?? "",
          email: e.email ?? "",
          mobile: e.mobile ?? "",
          userStatus: e.userStatus ?? "",
          status: e.status,
          trustLevel: e.trustLevel,
          distance: double.parse((e.distance).toString()),
          contact: e.contact,
          /*isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
                  isValidTimeRange(e.employees?.workHour?.startTime ?? "", e.employees?.workHour?.endTime ?? "") &&
                  isTodayAvailable(e.employees?.workDays ??
                      [])
              ? true
              : false,*/
          isEmployee: (e.employees?.businessId ?? "").isNotEmpty &&
              checkIsEmployeeOrNot(
                employeeData: e.employees,
                isDesignationShow: e.visibility?.designation ?? true,
                designationShowType: e.designation?.showDesignationOn ?? 1,
                employeeLocation: LatLng(
                    e.location.coordinates.last, e.location.coordinates.first),
              ),
          employees: e.employees,
          selfAsContact: e.contact == 1,
          chatPermission: e.chatPermission,
          visibility: e.visibility,
          locationPermission: e.locationPermission,
          fullName: e.fullName ?? e.name,
        )));

    locationBothDataList.addAll(groupList.map((e) => LocationBothData(
          id: e.sId ?? "",
          chatId: e.chatId ?? "",
          address: "",
          location: e.location ??
              LocationData(
                  type: "type", coordinates: [latitude ?? 0, longitude ?? 0]),
          image: e.image ?? "",
          name: e.name ?? "",
          userStatus: "",
          description: e.description,
          private: e.private,
          distance: e.distance ?? 0,
          chatPermission: ChatPermission(),
          visibility: VisibilityPermission(),
          locationPermission: LocPermission(),
          fullName: e.name,
          isGroup: true,
          members: e.members,
          admins: e.admins,
          createdBy: e.createdBy,
          addressData: e.addressData,
        )));
    //Log.debug("GetLocationBothDataListLength: ${locationBothDataList.length}");
    notifyListeners();
  }

  bottomItemSelect({required int type}) {
    isHomeSelect = false;
    isSocialsSelect = false;
    isChatSelect = false;
    isEventsSelect = false;
    isRideSelect = false;

    if (type == BottomNav.home.index) {
      isHomeSelect = true;
    } else if (type == BottomNav.socials.index) {
      isSocialsSelect = true;
    } else if (type == BottomNav.chat.index) {
      isChatSelect = true;
    } else if (type == BottomNav.events.index) {
      isEventsSelect = true;
    } else if (type == BottomNav.ride.index) {
      isRideSelect = true;
    }

    notifyListeners();
  }

  void onTapSearchPeople() {
    Navigator.of(context).pushNamed(GlobalUserView.routeName);
  }

  void managedListBySelectedIndex() {
    /*if ((selectedIndex == 1 && locationUserDataList.isNotEmpty) ||
        (selectedIndex == 1 && listGroupMember.isNotEmpty && locationUserDataList.isEmpty) ||
        (selectedIndex == 2 && listGroupMember.isNotEmpty && locationUserDataList.isNotEmpty) ||
        selectedIndex == 0) {
      //Log.debug("AllOrPeopleSelect");
      manageList(
        userList: isFilterApply ? locationFilterUserDataList : locationUserDataList,
        businessList: isFilterApply ? locationFilterBusinessDataList : locationBusinessDataList,
        groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
        eventList: isFilterApply ? eventList : eventList,
      );
    } else {
      //Log.debug("BusinessSelect");
      manageBusinessList(
        businessDataList: isFilterApply ? locationFilterBusinessDataList : locationBusinessDataList,
      );
    }*/

    if (selectedCategory?.id == "1" ||
        selectedCategory?.id == "2" ||
        selectedCategory?.id == "3" ||
        selectedCategory?.id == "4") {
      print("iam in managelist");
      manageList(
        userList:
            isFilterApply ? locationFilterUserDataList : locationUserDataList,
        businessList: isFilterApply
            ? locationFilterBusinessDataList
            : locationBusinessDataList,
        groupList: isFilterApply ? listFilterGroupMember : listGroupMember,
        eventList: isFilterApply ? eventList : eventList,
      );
    } else {
      print("manageBusinessList");
      //Log.debug("BusinessSelect");
      manageBusinessList(
        businessDataList: isFilterApply
            ? locationFilterBusinessDataList
            : locationBusinessDataList,
      );
    }
  }

  void clickOnGoogleChat() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text(S.of(context).theRegisterYourBusinessToEnableChatMsgMustBe)),
    );
  }

  void manageSubjectFilterList(String categoryId) {
    var isSubjectSelect = false;
    for (var element in subjectListData) {
      if (!isSubjectSelect) {
        if (element.categoryId == categoryId) {
          filterSubjectListData.clear();
          filterSubjectListData.addAll(element.child);
          isSubjectSelect = true;
        }
      }
    }

    //Log.debug("SubjectListLength: ${filterSubjectListData.length}");

    if (filterSubjectListData.isEmpty) {
      if (subjectListData.isNotEmpty) {
        filterSubjectListData
            .addAll(List<SubjectListData>.from(subjectListData[0].child));
      }
    }
    notifyListeners();
  }

  void manageSubjectFilterListNew(String categoryId) {
    var isSubjectSelect = false;
    for (var element in subjectListData) {
      if (!isSubjectSelect) {
        if (element.categoryId == categoryId) {
          filterSubjectListData.clear();
          filterSubjectListData.addAll(element.child);
          isSubjectSelect = true;
        }
      }
    }

    //Log.debug("SubjectListLength: ${filterSubjectListData.length}");

    if (filterSubjectListData.isEmpty) {
      if (subjectListData.isNotEmpty) {
        filterSubjectListData
            .addAll(List<SubjectListData>.from(subjectListData[0].child));
      }
    }
    notifyListeners();
  }

  Future<void> openGoogleMapApp(
      {required String placeId,
      required String name,
      required LatLng latLng}) async {
    var directionUrl = "";
    if (Platform.isAndroid) {
      directionUrl =
          "https://www.google.com/maps/search/?api=1&query=$name&query_place_id=$placeId";
    }

    if (Platform.isIOS) {
      // directionUrl = "comgooglemapsurl://maps.google.com/?q=${destination.latitude},${destination.longitude}&directionsmode=${drivingMode == DrivingMode.bicycling ? DrivingMode.driving : drivingMode.name.toString()}";
      directionUrl =
          "maps://http://maps.apple.com/?q=$name&sll=${latLng.latitude},${latLng.longitude}";
    }

    await launchUrl(directionUrl);
  }

  void openNavigateRoute(
      {required LatLng source, required LatLng destination}) {
    if (pref.isLogin) {
      if (!(pref.userData?.permissions?.location.notShared ?? false)) {
        Navigator.of(context).pushNamed(
          MapRouteView.routeName,
          arguments: MapRouteArgument(
            source: source,
            destination: destination,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(S.of(context).yourLocationPermissionIsDisabled)),
        );
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  String getKmAway(LocationBothData peopleData) {
    if ((pref.userData?.permissions?.location.notShared ?? false)
        //  ||
        //     !locationPermission
        ) {
      return S.of(context).noLocationAvailable;
    } else {
      if (peopleData.location.coordinates.isNotEmpty) {
        double distance = calculateDistance(
          /*pref.userData?.address?.location?.coordinates.last ?? 0,
          pref.userData?.address?.location?.coordinates.first ?? 0,*/
          appOpenLatitude,
          appOpenLongitude,
          peopleData.location.coordinates.last,
          peopleData.location.coordinates.first,
        );
        return S.of(context).textKmAway((distance).round());
      } else {
        return S.of(context).noLocationAvailable;
      }
      // return S.of(context).textKmAway((peopleData.distance / (peopleData.isGoogle ? 1000 : 1)).round());
    }
  }

  String getKmAwayOnMap(Place markerItem) {
    if ((pref.userData?.permissions?.location.notShared ?? false)
        //  ||
        //     !locationPermission
        ) {
      return S.of(context).noLocationAvailable;
    } else {
      if (markerItem.latLng.latitude != 0 && markerItem.latLng.longitude != 0) {
        double distance = calculateDistance(
          appOpenLatitude,
          appOpenLongitude,
          markerItem.latLng.latitude,
          markerItem.latLng.longitude,
        );

        return S.of(context).textKmAway((distance).round());
      } else {
        return S.of(context).noLocationAvailable;
      }
      // return S.of(context).textKmAway((peopleData.distance / (peopleData.isGoogle ? 1000 : 1)).round());
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  int getConversationType(dynamic peopleData) {
    if (peopleData.isBusiness) {
      return ConvType.business.index + 1;
    }

    if (peopleData.isGroup) {
      return ConvType.group.index + 1;
    }

    return ConvType.user.index + 1;
  }

  Future<void> launchUrlBrowser(String url) async {
    if (!url.toString().isNullOrEmpty) {
      await launchUrl(url);
    }
  }

  unReadNotificationCount() {
    Map<String, dynamic> map = {'isRead': false};
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      //Log.debug("GetNotificationListData----------------------------------------: ${response.toJson()}");
      var unReadCount = getUnReadNotificationCount(notificationList: response);
      //Log.debug("GetUnreadCount: $unReadCount");
      notificationCount = unReadCount;
      // notificationCount = response.count ?? 0;
      notifyListeners();
    }, showLoading: false);
  }

  String setNotificationCount(int count) {
    if (count > 99) {
      return "99+";
    } else {
      return count.toString().padLeft(2, '0');
    }
  }

// void createBusinessChat({
//   required String userId,
//   required int convType,
//   required int employee,
//   required String employeeId,
//   required String businessAddressId,
//   String? selectMessage
// }) {
//   socket.emitWithAck("createBusinessConversation", data: {
//     "to": userId,
//     "from": pref.userData?.id,
//     "type": convType,
//     "employee": employee,
//     "employeeId": employeeId,
//     "businessAddressId": businessAddressId,
//     "chatCategory": selectMessage,

//   }, handler: (data) async {
//     //Log.debug("MainProvider.createConversation: $data");

//     data["senderId"] = pref.userData?.id;
//     data["businessAddressId"] = businessAddressId;
//     data["business"] = Business.fromJson(data["business"]);
//     data["user"] = ChatUser.fromJson(data["user"]);
//     if (data["employee"] != null) {
//       // data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
//       data["employee"] = (data["employeeData"] as List)
//           .map((e) => ChatUser.fromJson(e))
//           .toList();
//     }

//     if (data["createdDate"] == 0) {
//       data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
//     }

//     if (data["updatedDate"] == 0) {
//       data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
//     }
// data["chatCategory"] = selectMessage;
//     var inbox = await database.getBusinessInboxData(pref.userData!.id!, userId);
//     inbox = inbox?.copyWith(message: selectMessage);
//      Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);

//     // if (inbox?.chatCategory == selectedMessageSubject) {

//     //   Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);
//     // } else {

//     //   Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);

//     // }

//     print('------------------->>>>>>>>ssssssssss-----${selectMessage}');
//   });
// }

  void createBusinessChat(
      {required String userId,
      required int convType,
      required int employee,
      required String employeeId,
      required String businessAddressId,
      required String businessChatCategoryId,
      String? selectMessage}) {
    print("${convType} convType---------------Home---------------");
    print("${userId} businessChatCategoryId-------------Home-----------------");
    print("${employee} employee----------------------Home--------");
    print("${employeeId} employeeId------------------Home------------");
    print(
        "${businessAddressId} businessAddressId-------------Home-----------------");
    print(
        "${businessChatCategoryId} businessChatCategoryId--------Home----------------------");
    print("${selectMessage} selectMessage-------------------Home-----------");
    socket.emitWithAck("createBusinessConversation", data: {
      "to": userId,
      "from": pref.userData?.id,
      "type": convType,
      "employee": employee,
      "employeeId": employeeId,
      "businessAddressId": businessAddressId,
      "businessChatCategoryId": businessChatCategoryId,
      "chatCategory": selectMessage,
    }, handler: (data) async {
      //Log.debug("MainProvider.createConversation: $data");

      data["senderId"] = pref.userData?.id;
      data["businessAddressId"] = businessAddressId;
      data["businessChatCategoryId"] = businessChatCategoryId;
      data["business"] = Business.fromJson(data["business"]);
      data["user"] = ChatUser.fromJson(data["user"]);
      if (data["employee"] != null) {
        // data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
        data["employee"] = (data["employeeData"] as List)
            .map((e) => ChatUser.fromJson(e))
            .toList();
      }

      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      // data["chatCategory"] = selectMessage;
      // inspect(data);
      // database.alterTable('conversations', "businessChatCatgoryId");
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.receiverId ?? ""]);
      print(selectMessage);
      print("7777777--------");

      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, userId, selectMessage!);
      // inspect(inbox);
      print("${inbox?.chatId} ----------inbox----------------------inbox");
      inbox = inbox?.copyWith(message: selectMessage);
      if (pref.isVerifyShow == false) {
        ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
      } else {
        if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          Navigator.of(context)
              .pushNamed(BusinessChatView.routeName, arguments: inbox);
        }
        }else{
          Navigator.of(context)
              .pushNamed(BusinessChatView.routeName, arguments: inbox);
        }
      }
      print('------------------->>>>>>>>ssssssssss-----${inbox?.chatCategory}');
    });
  }

  void workManager() {
    //Log.debug("locationManagerCalled");
    if (Platform.isAndroid) {
      Workmanager().registerPeriodicTask(
        "1",
        simplePeriodic1HourTask,
        frequency: const Duration(minutes: 15),
        constraints: Constraints(
          networkType: NetworkType.connected,
        ),
      );
    } else {
      //Log.debug("locationManagerCalled iOS");
      Workmanager().registerOneOffTask(
        iOSTask,
        iOSTask,
        initialDelay: const Duration(minutes: 15),
      );
    }
  }

  void showGetLocationDialog() {
    //Log.debug("LocationFetchDialog");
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
                    S.of(context).titleLocationGet,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).descLocationGet,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(22),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 36),
                      decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).btnOkay,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: context.textTheme.displayMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }

  // Future<void> initPlatformState() async {
  //   int status = await bf.BackgroundFetch.configure(
  //       bf.BackgroundFetchConfig(
  //           minimumFetchInterval: 15,
  //           stopOnTerminate: false,
  //           enableHeadless: true,
  //           requiresBatteryNotLow: false,
  //           requiresCharging: false,
  //           requiresStorageNotLow: false,
  //           requiresDeviceIdle: false,
  //           requiredNetworkType: bf.NetworkType.ANY), (String taskId) {
  //     //Log.debug("[BackgroundFetch] Event received $taskId");
  //     getLocationFromBG();
  //     backgroundFetchTaskSchedule();
  //   }, (String taskId) {
  //     //Log.debug("[BackgroundFetch] TASK TIMEOUT taskId: $taskId");
  //     backgroundFetchTaskSchedule();
  //   });
  //   //Log.debug('[BackgroundFetch] configure success: $status');
  //   backgroundFetchTaskSchedule();
  // }
  //
  // // background / work manager timing
  // // assign work manager function
  // void backgroundFetchTaskSchedule() {
  //   bf.BackgroundFetch.scheduleTask(
  //     bf.TaskConfig(
  //       taskId: 'com.transistorsoft.customtask',
  //       delay: 15 * 60 * 1000,
  //     ),
  //   );
  // }

  Future<void> getLocationFromBG() async {
    Placemark placeAddress = Placemark();
    if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        pref.isLogin /*&& !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
      if (locationPermission || locationAlwaysPermission) {
        Position position = await Geolocator.getCurrentPosition();
        var longitude = position.longitude;
        var latitude = position.latitude;
        var address = "";
        //Log.debug("PermissionGranted LAT_LNG: $latitude, $longitude");
        if (latitude != 0 && longitude != 0) {
          var placeMarksAddress =
              await placemarkFromCoordinates(latitude, longitude);
          if (placeMarksAddress.isNotEmpty) {
            placeAddress = placeMarksAddress[0];
            place = placeMarksAddress;
            address =
                "${placeMarksAddress.first.locality}, ${placeMarksAddress.first.administrativeArea}, ${placeMarksAddress.first.isoCountryCode}";
          }
          var locationInterval = LocationIntervalRequest(
            location: LocationInterval(
              latitude: latitude,
              longitude: longitude,
            ),
            address: address,
          );

          DateTime currentTime = DateTime.now();
          var lastLocalTime = pref.lastLocationTime.toDateTime();
          final difference = currentTime.difference(lastLocalTime!);
          //Log.debug("DifferenceTimeFromBGTask: $difference");
          //Log.debug("DifferenceTimeFromBGTask: ${DateTime.now()}");

          if (difference.inMinutes >= 30) {
            setCurrentTime();
            // background / work manager timing
            //Log.debug("CalledLocationIntervalAPIFromBackgroundFetch");
            /*var response = await Singletons.I<Dio>("DioIp").post("user/location/interval", data: locationInterval.toJson());
            //Log.debug("GetLocationResponseFromBackgroundFetch: ${response.data}");*/

            var response = await Singletons.I<Dio>("DioIp").post(
                "user/location/interval/ProximityAlert",
                data: locationInterval.toJson());
            //Log.debug(
            // "GetLocationResponseFromBackgroundFetch: ${response.data}");
            setCurrentTime();
          }
        }
      }
    }
  }

  Future<void> checkLocationDifference() async {
    if (locationAlwaysPermission || locationPermission) {
      DateTime currentTime = DateTime.now();
      var lastLocalTime = pref.lastLocationTime.toDateTime();
      final difference = currentTime.difference(lastLocalTime ?? currentTime);
      //Log.debug("DifferenceTime: $difference");
      //Log.debug("DifferenceTime: ${DateTime.now()}");
      if (!(pref.userData?.permissions?.location.notShared ?? false) &&
          pref.isForeground &&
          pref.isLogin /*&& !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
        Position position = await Geolocator.getCurrentPosition();
        var longitude = position.longitude;
        var latitude = position.latitude;
        saveGeoTag();
        if (difference.inMinutes >= 30) {
          setCurrentTime();
          // foreground checking and sending location to server
          //Log.debug("CalledLocationIntervalAPIFromLocalTimer");
          locationInterval(latitude: latitude, longitude: longitude);
        }
      }
    }
  }

  void setCurrentTime() {
    pref.lastLocationTime = DateTime.now().toString();
  }

  void setGoogleSearch({
    required bool isFromReset,
    double? latitude,
    double? longitude,
    bool isFromView = false,
  }) {
    if (isFromReset) {
      isNoDataFound = false;
      googleSearchLatitude = 0;
      googleSearchLongitude = 0;
    } else {
      isNoDataFound = true;
      googleSearchLatitude = latitude ?? 0;
      googleSearchLongitude = longitude ?? 0;
    }

    if (isFromView) {
      notifyListeners();
    }
  }

  void myContacts() {
    Navigator.of(context).pushNamed(MyContactView.routeName);
  }

  void trackTraceView() {
    Navigator.of(context).pushNamed(TrackHistoryView.routeName,
        arguments: TrackArgument(type: 'track-history'));
  }

  Future<void> onTapNotification() async {
    var result = await Navigator.of(context)
            .pushNamed(NotificationView.routeName, arguments: notificationCount)
        as String?;

    if (result!.contains("other")) {
      //Log.debug("result onTapNotification :$result");
      var count = result.replaceAll("other", "");
      //Log.debug("result onTapNotification :$count");
      notificationCount = count.toInt();
      notifyListeners();
    } else if (result.contains("all")) {
      notificationCount = 0;
      notifyListeners();
    }
  }

  Future<void> updatePushToken() async {
    pref.pushToken = await Singletons.I<FirebaseUtils>().getToken() ?? "";
    processData(_authRepository.updatePushToken(pushToken: pref.pushToken),
        onSuccess: (data) {});
  }

  void showUserNameDialog() {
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
                    "display name",
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text.rich(
                    TextSpan(style: context.textTheme.labelLarge, children: [
                      const TextSpan(text: "your display name will be"),
                      const TextSpan(text: "  "),
                      TextSpan(
                          text:
                              "${pref.userData?.fullName ?? pref.userData?.displayName ?? pref.userData?.userName}",
                          style: context.textTheme.displayMedium?.copyWith(
                              color: context.colorScheme.onSecondary),
                          recognizer: TapGestureRecognizer()),
                      const TextSpan(text: "  "),
                      const TextSpan(
                          text: "if you want to change go to profile."),
                    ]),
                  ),
                  const Gap(18),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.surfaceVariant,
                          ),
                          onPressed: () {
                            pref.isAppleLoginFirst = false;
                            Navigator.of(context).pop();
                          },
                          child: Text(S.of(context).skip),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            pref.isAppleLoginFirst = false;
                            Navigator.of(context).pushReplacementNamed(
                                RegisterStepTwoView.routeName);
                          },
                          child: const Text("change"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  Place getConvertedHomeList(LocationBothData peopleData) {
    //Log.debug(
    //  "getConvertedHomeList :::${peopleData.openCloseBusiness?.openTime}");

    return Place(
        id: 1,
        userId: peopleData.id,
        userName: peopleData.name,
        name: peopleData.fullName ?? peopleData.name,
        friendStatus: peopleData.status,
        latLng: LatLng(peopleData.location.coordinates.last,
            peopleData.location.coordinates.first),
        distance: peopleData.distance,
        trustLevel: peopleData.trustLevel,
        chatPermission: peopleData.chatPermission ?? ChatPermission(),
        visibility: peopleData.visibility ?? VisibilityPermission(),
        locationPermission: peopleData.locationPermission ?? LocPermission(),
        eventDescription: peopleData.eventDescription,
        eventImage: peopleData.eventImage,
        eventId: peopleData.eventId,
        eventName: peopleData.eventName,
        designation: peopleData.employees?.designation,
        businessAddressId: peopleData.businessAddressId,
        businessUserId: peopleData.businessUserId,
        businessName: peopleData.employees?.businessName,
        address: peopleData.address,
        members: peopleData.members,
        image: peopleData.image,
        admins: peopleData.admins,
        colorCode: peopleData.colorCode,
        createdBy: peopleData.createdBy,
        description: peopleData.description,
        email: peopleData.email,
        employees: peopleData.employees,
        eventDate: peopleData.eventDate,
        eventDuration: peopleData.eventDuration,
        eventIsCancel: peopleData.eventIsCancel,
        eventIsDelete: peopleData.eventIsDelete,
        eventNoOfGuest: peopleData.eventNoOfGuest,
        eventTime: peopleData.eventTime,
        eventVideo: peopleData.eventVideo,
        eventVisibility: peopleData.eventVisibility,
        grpLocation: peopleData.location,
        isBusiness: peopleData.isBusiness,
        isEmployee: peopleData.isEmployee,
        isEvent: peopleData.isEvent,
        isGoogle: peopleData.isGoogle,
        isGroup: peopleData.isGroup,
        isLinked: peopleData.status == 3,
        locationName: peopleData.address,
        mobile: peopleData.mobile,
        online: peopleData.online,
        private: peopleData.private ?? false,
        selfAsContact: peopleData.selfAsContact,
        website: peopleData.website,
        chatId: peopleData.chatId,
        userStatus: peopleData.userStatus ?? "",
        businessBio: peopleData.businessBio,
        invitedStatus: peopleData.invitedStatus,
        interestedUserCount: peopleData.interestedUserCount,
        rsvpUserCount: peopleData.rsvpUserCount,
        invitedUserId: peopleData.invitedUserId ?? "",
        startDateTime: peopleData.startDateTime,
        endDateTime: peopleData.endDateTime,
        eventDates: peopleData.eventDates,
        rsvpDate: peopleData.rsvpDate,
        openCloseBusiness: peopleData.openCloseBusiness,
        businessIsApprove: peopleData.businessIsApprove);
  }

  Color? getCardColor(LocationBothData peopleData) {
    if (peopleData.isBusiness) {
      return AppColor.pinSky.withOpacity(0.2);
    } else if (peopleData.isGroup) {
      return AppColor.navyBlue.withOpacity(0.3);
    } else if (peopleData.isGoogle) {
      return AppColor.green.shade200;
    } else if (peopleData.isEmployee) {
      return AppColor.sky.withOpacity(0.2);
    } else if (peopleData.isEvent) {
      return fromHex(peopleData.colorCode ?? "").withOpacity(0.5);
    } else {
      return AppColor.white;
    }
  }

  Color? getCardColorForMap(Place peopleData) {
    if (peopleData.isBusiness) {
      return AppColor.pinSky.withOpacity(0.2);
    } else if (peopleData.isGroup) {
      return AppColor.navyBlue.withOpacity(0.3);
    } else if (peopleData.isGoogle) {
      return AppColor.green.shade200;
    } else if (peopleData.isEmployee) {
      return AppColor.sky.withOpacity(0.2);
    } else if (peopleData.isEvent) {
      return fromHex(peopleData.colorCode ?? "");
    } else {
      return AppColor.white;
    }
  }

  Color? getIconBGColor(Place eventDetail) {
    if (eventDetail.isBusiness) {
      return context.colorScheme.primary.withOpacity(0.18);
    } else if (eventDetail.isGroup) {
      return AppColor.navyBlue;
    } else if (eventDetail.isGoogle) {
      return AppColor.colorGreen;
    } else if (eventDetail.isEmployee) {
      return null;
    } else if (eventDetail.isEvent) {
      return fromHex(eventDetail.colorCode ?? "").withOpacity(0.18);
    } else {
      return null;
    }
  }

  Color? getIconColor(Place eventDetail) {
    if (eventDetail.isBusiness) {
      return null;
    } else if (eventDetail.isGroup) {
      return AppColor.pinSky;
    } else if (eventDetail.isGoogle) {
      return AppColor.colorDarkGreen.withOpacity(0.7);
    } else if (eventDetail.isEmployee) {
      return null;
    } else if (eventDetail.isEvent) {
      return fromHex(eventDetail.colorCode ?? "");
    } else {
      return null;
    }
  }

  void interestedOrRsvpEvent(Place eventDetail, {required int status}) {
    if (isRsvpDateCheck(rsvpDate: eventDetail.rsvpDate) &&
        status == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("rsvp date is over for this event")),
      );
      return;
    }

    Map<String, dynamic> map = {};
    map["eventId"] = eventDetail.eventId;
    map["status"] = status;

    processData(
      _eventListRepository.eventJoin(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventDetail.eventId ?? "", status: status);
        /*var eventIndex = eventList.indexWhere((element) => element.eId == eventDetail.eventId);
        if (eventIndex != -1) {
          eventList[eventIndex] = eventList[eventIndex].copyWith(invitedStatus: status);
          if (status == EventActionStatus.youRsvpMemberForEvent.value) {
            eventList[eventIndex] = eventList[eventIndex].copyWith(rsvpUserCount: eventList[eventIndex].rsvpUserCount + 1);
          } else if (status == EventActionStatus.youInterestedForEvent.value) {
            eventList[eventIndex] = eventList[eventIndex].copyWith(interestedUserCount: eventList[eventIndex].interestedUserCount + 1);
          }
        }
        setEventData(eventList);
        notifyListeners();*/
      },
    );
  }

  void manageInterestedToRsvpStatus(String eventId,
      {required int status, bool isFromInterestedToRsvp = false}) {
    var allIndex = eventList.indexWhere((element) => element.eId == eventId);
    if (allIndex != -1) {
      eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[allIndex] = eventList[allIndex].copyWith(
          rsvpUserCount: eventList[allIndex].rsvpUserCount + 1,
          interestedUserCount: isFromInterestedToRsvp
              ? eventList[allIndex].interestedUserCount - 1
              : eventList[allIndex].interestedUserCount,
        );
      } else if (status == EventActionStatus.youInterestedForEvent.value) {
        eventList[allIndex] = eventList[allIndex].copyWith(
            interestedUserCount: eventList[allIndex].interestedUserCount + 1);
      }
    }
    locationBothDataList.clear();
    locationItems.clear();
    setEventData(eventList, isFromUpdate: true);
    joinGrpChat(eventId);
    notifyListeners();
  }

  void interestedToRsvp(Place eventDetail, {required int status}) {
    if (isRsvpDateCheck(rsvpDate: eventDetail.rsvpDate) &&
        status == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("rsvp date is over for this event")),
      );
      return;
    }

    Map<String, dynamic> map = {};
    map["eventId"] = eventDetail.eventId ?? "";
    map["status"] = status;

    processData(
      _eventListRepository.interestedToRsvp(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventDetail.eventId ?? "",
            status: status, isFromInterestedToRsvp: true);
      },
    );
  }

  rejectDialog(Place eventDetail, {required int status}) {
    showDialog(
        context: context,
        builder: (context) {
          return Form(
            key: formKey,
            child: Dialog(
              insetPadding: const EdgeInsets.only(
                left: 24,
                right: 24,
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 31,
                  bottom: 26,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).reason,
                      style: context.textTheme.headlineLarge?.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const Gap(20),
                    TextFormField(
                      controller: reasonController,
                      /*validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "enter the reason";
                        }
                        return null;
                      },*/
                      decoration: InputDecoration(
                        hintText: S.of(context).writeReason,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          decoration: TextDecoration.none,
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const Gap(31),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.lightCard,
                              elevation: 0,
                            ),
                            child: FittedBox(
                              child: Text(
                                S.of(context).cancel,
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              rejectEvent(eventDetail, status: status);
                            },
                            child: FittedBox(
                              fit: BoxFit.fill,
                              child: Text(
                                S.of(context).decline,
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  void rejectEvent(Place eventDetail, {required int status}) {
    if (formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      processData<MessageResponse>(
          _eventListRepository.acceptAndRejectEventRequest(
              id: eventDetail.invitedUserId,
              acceptAndRejectRequest: AcceptAndRejectRequest(
                  status: 2, rejectReason: reasonController.text.trim())),
          onSuccess: (data) {
        manageAcceptRejectStatus(eventDetail.invitedUserId, 2);
      });
    }
    reasonController.clear();
  }

  void manageAcceptRejectStatus(String invitedUserId, int status) {
    /*var index = locationBothDataList.indexWhere((element) => element.invitedUserId == invitedUserId);
    if (index != -1) {
      locationBothDataList[index] = locationBothDataList[index].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        locationBothDataList[index] = locationBothDataList[index].copyWith(rsvpUserCount: locationBothDataList[index].rsvpUserCount + 1);
      }
    }*/

    var eventIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (eventIndex != -1) {
      eventList[eventIndex] =
          eventList[eventIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[eventIndex] = eventList[eventIndex]
            .copyWith(rsvpUserCount: eventList[eventIndex].rsvpUserCount + 1);
      }
    }
    locationBothDataList.clear();
    locationItems.clear();
    setEventData(eventList, isFromUpdate: true);
    notifyListeners();

    /*var placeIndex = locationItems.indexWhere((element) => element.invitedUserId == invitedUserId);
    if (placeIndex != -1) {
      locationItems[placeIndex] = locationItems[placeIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        locationItems[placeIndex] = locationItems[placeIndex].copyWith(rsvpUserCount: locationItems[placeIndex].rsvpUserCount + 1);
      }
      //manager.setItems(locationItems);
      notifyListeners();
    }*/
  }

  void acceptEventRequest(Place eventDetail, {required int status}) {
    if (isRsvpDateCheck(rsvpDate: eventDetail.rsvpDate) &&
        status == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("rsvp date is over for this event")),
      );
      return;
    }

    processData<MessageResponse>(
        _eventListRepository.acceptAndRejectEventRequest(
            id: eventDetail.invitedUserId,
            acceptAndRejectRequest: AcceptAndRejectRequest(status: status)),
        onSuccess: (data) {
      //Log.debug("accept : $data");
      joinGrpChat(eventDetail.eventId ?? "");
      manageAcceptRejectStatus(eventDetail.invitedUserId, status);
    });
  }

  String getImagePlaceHolder(Place placeData) {
    //Log.debug(
    // "GetPlaceData: Business: ${placeData.isBusiness}, Event: ${placeData.isEvent}");
    if (placeData.isEvent) {
      return AppImages.eventPngPlaceholder;
    } else if (placeData.isBusiness || placeData.isGoogle) {
      return AppImages.businessPngPlaceholder;
    } else {
      return AppImages.userPlaceHolderPinImage;
    }
  }

  Future<void> getCircleRadius() async {
    //  Log.success("Circle radius is $circleRadius");
    circleRadius = (await googleMapController?.getZoomLevel() ?? 0.0);
    notifyListeners();
  }

  Future<void> setCurrentMarker() async {
    currentMarker = Marker(
      markerId: const MarkerId("currentLocation"),
      position: LatLng(appOpenLatitude, appOpenLongitude),
      flat: false,
      consumeTapEvents: true,
      draggable: true,
      visible: true,
      icon: await getMarkerIcon(),
    );

    notifyListeners();
  }

  Future<BitmapDescriptor> getMarkerIcon() async {
    final ByteData bytes = await rootBundle.load(AppImages.currentLocationIcon);
    final Uint8List list = bytes.buffer.asUint8List();
    return BitmapDescriptor.fromBytes(list);
    // return BitmapDescriptor.defaultMarker;
  }

  void getEventDetails(String eventId) async {
    await processData<EventModel>(
        _eventListRepository.eventDetails(id: eventId), onSuccess: (data) {
      //Log.debug("EventDetailsData: ${data.toJson()}");
      openEditEventView(data);
    });
  }

  void openEditEventView(EventModel eventDetail) {
    Navigator.of(context).pushNamed(
      CreateEventView.routeName,
      arguments: eventDetail,
    );
  }

  void joinGrpChat(String eventId) {
    // handleLoader(true);
    joinGroupConversation(
        eventId: eventId,
        onSuccess: (inboxData) {
          /*handleLoader(false);
      Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inboxData);*/
        });
  }
}

class CategoryData {
  final String name;
  final String image;
  bool isSelected;

  CategoryData({
    required this.name,
    required this.image,
    this.isSelected = false,
  });

  CategoryData copyWith({
    String? name,
    String? image,
    bool? isSelected,
  }) {
    return CategoryData(
      name: name ?? this.name,
      image: image ?? this.image,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class Place with cm.ClusterItem {
  final int id;
  final String userId;
  final String name;
  final String userName;
  final String? userStatus;
  final String invitedUserId;
  final String? businessBio;
  final LatLng latLng;
  final num distance;
  final double trustLevel;
  String? image;
  String? businessName;
  String? businessUserId;
  String? businessAddressId;
  String? locationName;
  String? designation;
  String? mobile;
  String? email;
  String? website;
  String? address;
  bool isBusiness;
  bool isGoogle;
  bool selfAsContact;
  bool isLinked;
  bool online;
  bool isEmployee;
  int friendStatus;
  LocationsEmployees? employees;
  ChatPermission chatPermission;
  VisibilityPermission visibility;
  LocPermission locationPermission;
  DesignationData? designationPermission;
  String? description;
  bool private;
  List<String>? members;
  List<String>? admins;
  CreatedBy? createdBy;
  bool isGroup;
  bool isEvent;
  LocationData? grpLocation;
  final String chatId;
  final String? eventName;
  final String? eventImage;
  final VideoResponse? eventVideo;
  final String? eventDescription;
  final String? eventDate;
  final String? eventTime;
  final String? colorCode;
  final String? eventId;
  final String startDateTime;
  final String endDateTime;
  final List<EventDateTimeData> eventDates;
  int eventDuration;
  int eventNoOfGuest;
  int eventVisibility;
  int eventIsCancel;
  int eventIsDelete;
  int invitedStatus;
  int interestedUserCount;
  int rsvpUserCount;
  int status;
  String rsvpDate;
  OpenCloseBusiness? openCloseBusiness;
  int? businessIsApprove;

  Place({
    required this.id,
    required this.userId,
    required this.userName,
    this.userStatus,
    this.businessBio,
    this.invitedUserId = "",
    this.startDateTime = "",
    this.endDateTime = "",
    this.eventDates = const [],
    required this.name,
    required this.friendStatus,
    required this.latLng,
    this.designationPermission,
    this.businessUserId,
    this.businessAddressId,
    this.image,
    this.businessName,
    this.locationName,
    this.designation,
    this.mobile,
    this.email,
    this.website,
    this.address,
    this.employees,
    this.description,
    this.private = false,
    this.members,
    this.admins,
    this.createdBy,
    this.isGroup = false,
    this.isEvent = false,
    this.grpLocation,
    this.chatId = "",
    required this.distance,
    required this.trustLevel,
    this.isBusiness = false,
    this.isGoogle = false,
    this.selfAsContact = false,
    this.isLinked = false,
    this.online = false,
    this.isEmployee = false,
    required this.chatPermission,
    required this.visibility,
    required this.locationPermission,
    this.eventName,
    this.eventImage,
    this.eventVideo,
    this.eventDescription,
    this.eventDate,
    this.eventTime,
    this.eventDuration = 3,
    this.eventNoOfGuest = 0,
    this.eventVisibility = 0,
    this.eventIsCancel = 0,
    this.eventIsDelete = 0,
    this.invitedStatus = -1,
    this.interestedUserCount = 0,
    this.rsvpUserCount = 0,
    this.status = 0,
    this.colorCode,
    this.eventId,
    this.rsvpDate = "",
    this.openCloseBusiness,
    this.businessIsApprove,
  });

  @override
  LatLng get location => latLng;

  Place copyWith({
    int? id,
    String? userId,
    String? businessUserId,
    String? businessAddressId,
    String? name,
    String? userName,
    String? userStatus,
    LatLng? latLng,
    double? distance,
    double? trustLevel,
    String? image,
    String? businessName,
    String? locationName,
    String? designation,
    String? mobile,
    String? email,
    String? website,
    String? address,
    bool? isBusiness,
    bool? isGoogle,
    bool? isEvent,
    bool? selfAsContact,
    bool? isLinked,
    bool? online,
    bool? isEmployee,
    int? friendStatus,
    int? invitedStatus,
    int? interestedUserCount,
    int? rsvpUserCount,
    LocationsEmployees? employees,
    ChatPermission? chatPermission,
    VisibilityPermission? visibility,
    LocPermission? locationPermission,
    DesignationData? designationPermission,
    OpenCloseBusiness? openCloseBusiness,
    int? businessIsApprove,
  }) {
    return Place(
      id: id ?? this.id,
      friendStatus: friendStatus ?? this.friendStatus,
      invitedStatus: invitedStatus ?? this.invitedStatus,
      interestedUserCount: interestedUserCount ?? this.interestedUserCount,
      rsvpUserCount: rsvpUserCount ?? this.rsvpUserCount,
      userId: userId ?? this.userId,
      businessUserId: businessUserId ?? this.businessUserId,
      businessAddressId: businessAddressId ?? this.businessAddressId,
      name: name ?? this.name,
      userName: userName ?? this.userName,
      userStatus: userStatus ?? this.userStatus,
      latLng: latLng ?? this.latLng,
      distance: distance ?? this.distance,
      trustLevel: trustLevel ?? this.trustLevel,
      image: image ?? this.image,
      businessName: businessName ?? this.businessName,
      locationName: locationName ?? this.locationName,
      designation: designation ?? this.designation,
      mobile: mobile ?? this.mobile,
      email: email ?? this.email,
      website: website ?? this.website,
      address: address ?? this.address,
      isBusiness: isBusiness ?? this.isBusiness,
      isGoogle: isGoogle ?? this.isGoogle,
      isEvent: isEvent ?? this.isEvent,
      selfAsContact: selfAsContact ?? this.selfAsContact,
      isLinked: isLinked ?? this.isLinked,
      online: online ?? this.online,
      isEmployee: isEmployee ?? this.isEmployee,
      employees: employees ?? this.employees,
      chatPermission: chatPermission ?? this.chatPermission,
      visibility: visibility ?? this.visibility,
      locationPermission: locationPermission ?? this.locationPermission,
      openCloseBusiness: openCloseBusiness ?? this.openCloseBusiness,
      designationPermission:
          designationPermission ?? this.designationPermission,
      businessIsApprove: businessIsApprove ?? this.businessIsApprove,
    );
  }
}
