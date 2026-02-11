part of 'event_history_view.dart';

class EventHistoryProvider extends BaseProvider {
  List<EventModel> eventUpcomingList = [];
  List<EventModel> eventUpcomingSearchList = [];
  List<EventModel> eventPostedList = [];
  List<EventModel> eventPostedSearchList = [];
  List<String> date = [];
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  TextEditingController reasonController = TextEditingController();
  TextEditingController allSearchController = TextEditingController();
  TextEditingController upcomingSearchController = TextEditingController();
  TextEditingController postedSearchController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  TabController? tabController;
  int selectedTabIndex = 0;
  int allPageNumber = 1;
  bool isAllReachEnd = false;
  bool isAllRandomStart = false;
  bool isAllRandomLoading = false;
  bool isAllEventNoFound = false;
  bool isAllEventLoading = false;
  final List<StreamSubscription> _listStreamSubscription = [];
  bool isFromProfile = true;
  bool isDateFilterApply = false;
  int notificationCount = 0;
  double latitude = -26.204444;
  double longitude = 28.045556;
  List<AllEventData> eventList = [];
  bool locationPermission = false;
  bool locationAlwaysPermission = false;
  bool showOnlyMyUpcomingEvent = false;
  bool showOnlyMyPostedEvent = false;
  List<String> filterDate = [];
  var startDate = "";
  var endDate = "";
  late ScrollController allScrollController;
  late ScrollController upcomingScrollController;
  var allRefreshKey = GlobalKey<RefreshIndicatorState>();
  var upComingRefreshKey = GlobalKey<RefreshIndicatorState>();
  var completedRefreshKey = GlobalKey<RefreshIndicatorState>();

  EventHistoryProvider(super.context, {required this.isFromProfile}) {
    getUpComingList(showLoading: true);
    getPostedList();
    unReadNotificationCount();
    getLocation();
    _listStreamSubscription.addAll([
      eventBus.listen(onEvent),
    ]);
    allScrollController = ScrollController()
      ..addListener(allScrollControllerListener);
    upcomingScrollController = ScrollController()
      ..addListener(upcomingScrollControllerListener);
  }

  Future<void> allScrollControllerListener() async {
    if ((allScrollController.position.pixels ==
        allScrollController.position.maxScrollExtent)) {
      Log.debug(
          "GetLastPositionFromScroll: ${allScrollController.position.pixels} == ${allScrollController.position.maxScrollExtent}");
      getEventRefreshData();
    }
  }

  getEventRefreshData() {
    if (!isAllReachEnd) {
      var lastId = eventList.last.eId ?? '';

      print("all lastId rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr::$lastId");

      var index = eventList.indexWhere((element) => element.eId == lastId);
      if (index != -1) {
        eventList[index] = eventList[index].copyWith(isLoading: true);
        notifyListeners();
      }
      if (isAllRandomStart) {
        if (!isAllRandomLoading) {
          print(
              "all  isAllRandomLoadingisAllRandomLoading::$isAllRandomLoading");
          getRandomEventAllList(showLoading: false, lastId: lastId);
        }
      } else {
        if (!isAllEventLoading) {
          print(
              "elseeeeeeeeeeeee  isAllRandomLoadingisAllRandomLoading::$isAllRandomLoading");
          getEventList(showLoading: false, lastId: lastId);
        }
      }
    }
  }

  Future<void> upcomingScrollControllerListener() async {
    if ((upcomingScrollController.position.pixels ==
        upcomingScrollController.position.maxScrollExtent)) {
      print(
          "GetLastPositionFromUpcomingScrolggggggggggggggggggggggl: ${upcomingScrollController.position.pixels} == ${upcomingScrollController.position.maxScrollExtent}");

      var lastId = eventUpcomingSearchList.last.eId ?? '';
      var index = eventUpcomingSearchList
          .indexWhere((element) => element.eId == lastId);
      if (index != -1) {
        eventUpcomingSearchList[index] =
            eventUpcomingSearchList[index].copyWith(isLoading: true);
        notifyListeners();
      }
      getUpComingList(showLoading: false, lastId: lastId);
    }
  }

  Future<void> onAllRefresh(
      {bool showLoader = true, bool isRefreshShow = true}) async {
    if (isRefreshShow) {
      allRefreshKey.currentState?.show(atTop: false);
    }

    allPageNumber = 1;
    isAllReachEnd = false;
    isAllRandomStart = false;
    isAllRandomLoading = false;
    var index = eventList.indexWhere((element) => element.isLast);
    if (index != -1) {
      eventList.removeAt(index);
    }
    return await getEventList(
        showLoading: showLoader, isRefreshShow: isRefreshShow);
  }

  Future<void> onCompletedEventRefresh({bool showLoader = true}) async {
    allRefreshKey.currentState?.show(atTop: false);
    return await getPostedList(showLoader: showLoader);
  }

  Future<void> onUpcomingRefresh({bool showLoader = true}) async {
    upComingRefreshKey.currentState?.show(atTop: false);
    return await getUpComingList(showLoading: showLoader);
  }

  void onEvent(BusEvent event) {
    Log.debug("eventFire");
    Log.debug("event tag = ${event.tag}");
    switch (event.tag) {
      case AppConstants.updateEvent:
        eventUpcomingList.clear();
        eventUpcomingSearchList.clear();
        date.clear();
        getUpComingList(showLoading: false);
        getEventList(showLoading: false);
        break;
      case "notificationCountUpdating":
        unReadNotificationCount();
        break;
    }
  }

  initTab(TickerProvider tickerProvider) {
    tabController = TabController(length: 3, vsync: tickerProvider);
    tabController?.addListener(() {
      selectedTabIndex = tabController!.index;
      notifyListeners();
    });
  }

  getUpComingList({bool showLoading = true, String lastId = ""}) async {
    print(
        "i am in getupcomingbbbbbbbbbbbbbbbbbbbbbbbbbbb----------------------------------------------------------------------------------------------");
    try {
      return await processData<List<EventModel>>(
          _eventListRepository.getUpcomingAndPostedEventList(
              status: "upcoming"),
          showLoading: showLoading, onSuccess: (data) {
//inspect(data);
        upcomingSearchController.text = "";
        var index = eventUpcomingSearchList
            .indexWhere((element) => element.eId == lastId);
        if (index != -1) {
          eventUpcomingSearchList[index] =
              eventUpcomingSearchList[index].copyWith(isLoading: false);
        }
        if (lastId.isEmpty) {
          eventUpcomingList = List<EventModel>.from(data);
        } else {
          //eventUpcomingList.addAll(data);
        }
        eventUpcomingSearchList = List<EventModel>.from(eventUpcomingList);
        notifyListeners();
      });
    } catch (e) {
      print("Error Are ::- ${e.toString()}");
    }
  }

  getPostedList({bool showLoader = true}) async {
    return await processData<List<EventModel>>(
        _eventListRepository.getUpcomingAndPostedEventList(status: "posted"),
        onSuccess: (data) {
      /*eventPostedList.addAll(data);
      eventPostedSearchList.addAll(data);*/
      eventPostedList = List<EventModel>.from(data);
      eventPostedSearchList = List<EventModel>.from(eventPostedList);

      Log.success("Post Length are ::- ${data.length}");
      notifyListeners();
    }, showLoading: showLoader);
  }

  void onTapEvent(
      {required String id, required EventType eventType, required int index}) {
    Navigator.of(context)
        .pushNamed(
      EventDetailView.routeName,
      arguments: EventArgument(id: id, type: eventType),
    )
        .then((value) {
      Log.debug("value = $value");
      if (value != null) {
        eventUpcomingSearchList[index].isCancle = 1;
        var eventIndex =
            eventUpcomingList.indexWhere((element) => element.eId == id);
        if (eventIndex != -1) {
          eventUpcomingList[index].isCancle = 1;
        }
        notifyListeners();
      }
    });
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

  Future<void> onCreateEvent() async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          navigateCreateEvent();
        }
      } else {
        navigateCreateEvent();
      }
    }
  }

  void navigateCreateEvent() {
    Navigator.of(context).pushNamed(
      CreateEventView.routeName,
    );
  }

  void onCancel(EventModel? eventId, int index) {
    showDialog(
      context: context,
      builder: (_) => CancelDialog(
        formKey: formKey,
        reasonController: reasonController,
        onCancelPress: () => onTapDelete(eventId, index),
      ),
    );
  }

  onTapDelete(EventModel? eventId, int index) async {
    Log.debug("eventId= ${eventId?.time}");
    if (formKey.currentState!.validate()) {
      await processData(
          _eventListRepository.cancelEvent(
            id: eventId?.eId ?? "",
            cancelReasonRequest: CancelReasonRequest(
                reason: reasonController.text.trim(), isCancle: 1),
          ), onSuccess: (data) {
        Log.success("Argument are ::- ${eventId?.eId ?? ""}");
        Navigator.of(context)
            .popAndPushNamed(
          EventCreateCancelView.routeName,
          arguments: SuccessArgument(
            date: DateFormat('dd MMM yyyy')
                .format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                    .parse(eventId?.eventDate ?? ""))
                .toString(),
            time: DateFormat('h:mm a')
                .format(DateFormat("HH:mm:ss").parse(eventId?.time ?? ""))
                .toString(),
            isBack: false,
            eventId: eventId?.eId ?? "",
            businessId: eventId?.businessId ?? "",
            eventModel: eventId,
          ),
        )
            .then((value) {
          eventUpcomingSearchList[index].isCancle = 1;
          var eventIndex = eventUpcomingList
              .indexWhere((element) => element.eId == eventId?.eId);
          if (eventIndex != -1) {
            eventUpcomingList[index].isCancle = 1;
          }
          notifyListeners();
        });
      });
      reasonController.clear();
    }
  }

  Future<void> onTapNotification() async {
    var result = await Navigator.of(context)
            .pushNamed(NotificationView.routeName, arguments: notificationCount)
        as String?;
    if (result!.contains("other")) {
      //  print("result onTapNotification :$result");
      var count = result.replaceAll("other", "");
      //   print("result onTapNotification :$count");
      notificationCount = count.toInt();
      notifyListeners();
    } else if (result.contains("all")) {
      notificationCount = 0;
      notifyListeners();
    }
  }

  unReadNotificationCount() {
    Map<String, dynamic> map = {'isRead': false};
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      Log.debug("GetNotificationListData: ${response.toJson()}");
      var unReadCount = getUnReadNotificationCount(notificationList: response);
      Log.debug("GetUnreadCount: $unReadCount");
      notificationCount = unReadCount;
      // notificationCount = response.count ?? 0;
      notifyListeners();
    }, showLoading: false);
  }

  void myContacts() {
    Navigator.of(context).pushNamed(MyContactView.routeName);
  }

  void trackTraceView() {
    Navigator.of(context).pushNamed(TrackHistoryView.routeName,
        arguments: TrackArgument(type: 'track-history'));
  }

  getEventList(
      {bool showLoading = true,
      bool isRefreshShow = true,
      String lastId = ""}) async {
    isAllEventLoading = true;
    isAllEventNoFound = false;
    if (lastId.isEmpty) {
      isAllRandomStart = false;
      allPageNumber = 1;
    }
    notifyListeners();

    await processData<List<AllEventData>>(
        _eventListRepository.getEventList(
          latitude: pref.globalSearchLocation?.latitude ?? latitude,
          longitude: pref.globalSearchLocation?.longitude ?? longitude,
          range: 50,
          startDate: isDateFilterApply ? startDate : "",
          endDate: isDateFilterApply ? endDate : "",
          search: allSearchController.text.trim(),
          lastId: lastId,
        ),
        showLoading: showLoading, onSuccess: (response) {
      isAllEventLoading = false;

      if (!isRefreshShow) {
        allScrollController.animateTo(
          0, //scroll offset to go
          duration: const Duration(milliseconds: 50), //duration of scroll
          curve: Curves.fastOutSlowIn,
        );
      }

      if (lastId.isEmpty) {
        if (response.isEmpty) {
          isAllEventNoFound = true;
        }
        eventList.clear();
      } else {
        var index = eventList.indexWhere((element) => element.eId == lastId);
        if (index != -1) {
          eventList[index] = eventList[index].copyWith(isLoading: false);
        }
      }

      var data = List<AllEventData>.from(getEventFilterList(response));

      if (data.isNotEmpty) {
        eventList.addAll(data);
        if (data.length < 10) {
          isAllRandomStart = true;
          Log.debug("IsCallRandomEventListFromPostList");
          if (!isAllRandomLoading) {
            isAllEventNoFound = false;
            getRandomEventAllList(lastId: lastId, showLoading: showLoading);
          }
        }
      } else {
        isAllRandomStart = true;
        Log.debug("IsCallRandomEventListFromPostList");
        if (!isAllRandomLoading) {
          isAllEventNoFound = false;
          getRandomEventAllList(lastId: lastId, showLoading: showLoading);
        }
      }
      notifyListeners();
    });
  }

  List<AllEventData> getEventFilterList(List<AllEventData> data) {
    return List.from(data
        .where((element) =>
            (element.userName ?? "")
                .toLowerCase()
                .contains(allSearchController.text.trim().toLowerCase()) ||
            (element.title ?? "")
                .toLowerCase()
                .contains(allSearchController.text.trim().toLowerCase()) ||
            (element.businessName ?? "")
                .toLowerCase()
                .contains(allSearchController.text.trim().toLowerCase()) ||
            (element.eId ?? "")
                .toLowerCase()
                .contains(allSearchController.text.trim().toLowerCase()) ||
            (element.physicalAddress ?? "")
                .toLowerCase()
                .contains(allSearchController.text.trim().toLowerCase()))
        .toList());
  }

  getRandomEventAllList({
    required showLoading,
    String lastId = "",
  }) async {
    isAllRandomLoading = true;
    await processData<List<AllEventData>>(
        _eventListRepository.getRandomEventAllList(
          latitude: pref.globalSearchLocation?.latitude ?? latitude,
          longitude: pref.globalSearchLocation?.longitude ?? longitude,
          pageNumber: allPageNumber,
          range: 50,
          startDate: isDateFilterApply ? startDate : "",
          endDate: isDateFilterApply ? endDate : "",
          search: allSearchController.text.trim(),
        ),
        showLoading: showLoading, onSuccess: (response) {
      isAllRandomLoading = false;
      allPageNumber = allPageNumber + 1;
      if (lastId.isNotEmpty) {
        var index = eventList.indexWhere((element) => element.eId == lastId);
        if (index != -1) {
          eventList[index] = eventList[index].copyWith(isLoading: false);
        }
      }

      var data = List<AllEventData>.from(getEventFilterList(response));
      eventList.addAll(data);

      if (data.length < 10 && data.isNotEmpty) {
        // if (response.isEmpty) {
        isAllReachEnd = true;
        eventList.add(AllEventData(isLast: true, visibility: 0, isDelete: 0));
      } else if (data.isEmpty && eventList.isEmpty) {
        isAllEventNoFound = true;
      }
      var removeIndex = eventList.indexWhere((element) => element.isLoading);
      if (removeIndex != -1) {
        eventList.removeAt(removeIndex);
      }
      notifyListeners();
    });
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
            Log.debug("PermissionGranted $locationPermission");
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
      Log.debug("PermissionGranted");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;

      Log.debug("PermissionGranted LAT_LNG: $latitude, $longitude,");

      notifyListeners();
    } else {
      // Lat: -26.204444,
      // Long:  28.045556
      latitude = 20.5937;
      longitude = 78.9629;
      notifyListeners();
    }

    Log.debug("PermissionGrantedLAT_LNGFromEventOut: $latitude, $longitude");
    getEventList(showLoading: true);
  }

  void openDateFilterView() {
    Navigator.of(context)
        .pushNamed(EventFilterView.routeName, arguments: filterDate)
        .then((value) {
      Log.debug("GetReturnValue: $value");
      if (value != true) {
        if (value is List<String>) {
          Log.debug("FilterChangedApply");
          filterDate = List<String>.from(value);
          Log.debug(
              "StartDate: ${filterDate.first}, EndDate: ${filterDate.last}");
          startDate = filterDate.first;
          endDate = filterDate.last;
          isDateFilterApply = true;
        } else {
          Log.debug("FilterChangedReset");
          startDate = "";
          endDate = "";
          filterDate = [];
          isDateFilterApply = false;
        }
        getEventList();
        notifyListeners();
      }
    });
  }

  void openProfile() {
    if (isFromProfile) {
      Navigator.of(context).pop();
      return;
    }
    Navigator.of(context).pushNamed(ProfileView.routeName);
  }

  void interestedOrRsvpEvent(
    String eventId, {
    required int status,
    required String isFrom,
    String rsvpDate = "",
    /* bool isInterestedToRsvp = false*/
  }) {
    if (rsvpDate.isNotEmpty) {
      if (isRsvpDateCheck(rsvpDate: rsvpDate)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("rsvp date is over for this event")),
        );
        return;
      }
    }

    Map<String, dynamic> map = {};
    map["eventId"] = eventId;
    map["status"] = status;

    processData(
      _eventListRepository.eventJoin(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventId, status: status);
      },
    );
  }

  void interestedToRsvp(
    String eventId, {
    required int status,
    required String isFrom,
    required String rsvpDate,
    /* bool isInterestedToRsvp = false*/
  }) {
    if (isRsvpDateCheck(rsvpDate: rsvpDate) &&
        status == EventActionStatus.youRsvpMemberForEvent.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("rsvp date is over for this event")),
      );
      return;
    }

    Map<String, dynamic> map = {};
    map["eventId"] = eventId;
    map["status"] = status;

    processData(
      _eventListRepository.interestedToRsvp(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventId,
            status: status, isFromInterestedToRsvp: true);
      },
    );
  }

  void manageInterestedToRsvpStatus(String eventId,
      {required int status, bool isFromInterestedToRsvp = false}) {
    ///All Event List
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

    ///Upcoming List
    var upcomingIndex =
        eventUpcomingList.indexWhere((element) => element.eId == eventId);
    if (upcomingIndex != -1) {
      eventUpcomingList[upcomingIndex] =
          eventUpcomingList[upcomingIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventUpcomingList[upcomingIndex] =
            eventUpcomingList[upcomingIndex].copyWith(
          rsvpUserCount: eventUpcomingList[upcomingIndex].rsvpUserCount + 1,
          interestedUserCount: isFromInterestedToRsvp
              ? eventUpcomingList[upcomingIndex].interestedUserCount - 1
              : eventUpcomingList[upcomingIndex].interestedUserCount,
        );
      } else if (status == EventActionStatus.youInterestedForEvent.value) {
        eventUpcomingList[upcomingIndex] =
            eventUpcomingList[upcomingIndex].copyWith(
          interestedUserCount:
              eventUpcomingList[upcomingIndex].interestedUserCount + 1,
        );
      }
    }

    ///Upcoming Search List
    var upcomingSearchIndex =
        eventUpcomingSearchList.indexWhere((element) => element.eId == eventId);
    if (upcomingSearchIndex != -1) {
      eventUpcomingSearchList[upcomingSearchIndex] =
          eventUpcomingSearchList[upcomingSearchIndex]
              .copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventUpcomingSearchList[upcomingSearchIndex] =
            eventUpcomingSearchList[upcomingSearchIndex].copyWith(
          rsvpUserCount:
              eventUpcomingSearchList[upcomingSearchIndex].rsvpUserCount + 1,
          interestedUserCount: isFromInterestedToRsvp
              ? eventUpcomingSearchList[upcomingSearchIndex]
                      .interestedUserCount -
                  1
              : eventUpcomingSearchList[upcomingSearchIndex]
                  .interestedUserCount,
        );
      } else if (status == EventActionStatus.youInterestedForEvent.value) {
        eventUpcomingSearchList[upcomingSearchIndex] =
            eventUpcomingSearchList[upcomingSearchIndex].copyWith(
          interestedUserCount:
              eventUpcomingSearchList[upcomingSearchIndex].interestedUserCount +
                  1,
        );
      }
    }
    joinGrpChat(eventId);
    notifyListeners();
  }

  rejectDialog(String invitedUserId,
      {required int status, required String isFrom}) {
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
                              rejectEvent(invitedUserId,
                                  status: status, isFrom: isFrom);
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

  void rejectEvent(String invitedUserId,
      {required int status, required String isFrom}) {
    if (formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      processData<MessageResponse>(
          _eventListRepository.acceptAndRejectEventRequest(
              id: invitedUserId,
              acceptAndRejectRequest: AcceptAndRejectRequest(
                  status: 2, rejectReason: reasonController.text.trim())),
          onSuccess: (data) {
        manageAcceptRejectStatus(invitedUserId, 2);
      });
    }
    reasonController.clear();
  }

  void manageAcceptRejectStatus(String invitedUserId, int status) {
    var allIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (allIndex != -1) {
      eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[allIndex] = eventList[allIndex]
            .copyWith(rsvpUserCount: eventList[allIndex].rsvpUserCount + 1);
      }
    }

    var upcomingIndex = eventUpcomingList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (upcomingIndex != -1) {
      eventUpcomingList[upcomingIndex].invitedStatus = status;
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventUpcomingList[upcomingIndex] = eventUpcomingList[upcomingIndex]
            .copyWith(
                rsvpUserCount:
                    eventUpcomingList[upcomingIndex].rsvpUserCount + 1);
      }
    }

    var upcomingSearchIndex = eventUpcomingSearchList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (upcomingSearchIndex != -1) {
      eventUpcomingSearchList[upcomingSearchIndex].invitedStatus = status;
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventUpcomingSearchList[upcomingSearchIndex] =
            eventUpcomingSearchList[upcomingSearchIndex].copyWith(
                rsvpUserCount:
                    eventUpcomingSearchList[upcomingSearchIndex].rsvpUserCount +
                        1);
      }
    }
    notifyListeners();
  }

  void acceptEventRequest(String invitedUserId,
      {required String eventId,
      required int status,
      required String isFrom,
      String rsvpDate = ""}) {
    if (isRsvpDateCheck(rsvpDate: rsvpDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("rsvp date is over for this event")),
      );
      return;
    }

    processData<MessageResponse>(
        _eventListRepository.acceptAndRejectEventRequest(
            id: invitedUserId,
            acceptAndRejectRequest: AcceptAndRejectRequest(status: status)),
        onSuccess: (data) {
      Log.debug("accept : $data");
      manageAcceptRejectStatus(invitedUserId, status);
      joinGrpChat(eventId);
    });
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "showOnlyMyUpcomingEvent") {
      print(
          "showonlymyupcomingeventsssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss");
      showOnlyMyUpcomingEvent = value;

      eventUpcomingSearchList = List<EventModel>.from(eventUpcomingList
          .where((element) =>
              (showOnlyMyUpcomingEvent
                  ? element.userId == pref.userData?.id
                  : true) &&
              (element.title ?? "")
                  .toLowerCase()
                  .contains(upcomingSearchController.text.trim().toLowerCase()))
          .toList());
    } else if (key == "showOnlyMyPostedEvent") {
      print(
          "elseiff-----------------------------------------------------------------------------------------");
      showOnlyMyPostedEvent = value;

      eventPostedSearchList = List<EventModel>.from(eventPostedList
          .where((element) =>
              (showOnlyMyPostedEvent
                  ? element.userId == pref.userData?.id
                  : true) &&
              (element.title ?? "")
                  .toLowerCase()
                  .contains(postedSearchController.text.trim().toLowerCase()))
          .toList());
    }
    notifyListeners();
  }

  void searchUpcomingList(String value) {
    eventUpcomingSearchList = List<EventModel>.from(eventUpcomingList
        .where((element) =>
            (showOnlyMyUpcomingEvent
                ? element.userId == pref.userData?.id
                : true) &&
            (element.title ?? "")
                .toLowerCase()
                .contains(upcomingSearchController.text.trim().toLowerCase()))
        .toList());
    notifyListeners();
  }

  void searchPostedList(String value) {
    eventPostedSearchList = List<EventModel>.from(eventPostedList
        .where((element) =>
            (showOnlyMyPostedEvent
                ? element.userId == pref.userData?.id
                : true) &&
            (element.title ?? "")
                .toLowerCase()
                .contains(postedSearchController.text.trim().toLowerCase()))
        .toList());
    notifyListeners();
  }

  void searchAllList(String value) {
    getEventList();
  }

  void onEdit({EventModel? eventDetail, String eventId = ""}) {
    if (eventDetail != null) {
      openEditEventView(eventDetail);
    } else {
      getEventDetails(eventId);
    }
  }

  void getEventDetails(String eventId) async {
    await processData<EventModel>(
        _eventListRepository.eventDetails(id: eventId), onSuccess: (data) {
      print(
          "${data.toJson()},EventDetailsData8888888888888888888888888888888888888888888888888888888888888888888");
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
