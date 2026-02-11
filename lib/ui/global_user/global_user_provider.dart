part of 'global_user_view.dart';

class GlobalUserProvider extends BaseProvider {
  List<GlobalUser> listGlobalUser = [];
  List<GlobalUser> listSearchGlobalUser = [];
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  TextEditingController searchController = TextEditingController();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  double latitude = 0.00;
  double longitude = 0.00;
  bool locationPermission = false;
  bool locationAlwaysPermission = false;

  GlobalUserProvider(super.context) {
    // getGlobalUser();
    getLocation();
  }

  /*Future<void> getGlobalUser() async {
    Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;
  }*/
  void getLocation() async {
    var isPermissionGranted =
    await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context)
                .checkPermission(showDeniedDialog: true);
         //   Log.debug("PermissionGranted $locationPermission");
            checkAlwaysLocationPermission();
          } else {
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
     // Log.debug("PermissionGranted");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;
     // Log.debug("PermissionGranted LAT_LNG: $latitude, $longitude,");
      notifyListeners();
    } else {
      // Lat: -26.204444,
      // Long:  28.045556
      latitude = -26.204444;
      longitude = 28.045556;
      notifyListeners();
    }

  //  Log.debug("PermissionGrantedLAT_LNG231: $latitude, $longitude");

    LocationInterval locationInterval1 =
    LocationInterval(longitude: longitude, latitude: latitude);
    pref.currentLocation = locationInterval1;
    pref.globalSearchLocation = locationInterval1;
   // Log.debug(
       // "PermissionGrantedLAT_LNG231123: ${pref.globalSearchLocation?.longitude}, ${pref.globalSearchLocation?.latitude}");
  }

  Future<void> searchGlobalUser(String name) async {
    print("I am in the search global user functionssssssssssssssssssssssssssssssssssssssssssssss");
    if (searchController.text.isNotEmpty) {
      return await processData<List<GlobalUser>>(
          _userRepository.searchGlobalUser(skipId: pref.userData?.id ?? "", name: name.trim().toLowerCase(), lat: latitude, long: longitude),
          onSuccess: (data) {

            print("${data},hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh=================================================");
        listSearchGlobalUser.clear();
        for (var element in data) {
          if (!(element.locationPermission?.notShared ?? false)) {
            listSearchGlobalUser.add(element);
          }
        }

        if(listSearchGlobalUser.isEmpty){
          commonSnackBar(S.of(context).noUserFoundOrTheirLocationSharingIsNotEnabled);
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text(S.of(context).noUserFoundOrTheirLocationSharingIsNotEnabled),padding: const EdgeInsetsDirectional.all(8),),
          // );
        }
        // listSearchGlobalUser.addAll(data);
        notifyListeners();
      });
    }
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

  void userLink(int index) {
    // var peopleData = locationUserDataList[index];
    if (pref.isLogin) {
      var peopleData = listSearchGlobalUser[index];
      if (peopleData.status == 0 || peopleData.status == 4) {
        processData(
          _linkListRepository.linkedUser(userId: peopleData.userId ?? ""),
          onSuccess: (data) {
            listSearchGlobalUser[index].status = 1;
            listSearchGlobalUser[index].status = 1;
            notifyListeners();
          },
        );
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  getChatButtonForList(GlobalUser peopleData) {
    if ((peopleData.chatPermission?.contact ?? false)) {
      return GestureDetector(
        onTap: () {
          onTapOpenChat(peopleData.userId ?? "");
        },
        child: Container(
          margin: const EdgeInsetsDirectional.only(top: 26),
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
    } else if ((peopleData.chatPermission?.public ?? false) && peopleData.distance <= 1) {
      return GestureDetector(
        onTap: () {
          onTapOpenChat(peopleData.userId ?? "");
        },
        child: Container(
          margin: const EdgeInsetsDirectional.only(top: 26),
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: context.colorScheme.primary.withOpacity(0.18),
            borderRadius: const BorderRadius.all(
              Radius.circular(8),
            ),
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

  void openUserBusinessView(userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(
          userId: userId,
          isBusiness: false,
        ));
  }

  void onTapChangeUser(String value) {
    if (searchController.text.isEmpty) {
      listSearchGlobalUser.clear();
      listGlobalUser.clear();
      notifyListeners();
    }
  }

  Future<void> onTapOpenChat(String id) async {
    Log.success("Chat Id ::- $id");

    var hasConversation = await database.getConversation(pref.userData?.id, id, 1).getSingleOrNull();

    if (hasConversation == null) {
      socket.emitWithAck("createConversation", data: {"to": id, "from": pref.userData?.id, "type": 1}, handler: (data) async {
       // print("MainProvider.createConversation: $data");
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

        var inbox = await database.getInboxData(pref.userData!.id!, id);

        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getInboxData(pref.userData!.id!, id);

      Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
    }
  }

  void openNavigateView({required LatLng source, required LatLng destination}) {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
          source: source,
          destination: destination,
        ),
      );
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      // );
    }
  }

  /*String getKmAway(double distance) {
    if ((pref.userData?.permissions?.location.notShared ?? false)) {
      return S.of(context).noLocationAvailable;
    } else {
      return S.of(context).textKmAway((distance / 1000).round());
    }
  }*/

  String getKmAway(GlobalUser peopleData) {
    if ((pref.userData?.permissions?.location.notShared ?? false)) {
      return S.of(context).noLocationAvailable;
    } else {
      if ((peopleData.location?.coordinates ?? []).isNotEmpty) {
        double distance = calculateDistance(
          latitude,
          longitude,
          peopleData.location?.coordinates.last,
          peopleData.location?.coordinates.first,
        );
        return S.of(context).textKmAway((distance).round());
      } else {
        return S.of(context).noLocationAvailable;
      }
      // return S.of(context).textKmAway((peopleData.distance / (peopleData.isGoogle ? 1000 : 1)).round());
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  String getKmAwayOnMap(GlobalUser peopleData) {
    if ((pref.userData?.permissions?.location.notShared ?? false) ||
        !locationPermission) {
      return S.of(context).noLocationAvailable;
    } else {
      if (peopleData.location?.coordinates.first != 0 && peopleData.location?.coordinates.last != 0) {
        double distance = calculateDistance(
          latitude,
          longitude,
          peopleData.location?.coordinates.last,
          peopleData.location?.coordinates.first,
        );

        return S.of(context).textKmAway((distance).round());
      } else {
        return S.of(context).noLocationAvailable;
      }
      // return S.of(context).textKmAway((peopleData.distance / (peopleData.isGoogle ? 1000 : 1)).round());
    }
  }
}
