part of 'main_view.dart';

var currentChatId = "";

class DeepLinkData {
  int? deeplinkType;
  String? id;
  String? navigation;

  DeepLinkData({this.deeplinkType, this.id, this.navigation});
}

class MainProvider extends BaseProvider {
  int _selectedIndex = 0;
  DeepLinkData? deepLinkData;
  String? nav;
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  var longitude = 0.0;
  var latitude = 0.0;
  StreamSubscription? _intentDataStreamSubscriptionForImageVideo;
  late StreamSubscription _intentDataStreamSubscriptionForText;
  List<SharedMediaFile>? _sharedFiles;
  int backValue = 0;
  late final AppProvider appProvider;

  MainProvider(super.context, {this.deepLinkData, this.nav}) {
    appProvider = Provider.of<AppProvider>(context, listen: false);
    appProvider.isChatSyncing.value = false;
    pendingNotificationRequests();
    FlutterAppBadge.count(0);
    getFirebaseEvent();
    _requestPermission();
    pref.globalSearchLocation = null;
    checkLocationPermission();
    if (Singletons.I.pref.isLogin) {
      print('check 1111111111111------------------>>>>>>>>>>>');
      _connectSocket();
      getLoginUserProfile();
    }
  }

  void getShareImageVideoTextURL() {
    // Get the media sharing coming from outside the app while the app is closed.
    ReceiveSharingIntent.instance
        .getInitialMedia()
        .then((List<SharedMediaFile> value) {
      debugPrint('11111111111111111111111111111 on working ');
      //Log.debug("GetShareImageFromClosed: $value");
      _sharedFiles = value;
      shareImageVideo(_sharedFiles);
    });

    // For sharing or opening urls/text coming from outside the app while the app is closed
    // ReceiveSharingIntent.getInitialText().then((String? value) {
    //   //Log.debug("GetTextFromClosed: $value");
    //   if ((value ?? "").isNotEmpty) {
    //     getShareText(value ?? "");
    //   }
    // });

    // Listen to media sharing coming from outside the app while the app is in the memory.
    _intentDataStreamSubscriptionForImageVideo = ReceiveSharingIntent.instance
        .getMediaStream()
        .listen((List<SharedMediaFile> value) {
      debugPrint('222222222222222222222222 on working ');
      if (backValue == 0) {
        _sharedFiles = value;
        shareImageVideo(_sharedFiles);
      }
      backValue++;
      notifyListeners();
    }, onError: (err) {
      //Log.debug("getIntentDataStreamError: $err");
    });

    // // For sharing or opening urls/text coming from outside the app while the app is in the memory
    // _intentDataStreamSubscriptionForText = ReceiveSharingIntent.getTextStream().listen((String value) {
    //   //Log.debug("GetTextFromBG: $value");
    //   getShareText(value);
    // }, onError: (err) {
    //   //Log.debug("getIntentDataStreamError: $err");
    // });
  }

  void shareImageVideo(List<SharedMediaFile>? sharedFiles) {
    debugPrint('shareImageVideo--------------------->>>> ');
    if ((sharedFiles ?? []).isNotEmpty) {
      debugPrint('sharedFiles--------------------->>>> ');
      if (sharedFiles!.first.type.name.toString() == 'text') {
        getShareText(sharedFiles.first.path);
      } else {
        if ((sharedFiles ?? []).isNotEmpty) {
          Navigator.of(context)
              .pushNamed(OpenShareMediaView.routeName, arguments: sharedFiles);
        }
      }
    } else {
      debugPrint('sharedFiles is empty--------------------->>>> ');
    }
  }

  getShareText(String value) async {
    var getText = value;
    if (getText.isNotEmpty) {
      Navigator.of(context).pushNamed(SendLocalShareView.routeName,
          arguments: LocalShareArguments(shareText: getText));
    }
  }

  @override
  void onCreate() {
    getInboxDetails();
    readChatAllNotification();
    // debugPrint(
    //     "isFromDeepLink: ${deepLinkData?.deeplinkType}, ${deepLinkData?.id}, ${pref.isDeepLink}");
    if (deepLinkData == null && !pref.isDeepLink) {
      debugPrint('onCreate----------1111111111------------->>>>>>>>>> ');
      getShareImageVideoTextURL();
    } else if (deepLinkData?.deeplinkType == DeepLinkType.feed.value) {
      debugPrint('onCreate----------2222222222222------------->>>>>>>>>> ');

      navigateToOtherPost();
    } else if (deepLinkData?.deeplinkType == DeepLinkType.events.value) {
      debugPrint('onCreate----------333333333333------------->>>>>>>>>> ');

      navigateToEventDetails();
    } else if (deepLinkData?.deeplinkType == DeepLinkType.chats.value) {
      // selectedIndex = 2;
      debugPrint('onCreate----------4444444444444------------->>>>>>>>>> ');
    }
    // pref.isDeepLink = false;
    super.onCreate();
  }

  navigateToOtherPost() {
    //Log.debug("isFromDeepLinkNavigate: ${deepLinkData?.deeplinkType}, ${deepLinkData?.id}");
    Navigator.of(context).pushNamed(OtherPostView.routeName,
        arguments:
            OtherPostArgument(postId: deepLinkData?.id ?? "", isRepost: true));
  }

  navigateToEventDetails() {
    //Log.debug("isFromDeepLinkNavigate: ${deepLinkData?.deeplinkType}, ${deepLinkData?.id}");
    Navigator.of(context).pushNamed(EventDetailView.routeName,
        arguments: EventArgument(id: deepLinkData?.id ?? ""));
  }

  Future<void> pendingNotificationRequests() async {
    await notificationHelper.pendingNotificationRequests();
  }

  Future<void> getFirebaseEvent() async {
    _initializeNotifications();
    _onInitialMessage();
    listSubscription.addAll([
      eventBus.listen(_onBusEvent),
      firebaseHelper.onMessage(_onFirebaseMessage),
      firebaseHelper.onMessageOpenedApp(_onFirebaseMessageOpenedApp),
      notificationHelper.onDidReceiveNotificationResponse
          .listen(_onDidReceiveNotificationResponse),
    ]);
    firebaseHelper.onBackgroundMessageHandler(backGroundHandler);
    _getBackgroundNotification();
  }

  Future<void> _initializeNotifications() async {
    /*  var hasPermission = await notificationHelper.resolveNotificationPermission(context);
    if (!hasPermission) return;*/
    await notificationHelper.initialize();
    await notificationHelper.resolvePlatformImplementation();
  }

  // Called when app is already open
  void _onFirebaseMessage(RemoteMessage message) {
    //Log.debug("GetFirebaseMessage: ${message.data}");
    //Log.debug("message.notification?.title: ${message.notification?.title}");
    //Log.debug("message.notification?.body: ${message.notification?.body}");
    if (Platform.isIOS) {
      // if (kDebugMode
      //     ? (message.data.containsKey('title') &&
      //         message.data['title'] != null &&
      //         message.data.containsKey('body') &&
      //         message.data['body'] != null)
      //     // ? (message.notification?.title != null &&
      //     //     message.notification?.body != null)
      //     : true) {
      //   if (message.data['type'] !=
      //       NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION.value) {
      //     Flushbar(
      //       onTap: (_) {
      //         onNotificationClick(jsonEncode(message.data));
      //       },
      //       // title: message.notification?.title,
      //       // message: message.notification?.body,
      //       title: message.data['title'],
      //       message: message.data['body'],
      //       duration: const Duration(seconds: 3),
      //       isDismissible: false,
      //       backgroundColor: context.colorScheme.primary,
      //       messageColor: context.colorScheme.onPrimary,
      //       titleColor: context.colorScheme.onPrimary,
      //       flushbarPosition: FlushbarPosition.TOP,
      //       titleSize: 14,
      //       messageSize: 12,
      //     ).show(context);

      //     if (message.data['type'] != NotificationType.PERSONAL_MESSAGE.value ||
      //         message.data['type'] != NotificationType.GROUP_MESSAGE.value ||
      //         message.data['type'] != NotificationType.BUSINESS_MESSAGE.value ||
      //         message.data['type'] !=
      //             NotificationType.GLOBAL_NOTIFICATION.value) {
      //       eventBus.fire("notificationCountUpdating");
      //     }
      //   }
      // }
    } else {
      if (kDebugMode
          ? (message.notification?.title != null &&
              message.notification?.body != null)
          : true) {
        if (message.data['type'] !=
            NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION.value) {
          Flushbar(
            onTap: (_) {
              onNotificationClick(jsonEncode(message.data));
            },
            title: message.notification?.title,
            message: message.notification?.body,
            duration: const Duration(seconds: 3),
            isDismissible: false,
            backgroundColor: context.colorScheme.primary,
            messageColor: context.colorScheme.onPrimary,
            titleColor: context.colorScheme.onPrimary,
            flushbarPosition: FlushbarPosition.TOP,
            titleSize: 14,
            messageSize: 12,
          ).show(context);

          if (message.data['type'] != NotificationType.PERSONAL_MESSAGE.value ||
              message.data['type'] != NotificationType.GROUP_MESSAGE.value ||
              message.data['type'] != NotificationType.BUSINESS_MESSAGE.value ||
              message.data['type'] !=
                  NotificationType.GLOBAL_NOTIFICATION.value) {
            eventBus.fire("notificationCountUpdating");
          }
        }
      }
    }
  }

  // Called when application open from background
  void _onFirebaseMessageOpenedApp(RemoteMessage message) {
    pendingNotificationRequests();

    onNotificationClick(jsonEncode(message.data));
  }

  // Called when application open from terminate state
  Future<void> _onInitialMessage() async {
    var initialMsg = await firebaseHelper.getInitialMessage();
    //Log.debug("GetInitialMsg: ${initialMsg?.data}");
    if (initialMsg != null) {
      onNotificationClick(jsonEncode(initialMsg.data));
    }
  }

  Future<void> _onDidReceiveNotificationResponse(
      flutter_local_notifications.NotificationResponse response) async {
    //Log.debug("RESPONSE :${response.payload}");
    onNotificationClick(response.payload ?? "");
  }

  Future<void> _getBackgroundNotification() async {
    notificationHelper.getInitialNotificationDetails().then((value) {
      //Log.debug("BACKGROUND NOTIFICATION DATA :${(value?.notificationResponse?.payload ?? "NO NOTIFICATION DATA FOUND")}");
      if (value?.notificationResponse?.payload != null) {}
      // onNotificationClick(value!.notificationResponse!.payload!);
    });
  }

  Future<void> onNotificationClick(String? event) async {
    if (event != null) {
      var data = jsonDecode(event);
      // Log.success("Getttt = > $event");
      //Log.debug("GetNotificationType: ${data["type"]}");
      switch (NotificationType.values
          .firstWhere((element) => element.value == data['type'])) {
        case NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION:
          pref.isLocationNotificationClick = true;
          break;
        case NotificationType.GLOBAL_NOTIFICATION:
        case NotificationType.PERSONAL_NOTIFICATION:
          var notificationData = PersonalGlobalNotification.fromJson(data);
          pref.personalGlobalNotification = notificationData;
          break;
        case NotificationType.TRUST_LEVEL_UPDATE:
          Navigator.pushNamed(context, TrustSettingView.routeName);
          break;
        case NotificationType.PERSONAL_MESSAGE:
          // var message = jsonDecode(data.chatData?.stringify!);
          if (currentChatId != data['senderId']) {
            handleLoader(true);
            InboxDetails? inboxDetails = await Singletons.I.database
                .getInboxData(pref.userData?.id ?? "", data['senderId']);
            handleLoader(false);
            if (inboxDetails != null) {
              Navigator.pushNamed(context, ChatView.routeName,
                      arguments: inboxDetails)
                  .then((value) {
                //Log.debug("RefreshUserChat");
                Singletons.I.eventBus.fire(AppConstants.refreshInboxChat, true);
              });
            }
          }
          break;
        case NotificationType.GROUP_MESSAGE:
          var message = jsonDecode(event);
          //Log.debug("GROUP_MESSAGE :${jsonEncode(message)}");
          var stringifyData = jsonDecode(message['stringify']);
          Log.debug(
              "GROUP_ID FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF:${stringifyData}");
          if (currentChatId != (stringifyData['groupId'] ?? "")) {
            InboxDetails? inboxDetails = await Singletons.I.database
                .getGroupInboxData(
                    pref.userData?.id ?? "", stringifyData['groupId'] ?? "");
            //Log.debug("GROUP_MESSAGE inbox :${jsonEncode(inboxDetails)}");
            if (inboxDetails != null) {
              Navigator.pushNamed(context, GroupChatView.routeName,
                      arguments: inboxDetails)
                  .then((value) {
                //Log.debug("RefreshGrpChat");
                Singletons.I.eventBus.fire(AppConstants.refreshInboxChat, true);
              });
            }
          }

          break;
        case NotificationType.BUSINESS_MESSAGE:
          var message = jsonDecode(event);
          //Log.debug("BUSINESS_MESSAGE :${jsonEncode(message)}");
          var stringifyData = jsonDecode(message['stringify']);
          //Log.debug("BUSINESS_ID :${stringifyData['businessId']}");
          if (currentChatId != (stringifyData['businessId'] ?? "")) {
            InboxDetails? inboxDetails = await Singletons.I.database
                .getBusinessInboxData(pref.userData?.id ?? "",
                    stringifyData['businessId'] ?? "", '');
            //Log.debug("GetInboxDetails: ${inboxDetails?.toJson()}");
            if (inboxDetails != null) {
              Navigator.pushNamed(context, BusinessChatView.routeName,
                      arguments: inboxDetails)
                  .then((value) {
                //Log.debug("RefreshBusinessChat");
                Singletons.I.eventBus.fire(AppConstants.refreshInboxChat, true);
              });
            }
          }
          break;
        case NotificationType.BUSINESS_REQUEST:
          //Navigator.pushNamed(context, RequestView.routeName);
          break;
        case NotificationType.SINGLE_REQUEST:
          Navigator.pushNamed(context, RequestView.routeName);
          break;
        case NotificationType.SINGLE_REQUEST_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.SINGLE_REQUEST_APPROVE:
          Navigator.pushNamed(context, LinkedContactView.routeName,
              arguments:
                  LinkData(userId: pref.businessData?.id ?? "0", type: 3));
          break;
        case NotificationType.REFERENCE_REQUEST:
          Navigator.pushNamed(context, ReferenceRequestView.routeName);
          break;
        case NotificationType.REFERENCE_REQUEST_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.REFERENCE_REQUEST_APPROVE:
          Navigator.pushNamed(context, CreateReferenceView.routeName);
          break;
        case NotificationType.EMPLOYEE_REQUEST:
          Navigator.pushNamed(context, EmployeeRequestView.routeName);
          break;
        case NotificationType.EMPLOYEE_REQUEST_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.BUSINESS_EMPLOYEE_DELETE:
          // TODO: Handle this case.
          break;
        case NotificationType.EMPLOYEE_REQUEST_APPROVE:
          Navigator.pushNamed(context, AssignBusinessEmployeeView.routeName,
              arguments: data['businessId']);
          break;
        case NotificationType.EMPLOYEE_AVAILABILITY_REQUEST:
          // Navigator.pushNamed(context, AssignBusinessEmployeeView.routeName);
          Navigator.pushNamed(
              context, BusinessEmployeeAvailabilityView.routeName);
          break;
        case NotificationType.EMPLOYEE_AVAILABILITY_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.EMPLOYEE_AVAILABILITY_APPROVE:
        case NotificationType.BUSINESS_SENT_APPLIED_LEAVE:
          // Navigator.pushNamed(context, EmployeeRequestView.routeName);
          Navigator.pushNamed(context, EmployeeLeaveView.routeName);
          break;
        case NotificationType.PARENT_VERIFICATION_REQUEST:
          Navigator.pushNamed(context, ParentGuardianRequestView.routeName);
          break;
        case NotificationType.PARENT_VERIFICATION_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.PARENT_VERIFICATION_APPROVE:
          Navigator.pushNamed(
              context, RegistrationIdVerificationView.routeName);
          break;
        case NotificationType.TRACE_USER_REQUEST:
          Navigator.pushNamed(context, TraceRequestView.routeName,
              arguments: TrackArgument(type: 'track-request'));
          break;
        case NotificationType.TRACE_USER_REQUEST_REJECT:
          // TODO: Handle this case.
          break;
        case NotificationType.TRACE_USER_REQUEST_APPROVE:
          Navigator.pushNamed(context, TrackHistoryView.routeName,
              arguments: TrackArgument(type: 'track-history'));
          break;
        case NotificationType.UPLOAD_POST:
          context.navigator.pushNamed(
            OtherPostView.routeName,
            arguments: OtherPostArgument(
                notificationId: data["_id"],
                postId: data["postId"],
                isFromNotification: true),
          );
          break;
        case NotificationType.COMMENT_POST:
          var commentPostData = jsonDecode(event);

          getPostDetails(
            commentPostData['postId'],
            (postData) {
              Navigator.of(context).pushNamed(OtherPostView.routeName,
                  arguments: OtherPostArgument(
                      postId: data["postId"],
                      notificationId: data["_id"],
                      isFromNotification: true));
            },
          );

          /*context.navigator.pushNamed(OtherPostView.routeName,
              arguments: OtherPostArgument(postId: data["postId"], notificationId: data["_id"], isFromNotification: true));*/
          break;
        case NotificationType.LIKE_POST:
          context.navigator.pushNamed(OtherPostView.routeName,
              arguments: OtherPostArgument(
                  postId: data["postId"],
                  notificationId: data["_id"],
                  isFromNotification: true));
          break;
        /*case NotificationType.NEW_EVENT:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.EVENT_INVITATION:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.EVENT_APPROVED:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.EVENT_REJECTED:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.EVENT_RSVP:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;*/
        case NotificationType.NEW_EVENT:
        case NotificationType.EVENT_APPROVED:
        case NotificationType.EVENT_REJECTED:
        case NotificationType.EVENT_RSVP:
        case NotificationType.EVENT_INVITATION:
        case NotificationType.EVENT_INTRESTED:
        case NotificationType.EVENT_UPDATE:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.CANCEL_EVENT:
          context.navigator.pushNamed(EventDetailView.routeName,
              arguments: EventArgument(
                  id: data["eventId"], notificationId: data["_id"]));
          break;
        case NotificationType.PROXIMITY_ALERT:
          context.navigator.pushNamed(TrackHistoryView.routeName,
              arguments: TrackArgument(type: 'track-history'));
          break;
        case NotificationType.PROXIMITY_ALERT_TRACK_TRACE:
          context.navigator.pushNamed(TrackHistoryView.routeName,
              arguments: TrackArgument(type: 'track-history'));
          break;
        default:
          Navigator.pushNamed(context, MainView.routeName);
          break;
      }
    }
  }

  int get selectedIndex => _selectedIndex;

  set selectedIndex(int value) {
    if (value == _selectedIndex) return;
    _selectedIndex = value;
    notifyListeners();
  }

  Future<void> _onBusEvent(BusEvent event) async {
    switch (event.tag) {
      case "app_in_foreground":
        pref.isForeground = true;
        FlutterAppBadge.count(0);
        checkLocationPermission();
        if (!socket.isConnected) {
          socket.connect({"userId": pref.userData?.id, "device": "m"});
        }
        if (socket.isConnected) {
          socket.emit('backgroundSync', {"isBackground": false});
        }
        await FirebaseMessaging.instance
            .unsubscribeFromTopic(AppConstants.topicSubscribeUnsubscribe);
        if (pref.isLogin) {
          await FirebaseMessaging.instance
              .subscribeToTopic(AppConstants.topicSubscribeBeemzAll);
          Platform.isAndroid
              ? await FirebaseMessaging.instance
                  .subscribeToTopic(AppConstants.topicSubscribeBeemzAndroid)
              : await FirebaseMessaging.instance
                  .subscribeToTopic(AppConstants.topicSubscribeBeemzIos);
        } else {
          await FirebaseMessaging.instance
              .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAll);
          Platform.isAndroid
              ? await FirebaseMessaging.instance
                  .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAndroid)
              : await FirebaseMessaging.instance
                  .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzIos);
        }
        await pendingNotificationRequests();
        await FlutterAppBadge.count(0);
        await readChatAllNotification();
        break;
      case "app_in_background":
        pref.isForeground = false;
        pref.isDeepLink = false;
        //* If uploading is in progress then do not disconnect socket
        // if (await background_downloader.FileDownloader().tasksFinished()) {
        //   socket.disconnect();
        // } else {
        socket.emit('backgroundSync', {"isBackground": true});
        // }

        // offAllEvent();
        if ((Singletons.I.pref.userData?.trustDetails?.address ?? 1) < 3) {
          await FirebaseMessaging.instance
              .subscribeToTopic(AppConstants.topicSubscribeUnsubscribe);
        }
        break;
      case AppConstants.locationPermissionGranted:
        getContinueLocation();
        break;
    }
  }

  Future<void> getPostDetails(
      String postId, ValueSetter<SocialsData> onSuccess) async {
    await processData<SocialsData>(
      _socialsRepository.getPostDetail(postId: postId),
      onSuccess: (response) {
        onSuccess(response);
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    /*socket.off("callRequest");
    socket.off("message");
    socket.off("editMessage");
    socket.off("deleteMessage");
    socket.off("groupMessage");
    socket.off("businessMessage");
    socket.off("updateProfile");
    socket.off("online");
    socket.off("typing");
    socket.off("messageStatus");
    socket.off("onlineStatuses");
    socket.off("blockUnblock");
    socket.off("requestLocation");
    socket.off("submitLocation");*/

    //Log.debug("DisposeFromMain");
    offAllEvent();
    if (_intentDataStreamSubscriptionForImageVideo != null) {
      _intentDataStreamSubscriptionForImageVideo!.cancel();
    }
    _intentDataStreamSubscriptionForText.cancel();
    super.dispose();
  }

  void offAllEvent() {
    print('======================+>>>> >> > > > OFF EVENT');
    socket.off("message");
    socket.off("editMessage");
    socket.off("deleteMessage");
    socket.off("deleteAllChat");
    socket.off("businessMessage");
    socket.off("groupMessage");
    socket.off("updateProfile");
    socket.off("updateBusinessProfile");
    socket.off("online");
    socket.off("typing");
    socket.off("messageStatus");
    socket.off("onlineStatuses");
    socket.off("blockUnblock");
    socket.off("requestLocation");
    socket.off("submitLocation");
    socket.off("reactionMessage");
    socket.off("assignBusinessConversation");
    socket.off("openConversation");
    socket.off("closeConversation");
    socket.off("offlineSync");
    socket.off("confirmConnect");
    socket.off("delivered");
    socket.off("readAllMessages");
    socket.off("readMessage");
    //Log.debug("DisposeFromMainEvent");
  }

  void _connectSocket() {
    debugPrint('check 222222222222------------------>>>>>>>>>>>');

    if (pref.isLogin) {
      debugPrint('check 333333333333------------------>>>>>>>>>>>');

      socket.onConnected = () {
        appProvider.isChatSyncing.value = true;
        backValue = 0;
        notifyListeners();
        //Log.debug("onConnected");
        debugPrint('check 444444444444------------------>>>>>>>>>>>');
        getLoginUserProfile();
        // debugPrint(
        //     "isFromDeepLink: ${deepLinkData?.deeplinkType}, ${deepLinkData?.id}, ${pref.isDeepLink}");
        if (deepLinkData == null && !pref.isDeepLink) {
          debugPrint('times----------------->>>> ');
          getShareImageVideoTextURL();
        }
        socket.on("confirmConnect", (data) {
          debugPrint('check 555555555555555------------------>>>>>>>>>>>');

          //  Log.success("confirmConnect $data");

          Timer.run(() async {
            debugPrint('check 6666666666666------------------>>>>>>>>>>>');
            await fetchAndProcessChatData().whenComplete(() {
              appProvider.isChatSyncing.value = false;
            });
        
            getFailMessageList();

            socket.on("message", _handleOnMessage);
            socket.on("editMessage", _handleOnEditMessage);
            socket.on("deleteMessage", _handleOnDeleteMessage);
            socket.on("deleteAllChat", _handleOnDeleteAllMessage);
            socket.on("businessMessage", _handleOnBusinessMessage);
            socket.on("groupMessage", _handleOnGroupMessage);
            socket.on("updateProfile", _handleUpdateProfile);
            socket.on("updateBusinessProfile", _handleUpdateBusinessProfile);
            socket.on("online", _handleOnlineStatus);
            socket.on("typing", _handleTypingStatus);
            socket.on("messageStatus", _handleMessageStatus);
            socket.on("onlineStatuses", _handleOnlineStatuses);
            socket.on("blockUnblock", _handleOnBlockUnblock);
            socket.on("requestLocation", _handleOnRequestLocation);
            socket.on("submitLocation", _handleOnSubmitLocation);
            socket.on("assignBusinessConversation",
                _handleAssignBusinessConversation);
            socket.on("openConversation", _handleOpenConversation);
            socket.on("closeConversation", _handleCloseConversation);
            socket.on("reactionMessage", _reactionMessage);
          });
        });
      };

      socket.onDisconnect = () {
        offAllEvent();
      };
      socket.connect({"userId": pref.userData?.id, "device": "m"});
    }
  }

  Future<void> _requestPermission() async {
    
    if (Platform.isIOS) {
      final permissionStatus = await Permission.notification.request();

      if (permissionStatus.isGranted) {
      } else if (permissionStatus.isDenied) {
      } else if (permissionStatus.isPermanentlyDenied) {
      }
    }
    if (Platform.isAndroid) {
      if (Platform.isAndroid) {
        // Check if notifications are granted
        final status = await Permission.notification.status;

        if (status.isGranted) {
          print('Notification permission granted');
          return;
        }

        if (status.isDenied || status.isPermanentlyDenied) {
          // If denied or permanently denied, ask the user to go to settings
          _showPermissionDeniedDialog();
          
        }
      }
    }
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? token = await messaging.getToken();
  }

  void _openAppSettings() async {
    await openAppSettings();
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Notification Permission Denied'),
          content: Text(
              'it seems you have disabled notifications for this app. Please enable them in the app settings to receive important updates.'),
          actions: <Widget>[
            TextButton(
              child: Text('Open Settings'),
              onPressed: () {
                // Open the app settings
                openAppSettings();
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }
  

  Future<void> getInboxDetails() async {
    List<InboxDetails> list =
        await Singletons.I.database.getInboxDetails(pref.userData?.id ?? "");
    List<InboxDetails> listBusiness = await Singletons.I.database
        .getBusinessInboxDetails(pref.userData?.id ?? "");
    List<InboxDetails> listGroups = await Singletons.I.database
        .getGroupInboxDetails(pref.userData?.id ?? "");

    List<InboxDetails> chatList = List.from(list)
      ..addAll(listBusiness)
      ..addAll(listGroups)
      ..sort((a, b) =>
          a.createdAt?.millisecond.compareTo(b.createdAt?.millisecond ?? 0) ??
          0);

    chatList.map((e) {
      //Log.debug("chatList :::${jsonEncode(e)}");
    });

    notifyListeners();
  }

  Future<void> _handleOnMessage(data) async {
    //Log.debug("MainProvider.Message: $data");
    if (data["geoTag"] is GeoTag) {
      data["geoTag"] = data["geoTag"].toJson();
    } else {
      if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }
    }
    if (data["reaction"] != null) {
      print("In Inner Reaction--------------------------");
      data["reaction"] = (data["reaction"] as List)
          .map((e) => ReactionData.fromJson(e))
          .toList();
    }

    // if (data["replyMessage"] is ReplyData) {
    //   data["replyMessage"] = data["replyMessage"].toJson();
    // } else {
    //   if (data["replyMessage"] != null) {
    //     data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
    //   }
    // }
    if (data["replyMessage"] != null) {
      // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
      if (data["replyMessage"] is Map &&
          data["replyMessage"].containsKey("message") &&
          data["replyMessage"]["message"] is Map &&
          data["replyMessage"]["message"].containsKey("message")) {
        // Extract the innermost 'message' object
        data["replyMessage"]["message"] =
            data["replyMessage"]["message"]["message"];
      }

      // Convert the 'replyMessage' to a ReplyData object if it's not already
      if (data["replyMessage"] is Map) {
        data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
      } else if (data["replyMessage"] is ReplyData) {
        data["replyMessage"] = data["replyMessage"].toJson();
      }
    }

    if (data["id"] == null) {
      data["id"] = data["mId"];
    } else if (data["mId"] == null) {
      data["mId"] = data["id"];
    }

    Message message = Message.fromJson(data)
        .copyWith(readStatus: drift.Value(ReadStatus.deliver.index));

    // var hasConversation = await database.getConversation(pref.userData?.id, message.senderId, message.convType).getSingleOrNull();
    var hasConversation1 = database.getConversation(
        pref.userData?.id, message.senderId, message.convType);
    //Log.debug("GetConversation: ${hasConversation1.get()}");
    var conversationData = await hasConversation1.get();

    // if (hasConversation == null) {
    if (conversationData.isEmpty) {
      socket.emitWithAck("createConversation", data: {
        "to": message.senderId,
        "from": pref.userData?.id,
        "type": message.convType
      }, handler: (data) async {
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
        await _insertChatMessage(message);
      });
    } else {
      await _insertChatMessage(message);
    }
    getInboxDetails();
  }

  Future<void> _handleOnEditMessage(data) async {
    print(
        "${data},_handleOnEditMessage_handleOnEditMessage_handleOnEditMessage_handleOnEditMessage_handleOnEditMessage_handleOnEditMessage_handleOnEditMessage");
    //Log.debug("MainProvider.OnEditMessage: $data");
    editMessage(data);
  }

  Future<void> _handleOnDeleteMessage(data) async {
    //Log.debug("MainProvider.OnDeleteMessage: $data");
    deleteMessage(data);
  }

  Future<void> _handleOnDeleteAllMessage(data) async {
    //Log.debug("MainProvider.OnDeleteAllMessage: $data");
    deleteAllMessages(data);
  }

  Future<void> _handleOnBusinessMessage(data) async {
    //Log.debug("_handleOnDeleteMessage: $data");
    print("Business-------------------");

    if (data["geoTag"] is GeoTag) {
      data["geoTag"] = (data["geoTag"] as GeoTag).toJson();
    } else {
      if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }
    }

    // if (data["replyMessage"] is ReplyData) {
    //   data["replyMessage"] = data["replyMessage"].toJson();
    // } else {
    //   if (data["replyMessage"] != null) {
    //     data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
    //   }
    // }

    if (data["replyMessage"] != null) {
      // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
      if (data["replyMessage"] is Map &&
          data["replyMessage"].containsKey("message") &&
          data["replyMessage"]["message"] is Map &&
          data["replyMessage"]["message"].containsKey("message")) {
        // Extract the innermost 'message' object
        data["replyMessage"]["message"] =
            data["replyMessage"]["message"]["message"];
      }

      // Convert the 'replyMessage' to a ReplyData object if it's not already
      if (data["replyMessage"] is Map) {
        data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
      } else if (data["replyMessage"] is ReplyData) {
        data["replyMessage"] = data["replyMessage"].toJson();
      }
    }
    if (data["reaction"] != null) {
      print("In Inner Reaction-------------- business------------");
      data["reaction"] = (data["reaction"] as List)
          .map((e) => ReactionData.fromJson(e))
          .toList();
    }

    if (data["id"] == null) {
      data["id"] = data["mId"];
    } else if (data["mId"] == null) {
      data["mId"] = data["id"];
    }

    Message message = Message.fromJson(data)
        .copyWith(readStatus: drift.Value(ReadStatus.deliver.index));

    if (message.convType == ConvType.business.index + 1) {
      //var hasConversation = await database.getBusinessConversationByChatId(message.chatId ?? "").getSingleOrNull();
      var hasConversation1 =
          database.getBusinessConversationByChatId(message.chatId ?? "");
      //Log.debug("GetConversation: ${hasConversation1.get()}");
      var conversationData = await hasConversation1.get();

      // if (conversationData == null) {
      if (conversationData.isEmpty) {
        socket.emitWithAck("getBusinessConversation",
            data: {"chatId": message.chatId}, handler: (data) async {
          //Log.debug("MainProvider.createConversation: $data");

          data["senderId"] = pref.userData?.id;
          data["business"] = Business.fromJson(data["business"]);
          data["user"] = ChatUser.fromJson(data["user"]);
          if (data["employee"] != null) {
            // data["employee"] = ChatUser.fromJson(data["employee"]);
            data["employee"] = (data["employee"] as List)
                .map((e) => ChatUser.fromJson(e))
                .toList();
          }

          if (data["createdDate"] == 0) {
            data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
          }

          if (data["updatedDate"] == 0) {
            data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
          }

          data["id"] = data["chatId"];

          Conversation conversation = Conversation.fromJson(data);
          print(
              "${conversation},converstaionssssssssssssssssssssssssssssssssssssssssssssss");

          await database.insertConversation(conversation);
          socket.join([conversation.chatId ?? ""]);
          _insertChatMessage(message, conversationData: conversation);
        });
      } else {
        _insertChatMessage(message, conversationData: conversationData.first);
      }
    }
    getInboxDetails();
  }

  Future<void> _handleOnGroupMessage(data) async {
    //Log.debug("_handleOnGroupMessage.Message: $data");
    print('======================<><>>>>>> INNN ::$data');
    if (data["geoTag"] is GeoTag) {
      data["geoTag"] = data["geoTag"].toJson();
    } else {
      if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }
    }

    // if (data["replyMessage"] is ReplyData) {
    //   data["replyMessage"] = data["replyMessage"].toJson();
    // } else {
    //   if (data["replyMessage"] != null) {
    //     data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
    //   }
    // }
    if (data["replyMessage"] != null) {
      // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
      if (data["replyMessage"] is Map &&
          data["replyMessage"].containsKey("message") &&
          data["replyMessage"]["message"] is Map &&
          data["replyMessage"]["message"].containsKey("message")) {
        // Extract the innermost 'message' object
        data["replyMessage"]["message"] =
            data["replyMessage"]["message"]["message"];
      }

      // Convert the 'replyMessage' to a ReplyData object if it's not already
      if (data["replyMessage"] is Map) {
        data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
      } else if (data["replyMessage"] is ReplyData) {
        data["replyMessage"] = data["replyMessage"].toJson();
      }
    }

    if (data["reaction"] != null) {
      print("In Inner Reaction--------------- Group-----------");
      data["reaction"] = (data["reaction"] as List)
          .map((e) => ReactionData.fromJson(e))
          .toList();
    }

    if (data["id"] == null) {
      print('======================<><>>>>>> ID NULL');
      data["id"] = data["mId"];
    } else if (data["mId"] == null) {
      data["mId"] = data["id"];
    }
    print('======================<><>>>>>> Data mid : ${data['mId']}');

    Message message = Message.fromJson(data)
        .copyWith(readStatus: drift.Value(ReadStatus.deliver.index));
    print(
        "{$message},_insertChatMessage88888888888888888888888888888888messageeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
    if (message.msgType == 7) {
      AddRemoveMemberData addRemoveMemberData =
          AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));
      print(
          "${message} insert Message _handleOnGroupMessage ---------------------------");
      //Log.debug("GetAddRemoveMemberData: ${addRemoveMemberData.toJson()}");
      _insertChatMessage(message);
      // var hasConversation = await database.getGroupConversation(pref.userData?.id, message.receiverId).getSingleOrNull();
      var hasConversation1 =
          database.getGroupConversation(pref.userData?.id, message.receiverId);
      //Log.debug("GetConversation: ${hasConversation1.get()}");
      var grpConversationData = await hasConversation1.get();
      // //Log.debug("GetConversationDataFromAddRemove: ${hasConversation?.toJson()}");
      bool isActive = false;

      // if (hasConversation != null) {
      if (grpConversationData.isNotEmpty) {
        // List<ChatUser>? membersList = List<ChatUser>.from(hasConversation.members ?? []);
        List<ChatUser>? membersList =
            List<ChatUser>.from(grpConversationData[0].members ?? []);
        if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
          membersList.removeWhere((element) {
            return element.id == addRemoveMemberData.actionUserId;
          });
          isActive = true;
        } else if (addRemoveMemberData.type ==
            GroupAction.someOneRemoveMe.value) {
          //Log.debug("SomeoneRemoveMeFromGroup");
          membersList.removeWhere((element) {
            return element.id == addRemoveMemberData.affectedUserId;
          });

          isActive = addRemoveMemberData.affectedUserId != pref.userData?.id;
          if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
            Singletons.I.eventBus.fire(AppConstants.removeFromGroup, true);
          }
        } else if (addRemoveMemberData.type == GroupAction.someOneAddMe.value) {
          //Log.debug("AddUserInGroup");
          membersList.add(ChatUser(
              id: addRemoveMemberData.affectedUserId,
              name: addRemoveMemberData.affectedUserDetail));
          isActive = true;
          if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
            Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
          }
        }

        /*var conversationData = addRemoveMemberData.type == 2
            ? await database.getGroupConversationDeActive(pref.userData?.id, grpConversationData[0].groupId).getSingleOrNull()
            : await database.getGroupConversation(pref.userData?.id, grpConversationData[0].groupId).getSingleOrNull();
        //Log.debug("GetConversation: ${conversationData?.toJson()}");
        conversationData = conversationData?.copyWith(id: conversationData.id, members: drift.Value(membersList), active: drift.Value(isActive));
        //Log.debug("GetUpdatedConversation: ${conversationData?.toJson()}");

        if (conversationData != null) {
          await database.insertConversation(conversationData);
        }*/

        var conversationData = addRemoveMemberData.type == 2
            ? database.getGroupConversationDeActive(
                pref.userData?.id, grpConversationData[0].groupId)
            : database.getGroupConversation(
                pref.userData?.id, grpConversationData[0].groupId);

        var data = await conversationData.get();
        if (data.isNotEmpty) {
          //Log.debug("GetConversation: ${data[0].toJson()}");
          var conversationData1 = data[0].copyWith(
              id: data[0].id,
              members: drift.Value(membersList),
              active: drift.Value(isActive));
          //Log.debug("GetUpdatedConversation: ${conversationData1.toJson()}");
          await database.insertConversation(conversationData1);
        }
      } else {
        createGrpConversation(message);
        if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
          Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
        }
      }
    } else {
      print(
          "${message.convType} message.convTypemessage.convType------------------------------");
      if (message.convType == ConvType.group.index + 1) {
        var hasConversation1 = database.getGroupConversation(
            pref.userData?.id, message.receiverId);
        //Log.debug("GetConversation: ${hasConversation1.get()}");
        var data = await hasConversation1.get();
        for (var element in data) {
          //Log.debug("GetConversationElement: ${element.toJson()}");
        }

        /*var hasConversation = await database.getGroupConversation(pref.userData?.id, message.receiverId).getSingleOrNull();

        if (hasConversation == null) {
          createGrpConversation(message);
        } else {
          _insertChatMessage(message);
        }*/
        if (data.isEmpty) {
          createGrpConversation(message);
        } else {
          print(
              "${message} message in Insert Message--------------------------------------------------------------------");
          _insertChatMessage(message);
        }
      }
    }
    // getInboxDetails();
  }

  void createGrpConversation(Message message) {
    socket.emitWithAck("createGroupConversation", data: {
      "userId": pref.userData?.id,
      "groupId": message.receiverId ?? message.groupId,
      "type": message.convType
    }, handler: (data) async {
      //Log.debug("MainProvider.createConversation: $data");

      data["senderId"] = pref.userData?.id;
      data["groupData"] = Group.fromJson(data["groupData"]);
      if (data["members"] != null) {
        data["members"] =
            (data["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }
      if (data["admins"] != null) {
        data["admins"] =
            (data["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }
      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }
      Conversation conversation = Conversation.fromJson(data);

      await database.deleteGroup(conversation.chatId);
      await database.insertConversation(conversation);
      socket.join([conversation.chatId ?? ""]);
      _insertChatMessage(message);
    });
  }

  Future<void> _insertChatMessage(Message message,
      {Conversation? conversationData}) async {
    print(
        "InsertMessageJson----------------------------------------------------: ${message.toJson()}");
    await database.insertMessage(message);

    if (message.msgType == 7) {
      Singletons.I.eventBus.fire("message", message);
      return;
    }

    DateTime currentTime;
    //* Get the current UTC time and set it in the currentTime variable
    currentTime = await setCurrentTime();

    if (message.convType == 2 || message.convType == 3) {
      socket.emit("messageStatus", {
        "mId": message.id,
        "event": "delivered",
        "chatId": message.chatId,
        "type": message.convType,
        "from": pref.userData?.id,
        "time": currentTime.millisecondsSinceEpoch
      });
    } else {
      socket.emit("messageStatus", {
        "to": message.senderId,
        "mId": message.id,
        "event": "delivered",
        "chatId": message.chatId,
        "type": message.convType,
        "from": pref.userData?.id,
        "time": currentTime.millisecondsSinceEpoch
      });
    }

    Singletons.I.eventBus.fire("message", message);

    ChatUser chatUser = ChatUser(
        id: message.senderId ?? "",
        name: message.userName ?? "",
        image: message.userPhoto ?? "");
    if (chatUser.id.isNotEmpty) {
      print(ConvType.user.index + 1);
      print("ConvType.user.index + 1---------------------");
      if (message.convType == ConvType.user.index + 1) {
        print(
            "message-----------------------------------------------------------------");
        await database.updateConversation(chatUser);
      } else {
        print(
            "else!!!!!!-----------------------------------------------------------------");
        if (conversationData?.user?.id == chatUser.id) {
          await database.updateBusinessUserConversation(
              chatUser, message.chatId ?? "");
        }
      }
      Singletons.I.eventBus.fire("updateProfile", chatUser);
    }
  }

  Future<void> _handleOfflineData(element) async {
    //Log.debug("MainProvider._handleOfflineData: $element");
    var data = jsonDecode(element);
    print(
        "${data},_handleOfflineData-----------------------------------dataaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

    switch (data["syncType"]) {
      case "SYNC_EDIT_MESSAGE":
        editMessage(data);
        break;
      case "SYNC_DELETE_MESSAGE":
        deleteMessage(data);
        break;
      case "SYNC_DELETE_ALL_CHAT":
        deleteAllMessages(data);
        break;
      case "SYNC_CLOSE_CONVERSATION":
        _handleCloseConversation(data);
        break;
      case "SYNC_ASSIGN_CONVERSATION":
        _handleAssignBusinessConversation(data);
        break;
      case "SYNC_REACTION_MESSAGE":
        _reactionMessage(data);
        break;
      case "SYNC_MESSAGE":
        print("${data["convType"]} data[--------]");
        if (data["convType"] == 2) {
          await _handleOnBusinessMessage(data);
        } else if (data["convType"] == 3) {
          await _handleOnGroupMessage(data);
        } else {
          await _handleOnMessage(data);
        }

        break;
      case "SYNC_MESSAGE_STATUS":
        await _handleMessageStatus(data);
        break;
    }
  }

  Future<void> _handleUpdateProfile(data) async {
    //Log.debug("MainProvider._handleUpdateProfile: $data");

    ChatUser chatUser = ChatUser.fromJson(data);

    await database.updateConversation(chatUser);
    Singletons.I.eventBus.fire("updateProfile", chatUser);
  }

  Future<void> _handleUpdateBusinessProfile(data) async {
    //Log.debug("MainProvider._handleUpdateBusinessProfile: $data");
    Business chatUser = Business.fromJson(data["data"]);

    await database.updateBusinessConversation(chatUser);
    Singletons.I.eventBus.fire("updateBusinessProfile", chatUser);
  }

  void _handleOnlineStatus(data) {
    Singletons.I.eventBus.fire("online", data);
  }

  void _handleTypingStatus(data) {
    Singletons.I.eventBus.fire("typing", data);
  }

  Future<void> _handleMessageStatus(data) async {
    var event = data["event"];
    //Log.debug("GetMessageStatus: $data");
    print('1234567890=====================>> > > > Message Status ${data}');
    print(
        '1234567890=====================>> > > > Message Event ${data["event"]}');

    switch (event) {
      case "readMessage":
        // Log.error("_handleMessageStatus >>>>>");

        var mId = data["mId"];
        //Log.debug("GetReadMessageID: $mId");
        if (mId != null) {
          var messageData = await database.getMessageData(mId);
          //Log.debug("GetReadMessageData: ${messageData.toJson()}");

          var from = data["from"];
          var time = data["time"];

          if (messageData.readDetails?.containsKey(from) ?? false) {
            messageData.readDetails?[from] = time;
            await database.readMessageData(data, messageData.readDetails ?? {});
          } else {
            await database.readMessage(data);
          }
        }
        break;
      case "readAllMessages":
        //Log.error("readAllMessages >>>>");

        var chatId = data["chatId"];
        var type = data["type"];
        var businessUserId = data["businessUserId"];
        var from = data["from"];
        var time = data["time"];

        print('======+_+++++ = > Type : ${type}');

        if (type == 2) {
          /* var inboxDetails = await database.getBusinessConversationByChatId(chatId ?? "").getSingleOrNull();

          if ((inboxDetails?.employee ?? []).where((element) => element.id == from).isEmpty && inboxDetails?.businessUserId != from) {
            if (businessUserId == pref.userData?.id) {
              // senderId != pref.userData?.id
              await database.readAllMessagesByUser(chatId, pref.userData?.id ?? "");
            } else {
              // senderId == businessUserId
              await database.readAllMessagesByBusiness(chatId, businessUserId);
            }
          }*/

          var hasConversation1 =
              database.getBusinessConversationByChatId(chatId ?? "");
          //Log.debug("GetConversation: ${hasConversation1.get()}");
          var data = await hasConversation1.get();

          if (data.isNotEmpty) {
            /*if ((data[0].employee ?? []).where((element) => element.id == from).isEmpty && data[0].businessUserId != from) {
              if (businessUserId == pref.userData?.id) {
                // senderId != pref.userData?.id
                await database.readAllMessagesByUser(chatId, pref.userData?.id ?? "");
              } else {
                // senderId == businessUserId
                await database.readAllMessagesByBusiness(chatId, businessUserId);
              }
            }*/

            if (businessUserId != from &&
                (data[0].employee ?? [])
                    .where((element) => element.id == from)
                    .isEmpty) {
              //Log.debug("ReadByUser");
              await database.readAllMessagesByUser(chatId, from);
            } else if ((data[0].employee ?? [])
                    .where((element) => element.id == pref.userData?.id)
                    .isEmpty &&
                businessUserId == from) {
              //Log.debug("ReadByBusinessOwner");
              await database.readAllMessagesByBusinessOwner(
                  chatId: chatId, customerId: pref.userData?.id ?? "");
            } else if ((data[0].employee ?? [])
                    .where((element) => element.id == from)
                    .isNotEmpty &&
                businessUserId != pref.userData?.id) {
              //Log.debug("ReadByEmployee");
              await database.readAllMessagesByBusinessOwner(
                  chatId: chatId, customerId: pref.userData?.id ?? "");
            } else if ((data[0].employee ?? [])
                    .where((element) => element.id == from)
                    .isNotEmpty ||
                businessUserId == from) {
              //Log.debug("ReadByBusinessOwnerOrEmployee");
              await database.readAllMessagesByBusinessEmployee(
                  chatId: chatId,
                  employeeId: pref.userData?.id ?? "",
                  businessOwnerId: from);
            }
          }
        } else if (type == 3) {
          await database.readAllMessagesByChatId(
              pref.userData?.id ?? "", chatId, data["from"], time);
        } else {
          print('======+_+++++ = > Inn');
          await database.readAllMessages(pref.userData?.id ?? "", chatId, time);
          // await database.readAllMessagesData(from, time);
        }

        break;
      case "delivered":
        var mId = data["mId"];
        var from = data["from"];
        var time = data["time"];

        //  Log.success("DATA : $data");
        //   Log.success("DATA : $mId");

        if (mId != null) {
          var messageData = await database.getMessageData(mId);

          if (messageData.deliveryDetails?.containsKey(from) ?? false) {
            messageData.deliveryDetails?[from] = time;
            await database.messageDeliveredData(
                data, messageData.deliveryDetails ?? {});
          } else {
            await database.messageDelivered(data);
          }
        }
        break;
    }
    if (event != null) {
      Singletons.I.eventBus.fire(event, data);
    }
  }

  void _handleOnlineStatuses(data) {
    Singletons.I.eventBus.fire("onlineStatuses", data);
  }

  Future<void> _handleOnBlockUnblock(data) async {
    await database.updateBlockStatus(data);
    Singletons.I.eventBus.fire("blockUnblock", data);
  }

  Future<void> _handleOnRequestLocation(data) async {
    //Log.debug("GetLocationRequest: $data");
    if ((pref.userData?.permissions?.location.notShared ?? false)) {
      socket.emit("submitLocation",
          {"to": data["from"], "from": data["to"], "location": null});
    } else {
      socket.emit("submitLocation", {
        "to": data["from"],
        "from": data["to"],
        "location": pref.geoTag?.toJson()
      });
    }
  }

  Future<void> _handleOnSubmitLocation(data) async {
    //Log.debug("GetLocationSubmit: $data");

    if (data["location"] != null) {
      Singletons.I.eventBus.fire("submitLocation", data);
    } else {
      Singletons.I.eventBus.fire("submitLocationNotFound", data);
    }
  }

  Future<void> _handleAssignBusinessConversation(data) async {
    //Log.debug("_handleAssignBusinessConversation: $data");
    //Log.debug("_handleAssignBusinessConversation: ${data["newEmployee"]}");
    ChatUser employeeData = ChatUser.fromJson(data["newEmployee"]);
    List<Message> lastMessageList = [];
    data["senderId"] = pref.userData?.id;

    if (data["business"] is Business) {
      data["business"] = data["business"].toJson();
    } else {
      if (data["business"] != null) {
        data["business"] = Business.fromJson(data["business"]);
      }
    }

    if (data["user"] is ChatUser) {
      data["user"] = data["user"].toJson();
    } else {
      if (data["user"] != null) {
        data["user"] = ChatUser.fromJson(data["user"]);
      }
    }

    if (data["employee"] != null) {
      // data["employee"] = ChatUser.fromJson(data["employee"]);
      data["employee"] =
          (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
    }

    if (data["messages"] != null) {
      //Log.debug("GetBusinessMessage: ${data["messages"]}");

      for (var element in (data["messages"] as List)) {
        element["id"] = element["_id"];
        element["createdDate"] = element["createdAt"];
        element["updatedDate"] = element["updatedAt"];

        if (element["geoTag"] is GeoTag) {
          element["geoTag"] = element["geoTag"].toJson();
        } else {
          if (element["geoTag"] != null) {
            element["geoTag"] = GeoTag.fromJson(element["geoTag"]);
          }
        }

        lastMessageList.add(Message.fromJson(element));
      }
    }

    if (data["createdDate"] == 0) {
      data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
    }

    if (data["updatedDate"] == 0) {
      data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
    }

    Conversation conversation = Conversation.fromJson(data);
    await database.updateConversationForEmployee(conversation);

    var hasConversation1 =
        database.getBusinessConversationByChatId(conversation.chatId ?? "");
    //Log.debug("GetConversation: ${hasConversation1.get()}");
    var conversationData = await hasConversation1.get();

    // if (conversationData == null) {
    if (conversationData.isEmpty) {
      socket.emitWithAck("getBusinessConversation",
          data: {"chatId": conversation.chatId}, handler: (data) async {
        //Log.debug("MainProvider.createConversation: $data");

        data["senderId"] = pref.userData?.id;
        data["business"] = Business.fromJson(data["business"]);
        data["user"] = ChatUser.fromJson(data["user"]);
        if (data["employee"] != null) {
          // data["employee"] = ChatUser.fromJson(data["employee"]);
          data["employee"] = (data["employee"] as List)
              .map((e) => ChatUser.fromJson(e))
              .toList();
        }

        if (data["createdDate"] == 0) {
          data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (data["updatedDate"] == 0) {
          data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        data["id"] = data["chatId"];

        Conversation conversation = Conversation.fromJson(data);
        await database.insertConversation(conversation);
        if (lastMessageList.isNotEmpty) {
          await addLastMessage(lastMessageList);
        }
        socket.join([conversation.chatId ?? ""]);
        var message = getMessage(conversation, employeeData);
        _insertChatMessage(message);
      });
    } else {
      await database.updateConversationForEmployee(conversation);
      var message = getMessage(conversation, employeeData);
      _insertChatMessage(message);
    }
    socket.join([conversation.chatId ?? ""]);
  }

  Future<void> addLastMessage(List<Message> lastMessageList) async {
    for (var element in lastMessageList) {
      await _insertChatMessage(element);
    }
  }

  Message getMessage(Conversation conversation, ChatUser employeeData) {
    final uniqueId = const Uuid().v4();
    var message = Message(
        id: uniqueId,
        mId: uniqueId,
        // message: jsonEncode(employeeData),
        message: conversation.businessUserId == pref.userData?.id
            ? "you added ${employeeData.name} to this conversation "
            : employeeData.id == pref.userData?.id
                ? "${conversation.business?.name} added you to this conversation"
                : "${conversation.business?.name} added ${employeeData.name} to this conversation",
        msgType: MessageType.assignEmployee.index + 1,
        businessId: conversation.business?.id,
        businessUserId: conversation.businessUserId,
        convType: ConvType.business.index + 1,
        chatId: conversation.chatId,
        readStatus: ReadStatus.pending.index,
        deletedStatus: 0,
        senderId: pref.userData?.id,
        // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    return message;
  }

  Future<void> _handleOpenConversation(data) async {
    await database.openConversation(data["chatId"]);
    Singletons.I.eventBus.fire("openConversation", data);
  }

  Future<void> _handleCloseConversation(data) async {
    await database.closeConversation(data["chatId"]);
    Singletons.I.eventBus.fire("closeConversation", data);
  }

  Future<void> syncGroups() async {
    var ids = await database.getGroups().get();
    socket.emitWithAck("groupConversation", data: {
      "userId": pref.userData?.id,
      "ids": ids.where((element) => element != null).toList()
    }, handler: (data) {
      //Log.debug("MainProvider._connectSocket: groupConversation $data");

      var offlineData = data as List;

      //Log.debug(offlineData.length);

      Future.wait(offlineData.map((e) async {
        //Log.debug("GetSyncGrpData: ${e["groupId"]}, ${e["groupData"]}");
        //Log.debug("GetSyncGrpData: ${e["groupId"]}, ${e["groupData"]["private"]}");
        if (e == null) return false;
        e["groupData"] = Group.fromJson(e["groupData"]);

        if (e["createdDate"] == 0) {
          e["createdDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (e["updatedDate"] == 0) {
          e["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (e["members"] != null) {
          e["members"] =
              (e["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
        }
        if (e["admins"] != null) {
          e["admins"] =
              (e["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
        }

        Conversation conversation = Conversation.fromJson(e);

        //Log.debug(conversation.groupId);
        //Log.debug(conversation.groupData?.name);
        //Log.debug(conversation.groupData?.description);

        await database.insertConversation(conversation);
        socket.join([conversation.chatId ?? ""]);
        return true;
      }));
    });
  }

  Future<void> readChatAllNotification() async {
    if (Singletons.I.pref.isLogin) {
      processData<dynamic>(
          _userRepository.readAllNotificationByType([
            NotificationType.PERSONAL_MESSAGE.value.toString(),
            NotificationType.GROUP_MESSAGE.value.toString(),
            NotificationType.BUSINESS_MESSAGE.value.toString(),
            NotificationType.TRACE_USER_LIVE_LOCATION.value.toString(),
            NotificationType.TRACE_USER_WANT_LIVE_LOCATION.value.toString(),
          ].join(',')),
          onSuccess: (response) async {},
          onLoading: (isLoading) => false);
    }
  }

  Future<void> _reactionMessage(data) async {
    print('=====================+>>>> INN');
    //Log.debug("MainProvider.GetReactionMessageData: $data");

    if (data["id"] == null) {
      data["id"] = data["mId"];
    } else if (data["mId"] == null) {
      data["mId"] = data["id"];
    }

    if (data["geoTag"] is GeoTag) {
      data["geoTag"] = data["geoTag"].toJson();
    } else {
      if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }
    }

    // if (data["replyMessage"] is ReplyData) {
    //   data["replyMessage"] = data["replyMessage"].toJson();
    // } else {
    //   if (data["replyMessage"] != null) {
    //     data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
    //   }
    // }
    if (data["replyMessage"] != null) {
      // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
      if (data["replyMessage"] is Map &&
          data["replyMessage"].containsKey("message") &&
          data["replyMessage"]["message"] is Map &&
          data["replyMessage"]["message"].containsKey("message")) {
        // Extract the innermost 'message' object
        data["replyMessage"]["message"] =
            data["replyMessage"]["message"]["message"];
      }

      // Convert the 'replyMessage' to a ReplyData object if it's not already
      if (data["replyMessage"] is Map) {
        data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
      } else if (data["replyMessage"] is ReplyData) {
        data["replyMessage"] = data["replyMessage"].toJson();
      }
    }

    if (data["reaction"] == null) {
      data["reaction"] = data["reaction"];
    }
    print("${data["reaction"]} data[" "]--------------");
    if (data["reaction"] != null) {
      data["reaction"] = (data["reaction"] as List)
          .map((e) => ReactionData.fromJson(e))
          .toList();
    }

    //Log.debug("GetReactionObject: ${data["reaction"]}");

    print('=====================+>>>> readStatus : ${data['readStatus']}');
    print('=====================+>>>> data : ${data}');

    Message message = Message.fromJson(data)
        .copyWith(readStatus: drift.Value(data['readStatus'])
            // drift.Value(ReadStatus.deliver.index)
            );

    print('=====================+>>>> message : $message');
    var reactionList = List<ReactionData>.from(message.reaction ?? []);
    print('=====================+>>>> Get');
    var dbMessage = await database.getMessageData(message.id);

    print('=====================+>>>> readStatus M: ${message.readStatus}');
    var messageData = dbMessage.copyWith(
      reaction: drift.Value(reactionList),
      readStatus: drift.Value(message.readStatus),
    );

    //Log.debug("GetReactionMessageData: ${messageData.toJson()}");
    database.insertMessage(messageData);
    /*if (messageData.senderId == Singletons.I.pref.userData?.id && (data["reaction"] as List<ReactionData>).isNotEmpty) {
      var newMessageData = messageData.copyWith(
        id: const Uuid().v4(),
        message: drift.Value("reacted ${(data["reaction"] as List<ReactionData>).last.reactionEmoji} to your message"),
        readStatus: drift.Value(ReadStatus.deliver.index),
        msgType: drift.Value(MessageType.localReactionMessage.index + 1),
      );
      database.insertMessage(newMessageData);
    } else {
      //Log.debug("DeleteReactionMessage");
      database.deleteReactionMessage(13);
    }*/
    Singletons.I.eventBus.fire("reactionMessage", messageData);
  }

  Future<void> editMessage(data) async {
    //Log.debug("GetDataId: ${data["id"]}");
    //Log.debug("GetDataMessageId: ${data["mId"]}");
    print(
        "${data},editMessageeditMessageeditMessage-----------------------------------");
    if (data["geoTag"] is GeoTag) {
      data["geoTag"] = data["geoTag"].toJson();
    } else {
      if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }
    }

    // if (data["replyMessage"] is ReplyData) {
    //   data["replyMessage"] = data["replyMessage"].toJson();
    // } else {
    //   if (data["replyMessage"] != null) {
    //     data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
    //   }
    // }
    if (data["replyMessage"] != null) {
      // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
      if (data["replyMessage"] is Map &&
          data["replyMessage"].containsKey("message") &&
          data["replyMessage"]["message"] is Map &&
          data["replyMessage"]["message"].containsKey("message")) {
        // Extract the innermost 'message' object
        data["replyMessage"]["message"] =
            data["replyMessage"]["message"]["message"];
      }

      // Convert the 'replyMessage' to a ReplyData object if it's not already
      if (data["replyMessage"] is Map) {
        data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
      } else if (data["replyMessage"] is ReplyData) {
        data["replyMessage"] = data["replyMessage"].toJson();
      }
    }

    if (data["reaction"] == null) {
      data["reaction"] = data["reaction"];
    }
    if (data["reaction"] != null) {
      data["reaction"] = (data["reaction"] as List)
          .map((e) => ReactionData.fromJson(e))
          .toList();
    }

    if (data["id"] == null) {
      data["id"] = data["mId"];
    } else if (data["mId"] == null) {
      data["mId"] = data["id"];
    }

    //Log.debug("GetMessagesIds: ${data["id"]}, ${data["mId"]}");

    /*var newMessage = await database.getMessageData(data["id"],mId: data["mId"]);
    //Log.debug("GetAddedMessageData: ${newMessage.toJson()}");*/

    Message message = Message.fromJson(data)
        .copyWith(readStatus: drift.Value(ReadStatus.deliver.index));

    //Log.debug("GetOldMessagesIds: ${message.id}, ${message.mId}");
    var messageString = message.message;
    if (message.convType == ConvType.group.index + 1) {
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      messageString = groupTextMessageData.message ?? "";
    } else {
      messageString = message.message ?? "";
    }

    var messageData = message.copyWith(
      message: drift.Value(messageString),
      isSelected: const drift.Value(0),
      isEdited: const drift.Value(true),
    );
    inspect(messageData);
    print(
        "${messageData.message},messagemessagemessagemessage-----------------------------------");
    database.updateMessage(messageData);

    Singletons.I.eventBus.fire("editMessage", messageData);
  }

  Future<void> deleteMessage(data) async {
    var mId = data["mId"];
    var messageData = await database.getMessageData(mId);
    //Log.debug("GetDeleteMessageData: ${messageData.toJson()}");
    if ((messageData.deletedStatus ?? 0) == 0) {
      messageData = messageData.copyWith(
        deletedStatus: drift.Value(DeleteStatus.deleteForEveryOne.index),
        message: drift.Value(messageData.message),
      );
    }
    database.updateMessage(messageData);
    Singletons.I.eventBus.fire("deleteMessage", messageData);
  }

  Future<void> deleteAllMessages(data) async {
    if (data["groupId"] != null) {
      var groupId = data["groupId"];
      await database.deleteGroupMessages(groupId);
      Singletons.I.eventBus.fire("deleteAllMessage", groupId);
    }
  }

  Future<void> getFailMessageList() async {
    var failMessageList = await database.getAllFailMessages(
      pendingStatus: ReadStatus.pending.index,
      failStatus: ReadStatus.fail.index,
      userId: pref.userData?.id ?? "",
    );
    //Log.debug("GetFailMessageListFromMain: ${failMessageList.length}");
    print(
        "${failMessageList},getFailMessageList _handleOfflineData-------------------------------");
    if (failMessageList.isNotEmpty) {
      for (var message in failMessageList) {
        message = message.copyWith(
          readStatus: drift.Value(ReadStatus.sent.index),
          createdDate: drift.Value(DateTime.now()),
          updatedDate: drift.Value(DateTime.now()),
        );
        sendMessage(message);
      }
    }
  }

  void sendMessage(Message message) {
    var eventName = "";
    if (message.convType == ConvType.user.index + 1) {
      eventName = "message";
    } else if (message.convType == ConvType.group.index + 1) {
      eventName = "groupMessage";
    } else if (message.convType == ConvType.business.index + 1) {
      eventName = "businessMessage";
    }

    socket.emitWithAck(eventName, data: message.toJson(),
        handler: (data) async {
      // Log.success("ACK_MESSAGE: $data");
      message =
          message.copyWith(readStatus: drift.Value(ReadStatus.sent.index));
      await database.insertMessage(message);
      Singletons.I.eventBus.fire(AppConstants.sendFailMessage, message);
    });
  }

  Future<void> checkLocationPermission() async {
    var isPermissionGranted =
        await PermissionHelper.location(context).checkPermissionGranted();
    if (isPermissionGranted) {
      getContinueLocation();
    }
  }

  void getContinueLocation() {
    pref.isLocationTimerStart = true;
    //Log.debug("getContinueLocationCalled");

    Timer.periodic(const Duration(minutes: 5), (Timer timer) async {
      if (!(pref.userData?.permissions?.location.notShared ?? false) &&
          pref.isForeground &&
          pref.isLogin /* && !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
        Position position = await Geolocator.getCurrentPosition();
        var newLongitude = position.longitude;
        var newLatitude = position.latitude;

        double distance = calculateDistance(
          latitude,
          longitude,
          newLatitude,
          newLongitude,
        );

        ////Log.debug("GetContinueLocation: $newLatitude, $newLongitude, Distance: $distance, Time: ${DateTime.now()}");

        if (distance >= 0.5) {
          if (!(pref.userData?.permissions?.location.notShared ??
              false) /*&& Platform.isIOS*/) {
            latitude = newLatitude;
            longitude = newLongitude;

            /// Call new location API
            await getAndSaveGeoTag(
                latitude: newLatitude, longitude: newLongitude);
            liveLocationInterval(latitude: latitude, longitude: longitude);
          }
        }
      }
    });
  }

  void liveLocationInterval({double? latitude, double? longitude}) {
    // if (!(pref.userData?.permissions?.location.notShared ?? false)) {
    if (!(pref.userData?.permissions?.location.notShared ??
        false) /*&& !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
      var locationInterval = LocationIntervalRequest(
          location: LocationInterval(
              latitude: latitude ?? this.latitude,
              longitude: longitude ?? this.longitude),
          address: pref.geoTag?.name);
      processData(
        _authRepository.liveLocationInterval(locationInterval),
        showLoading: false,
        showErrorMsg: false,
        onSuccess: (data) async {
          // submitLocation();
        },
      );
    }
  }

  getLoginUserProfile() {
    processData<UserData>(_authRepository.getUserProfile(),
        showLoading: false,
        onSuccess: (data) {
          pref.userData = data;
        },
        showErrorMsg: true,
        onFailure: (exception) {
          // if (exception is UnauthorizedException) {
          //Navigator.of(context).pushReplacementNamed(LoginView.routeName);
          // }
          notifyListeners();
        });
  }

  //* These below functions are to get data from the server if database is empty
  final ValueNotifier<bool> _isInProgress = ValueNotifier(false);
  ValueNotifier<bool> get inInProgress => _isInProgress;

  Future<void> fetchAndProcessChatData() async {
    if (_isInProgress.value) {
      print(
          ' fetchAndProcessChatData Operation is already in progress. Skipping this call.');
      return; // Exit early if the function is already in progress
    }

    _isInProgress.value = true; // Mark the function as in progress
    _isInProgress.notifyListeners();

    try {
      List<InboxDetails> list =
          await Singletons.I.database.getInboxDetails(pref.userData!.id!);
      List<String> personalConversationChatIds =
          List<String>.from(list.map((e) => e.chatId));

      List<InboxDetails> listGroups =
          await Singletons.I.database.getGroupInboxDetails(pref.userData!.id!);
      List<String> groupConversationChatIds =
          List<String>.from(listGroups.map((e) => e.chatId));

      List<InboxDetails> listBusiness = await Singletons.I.database
          .getBusinessInboxDetails(pref.userData!.id!);
      List<String> bussinessConversationChatIds =
          List<String>.from(listBusiness.map((e) => e.chatId));
      print('======>>>GOT Messages : Convo: $personalConversationChatIds');
      print('======>>>GOT Messages : Convo: $groupConversationChatIds');
      print('======>>>GOT Messages : Convo: $bussinessConversationChatIds');
      await processPersonalChats(personalConversationChatIds, list)
          .then((e) => print('======>>>GOT Messages : processPersonalChats'));
      await processGroupChats(groupConversationChatIds, listGroups)
          .then((e) => print('======>>>GOT Messages : processGroupChats'));
      await processBusinessChats(bussinessConversationChatIds, listBusiness)
          .then((e) => print('======>>>GOT Messages : processBusinessChats'));
      var chatIds = await database.getConversationReceivers();
      socket.join(chatIds);
      print('listChats ====>>>> ::$chatIds');
      await processOfflineSyncData()
          .then((e) => print('======>>>GOT Messages : processOfflineSyncData'));
      print('======>>>GOT Messages : ALL DONE');
    } catch (e) {
      print('======>>>Trying the GOT Messages but GOT THE ERROR : $e');
      _isInProgress.value = false;
      _isInProgress.notifyListeners();
    } finally {
      _isInProgress.value = false; // Mark the function as no longer in progress
      _isInProgress.notifyListeners();
    }
  }

  Future<void> processOfflineSyncData() async {
    final completer = Completer<void>();

    socket.emitWithAck("offlineSync", data: {"userId": pref.userData?.id},
        handler: (value) async {
      print(
          "${value} Offline Data Coming ----------------------------------------------------");
      //Log.debug("MainProvider._connectSocket: offlineSync $value");
      print(
          "{$value},mainprovideeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-------------------------------------");
      var offlineData = value as List<dynamic>;

      Map<String, List<dynamic>> groupedData =
          offlineData.groupBy((dynamic e) => jsonDecode(e)["syncType"]);
      // Log.debug("GetGroupData: $groupedData");

      print("${groupedData}000000000000000000000000000000");

      for (var element in (groupedData["SYNC_EDIT_MESSAGE"] ?? [])) {
        print(
            ",SYNC_EDIT_MESSAGE-----------------------------------------------------------------");
        var jElement = jsonDecode(element);

        var index = (groupedData["SYNC_MESSAGE"] ?? []).indexWhere(
            (messageElement) =>
                jsonDecode(messageElement)["id"] == jElement["mId"]);
        if (index != -1) {
          var jMessage = jsonDecode(groupedData["SYNC_MESSAGE"]?[index]);
          print("${jMessage["convType"]} jMessageconv-------------------");
          print("${ConvType.group.index + 1} ConvType.group.index + 1");

          jMessage["message"] = jElement["message"];
          jMessage["isEdited"] = true;
          print(" ${jElement["message"]}   jElement["
              "]------------------------------------Edit------------------");
          print(" ${jMessage["isEdited"]}   isEdited["
              "]------------------------------------Edit------------------");
          groupedData["SYNC_MESSAGE"]?[index] = jsonEncode(jMessage);

          print(
              "GetNewEditJsonMessageiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii: ${groupedData["SYNC_MESSAGE"]?[index]}");
        }
      }

      for (var element in (groupedData["SYNC_DELETE_MESSAGE"] ?? [])) {
        var jElement = jsonDecode(element);

        var index = (groupedData["SYNC_MESSAGE"] ?? []).indexWhere(
            (messageElement) =>
                jsonDecode(messageElement)["id"] == jElement["mId"]);
        if (index != -1) {
          var jMessage = jsonDecode(groupedData["SYNC_MESSAGE"]?[index]);

          jMessage["message"] = jElement["message"];
          jMessage["deletedStatus"] = DeleteStatus.deleteForEveryOne.index;

          groupedData["SYNC_MESSAGE"]?[index] = jsonEncode(jMessage);
        }
      }

      await Future.wait(
          (groupedData["SYNC_MESSAGE"] ?? []).reversed.map(_handleOfflineData));
      await Future.wait((groupedData["SYNC_MESSAGE_STATUS"] ?? [])
          .reversed
          .map(_handleOfflineData));
      await Future.wait((groupedData["SYNC_EDIT_MESSAGE"]?.reversed ?? [])
          .map(_handleOfflineData));
      await Future.wait(
          (groupedData["SYNC_DELETE_MESSAGE"] ?? []).map(_handleOfflineData));
      await Future.wait(
          (groupedData["SYNC_DELETE_ALL_CHAT"] ?? []).map(_handleOfflineData));
      await Future.wait((groupedData["SYNC_CLOSE_CONVERSATION"] ?? [])
          .map(_handleOfflineData));
      await Future.wait((groupedData["SYNC_ASSIGN_CONVERSATION"] ?? [])
          .map(_handleOfflineData));
      await Future.wait((groupedData["SYNC_REACTION_MESSAGE"] ?? [])
          .reversed
          .map(_handleOfflineData));
      completer.complete();
    });

    return completer.future;
  }

  Future<void> processPersonalChats(List<String> personalConversationChatIds,
      List<InboxDetails> listOfPersonalChats) async {
    final completer = Completer<void>();

    socket.emitWithAck(
      'listChats',
      data: {'userId': pref.userData?.id},
      handler: (data) async {
        final List<String> removedChatIds = [];
        for (int i = 0; i < listOfPersonalChats.length; i++) {
          var chat = listOfPersonalChats[i];

          // Check if any object in data matches both senderId and receiverId
          bool isMatch = data.any((entry) =>
              (entry['senderId'] == chat.senderId &&
                  entry['receiverId'] == chat.receiverId) ||
              (entry['senderId'] == chat.receiverId &&
                  entry['receiverId'] == chat.senderId));

          // If no match is found, mark the chat for removal
          if (!isMatch) {
            removedChatIds.add(chat.chatId);
          }
        }
        personalConversationChatIds
            .removeWhere((chat) => removedChatIds.contains(chat));
        print('Removed chat ids: $removedChatIds');
        for (var i = 0; i < removedChatIds.length; i++) {
          final InboxDetails element = listOfPersonalChats
              .firstWhere((e) => e.chatId == removedChatIds[i]);
          await database.deleteMessages(
              pref.userData!.id!, element.user?.id ?? "");
          await database.deleteConversation(element.chatId);
        }
        for (var i = 0; i < data.length; i++) {
          await _processChatData(data[i], personalConversationChatIds);
        }
        completer.complete();
      },
    );

    return completer.future;
  }

  Future<void> processGroupChats(List<String> groupConversationChatIds,
      List<InboxDetails> listOfGroups) async {
    final completer = Completer<void>();

    socket.emitWithAck(
      'groupListChats',
      data: {'userId': pref.userData?.id},
      handler: (data) async {
        final List<String> serverChatIds =
            List<String>.from(data.map((e) => e['chatId']).toList());
        final List<String> removedChatIds = [];
        groupConversationChatIds.removeWhere((element) {
          if (!serverChatIds.contains(element)) {
            removedChatIds.add(element);
            return true;
          } else {
            return false;
          }
        });
        print('Removed chat ids: $removedChatIds');
        for (var i = 0; i < removedChatIds.length; i++) {
          final InboxDetails element =
              listOfGroups.firstWhere((e) => e.chatId == removedChatIds[i]);
          await database.deleteGroupMessages(element.groupData?.id ?? "");
          await database.deleteConversation(removedChatIds[i]);
        }
        for (var i = 0; i < data.length; i++) {
          await _processGroupChatData(data[i], groupConversationChatIds);
        }
        completer.complete();
      },
    );

    return completer.future;
  }

  Future<void> processBusinessChats(List<String> bussinessConversationChatIds,
      List<InboxDetails> listOfBusinessChats) async {
    final completer = Completer<void>();

    socket.emitWithAck(
      'copyBusinessListChats',
      data: {'userId': pref.userData?.id},
      handler: (data) async {
        final List<String> serverChatIds =
            List<String>.from(data.map((e) => e['chatId']).toList());
        final List<String> removedChatIds = [];
        bussinessConversationChatIds.removeWhere((element) {
          if (!serverChatIds.contains(element)) {
            removedChatIds.add(element);
            return true;
          } else {
            return false;
          }
        });
        print('Removed chat ids: $removedChatIds');
        for (var i = 0; i < removedChatIds.length; i++) {
          final InboxDetails element = listOfBusinessChats
              .firstWhere((e) => e.chatId == removedChatIds[i]);
          element.receiverId != null
              ? await database.deleteEmployeeBusinessMessages(element.chatId)
              : await database.deleteBusinessMessages(element.chatId);
          await database.deleteConversation(element.chatId);
        }
        for (var i = 0; i < data.length; i++) {
          await _processBusinessChatData(data[i], bussinessConversationChatIds);
        }
        completer.complete();
      },
    );

    return completer.future;
  }

  Future<void> _processChatData(
      Map<String, dynamic> data, List<String> chatIds) async {
    try {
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
      log('======:::LAST MESSAGE PERSONAL : ${data['messageData']}');
      var hasConversation1 = database.getConversation(
          pref.userData?.id,
          (pref.userData?.id == conversation.receiverId
              ? conversation.senderId
              : conversation.receiverId),
          conversation.type);
      //Log.debug("GetConversation: ${hasConversation1.get()}");
      var conversationData = await hasConversation1.get();
      print(
          '======>>>GOT Messages : _processChatData ::conversationData :$conversationData');

      if (conversationData.isEmpty) {
        await database.insertConversation(conversation);
        await _fetchAndInsertMessages(data['messageData']);
        // await _fetchAndInsertMessages(conversation);
      } else {
        // var message =
        //     await database.getLastRecentMessageByConversationIDForPersonal(
        //   pref.userData?.id ?? '',
        //   (pref.userData?.id == conversation.receiverId
        //           ? conversation.senderId
        //           : conversation.receiverId) ??
        //       '',
        // );
        // print(
        //     '====GOT THE LAST MESSAGE PERSONAL:  ${message?.messageId} :: ${message?.message} :: ${conversation.id} :: ${conversation.user?.name} ::${conversation.members?.length}');
        // if (message?.messageId != null) {
        //   await _fetchAndInsertMessages(conversation,
        //       shouldFetchLatest: true, lastMessageId: message?.messageId);
        // }
      }
    } catch (e) {
      print('======>>>GOT Messages : _processChatData ::GOT ERROR :$e');
    }
  }

  Future<void> _processGroupChatData(
      Map<String, dynamic> data, List<String> chatIds) async {
    try {
      data["senderId"] = pref.userData?.id;
      data["groupData"] = Group.fromJson(data["groupData"]);
      data["employee"] = List<ChatUser>.from([]);

      if (data["members"] != null) {
        data["members"] =
            (data["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }

      if (data["admins"] != null) {
        data["admins"] =
            (data["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }

      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      Conversation conversation = Conversation.fromJson(data);
      log('======:::LAST MESSAGE GRoup : ${data['messageData']}');

      if (!chatIds.contains(conversation.chatId)) {
        await database.insertConversation(conversation);
        await _fetchAndInsertGroupMessages(data['messageData'], conversation);

        // await _fetchAndInsertGroupMessages(conversation);
      } else {
        // var message =
        //     await database.getLastRecentMessageByConversationIDForGroups(
        //         conversation.chatId ?? '');
        // print(
        //     '====GOT THE LAST MESSAGE GROUP:  ${message?.messageId} :: ${message?.message} :: ${conversation.id} :: ${conversation.user?.name}::${conversation.members?.length}');
        // if (message?.messageId != null) {
        //   await _fetchAndInsertGroupMessages(conversation,
        //       shouldFetchLatest: true, lastMessageId: message?.messageId);
        // }
      }
    } catch (e) {
      print('======>>>GOT Messages : _processGroupChatData ::GOT ERROR :$e');
    }
  }

  Future<void> _processBusinessChatData(
      Map<String, dynamic> data, List<String> chatIds) async {
    try {
      data["senderId"] = pref.userData?.id;
      data["business"] = Business.fromJson(data["business"]);
      data["user"] = ChatUser.fromJson(data["user"]);

      if (data["employee"] != null) {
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

      data["id"] = data["chatId"];
      Conversation conversation = Conversation.fromJson(data);
      log('======:::LAST MESSAGE Bussiness : ${data['messageData']}');
      if (!chatIds.contains(conversation.chatId)) {
        await database.insertConversation(conversation);
        await _fetchAndInsertBusinessMessages(data['messageData']);
        // await _fetchAndInsertBusinessMessages(conversation);
      } else {
        // var message =
        //     await database.getLastRecentMessageByConversationIDForGroups(
        //         conversation.chatId ?? '');
        // print(
        //     '====GOT THE LAST MESSAGE BUSINESS:  ${message?.messageId} :: ${message?.message} :: ${conversation.id} :: ${conversation.user?.name}::${conversation.members?.length}');
        // if (message?.messageId != null) {
        //   await _fetchAndInsertBusinessMessages(conversation,
        //       shouldFetchLatest: true, lastMessageId: message?.messageId);
        // }
      }
    } catch (e) {
      print('======>>>GOT Messages : _processBusinessChatData ::GOT ERROR :$e');
    }
  }

  Future<void> _fetchAndInsertMessages(Map<String, dynamic> data) async {
    final completer = Completer<void>();

    try {
      if (data["geoTag"] is GeoTag) {
        data["geoTag"] = data["geoTag"].toJson();
      } else if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }

      if (data["reaction"] != null) {
        data["reaction"] = (data["reaction"] as List)
            .map((e) => ReactionData.fromJson(e))
            .toList();
      }

      // if (data["replyMessage"] is ReplyData) {
      //   data["replyMessage"] = data["replyMessage"].toJson();
      // } else if (data["replyMessage"] != null) {
      //   data["replyMessage"] =
      //       ReplyData.fromJson(data["replyMessage"]);
      // }
      if (data["replyMessage"] != null) {
        // Check if the 'replyMessage' contains nested message data
        if (data["replyMessage"] is Map &&
            data["replyMessage"]["message"] is Map) {
          // If 'replyMessage' contains a nested message object, extract the actual message data
          data["replyMessage"] =
              ReplyData.fromJson(data["replyMessage"]["message"]);
        } else if (data["replyMessage"] is ReplyData) {
          data["replyMessage"] = data["replyMessage"].toJson();
        } else {
          // Regular conversion if the 'replyMessage' is a Map but not nested
          data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
        }
      }

      if (data["id"] == null) {
        data["id"] = data["mId"];
      } else if (data["mId"] == null) {
        data["mId"] = data["id"];
      }
      data['createdDate'] = data['createdAt'];
      data['updatedDate'] = data['updatedAt'];
      data['messageId'] = data['_id'];
      Message message = Message.fromJson(data);
      // await _insertChatMessage(message);
      print(
          '======>>>GOT Messages : _fetchAndInsertMessages : ${message.message}');

      await database.insertMessage(message);
      completer.complete();
    } catch (e) {
      print('======>>>GOT Messages : _fetchAndInsertMessages ::GOT ERROR :$e');
    }

    return completer.future;
  }

  Future<void> _fetchAndInsertGroupMessages(
    Map<String, dynamic> data,
    Conversation conversation,
  ) async {
    final completer = Completer<void>();
    try {
      if (data["geoTag"] is GeoTag) {
        data["geoTag"] = data["geoTag"].toJson();
      } else if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }

      if (data["reaction"] != null) {
        data["reaction"] = (data["reaction"] as List)
            .map((e) => ReactionData.fromJson(e))
            .toList();
      }

      // if (data["replyMessage"] is ReplyData) {
      //   data["replyMessage"] = data["replyMessage"].toJson();
      // } else if (data["replyMessage"] != null) {
      //   data["replyMessage"] =
      //       ReplyData.fromJson(data["replyMessage"]);
      // }
      if (data["replyMessage"] != null) {
        // Check if the 'replyMessage' contains nested message data
        if (data["replyMessage"] is Map &&
            data["replyMessage"]["message"] is Map) {
          // If 'replyMessage' contains a nested message object, extract the actual message data
          data["replyMessage"] =
              ReplyData.fromJson(data["replyMessage"]["message"]);
        } else if (data["replyMessage"] is ReplyData) {
          data["replyMessage"] = data["replyMessage"].toJson();
        } else {
          // Regular conversion if the 'replyMessage' is a Map but not nested
          data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
        }
      }

      if (data["id"] == null) {
        data["id"] = data["mId"];
      } else if (data["mId"] == null) {
        data["mId"] = data["id"];
      }
      data['createdDate'] = data['createdAt'];
      data['updatedDate'] = data['updatedAt'];
      data['messageId'] = data['_id'];
      print(
          '======>>>GOT Messages : _fetchAndInsertGroupMessages data : ${data}');
      Message message = Message.fromJson(data);
      print(
          '======>>>GOT Messages : _fetchAndInsertGroupMessages : ${message.message}');

      if (message.msgType == 7) {
        AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));

        // await _insertChatMessage(message);
        await database.insertMessage(message);
        bool isActive = false;
        List<ChatUser>? membersList =
            List<ChatUser>.from(conversation.members ?? []);
        if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
          membersList.removeWhere((element) {
            return element.id == addRemoveMemberData.actionUserId;
          });
          isActive = true;
        } else if (addRemoveMemberData.type ==
            GroupAction.someOneRemoveMe.value) {
          membersList.removeWhere((element) {
            return element.id == addRemoveMemberData.affectedUserId;
          });

          isActive = addRemoveMemberData.affectedUserId != pref.userData?.id;
          if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
            Singletons.I.eventBus.fire(AppConstants.removeFromGroup, true);
          }
        } else if (addRemoveMemberData.type == GroupAction.someOneAddMe.value) {
          //Log.debug("AddUserInGroup");
          membersList.add(ChatUser(
              id: addRemoveMemberData.affectedUserId,
              name: addRemoveMemberData.affectedUserDetail));
          isActive = true;
          if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
            Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
          }
        }

        var conversationData = addRemoveMemberData.type == 2
            ? database.getGroupConversationDeActive(
                pref.userData?.id, conversation.groupId)
            : database.getGroupConversation(
                pref.userData?.id, conversation.groupId);

        var gData = await conversationData.get();
        if (gData.isNotEmpty) {
          var conversationData1 = gData[0].copyWith(
              id: gData[0].id,
              members: drift.Value(membersList),
              active: drift.Value(isActive));

          await database.insertConversation(conversationData1);
        }
      } else {
        if (message.convType == ConvType.group.index + 1) {
          // await _insertChatMessage(message);
          await database.insertMessage(message);
        }
      }
    } catch (e) {
      print(
          '======>>>GOT Messages : _fetchAndInsertGroupMessages ::GOT ERROR :$e');
    }
    completer.complete();

    return completer.future;
  }

  Future<void> _fetchAndInsertBusinessMessages(
      Map<String, dynamic> data) async {
    final completer = Completer<void>();

    try {
      if (data["geoTag"] is GeoTag) {
        data["geoTag"] = data["geoTag"].toJson();
      } else if (data["geoTag"] != null) {
        data["geoTag"] = GeoTag.fromJson(data["geoTag"]);
      }

      if (data["reaction"] != null) {
        data["reaction"] = (data["reaction"] as List)
            .map((e) => ReactionData.fromJson(e))
            .toList();
      }

      // if (data["replyMessage"] is ReplyData) {
      //   data["replyMessage"] = data["replyMessage"].toJson();
      // } else if (data["replyMessage"] != null) {
      //   data["replyMessage"] =
      //       ReplyData.fromJson(data["replyMessage"]);
      // }
      if (data["replyMessage"] != null) {
        // Check if the 'replyMessage' contains nested message data
        if (data["replyMessage"] is Map &&
            data["replyMessage"]["message"] is Map) {
          // If 'replyMessage' contains a nested message object, extract the actual message data
          data["replyMessage"] =
              ReplyData.fromJson(data["replyMessage"]["message"]);
        } else if (data["replyMessage"] is ReplyData) {
          data["replyMessage"] = data["replyMessage"].toJson();
        } else {
          // Regular conversion if the 'replyMessage' is a Map but not nested
          data["replyMessage"] = ReplyData.fromJson(data["replyMessage"]);
        }
      }

      if (data["id"] == null) {
        data["id"] = data["mId"];
      } else if (data["mId"] == null) {
        data["mId"] = data["id"];
      }

      data['createdDate'] = data['createdAt'];
      data['updatedDate'] = data['updatedAt'];

      data['messageId'] = data['_id'];
      Message message = Message.fromJson(data);
      print(
          '======>>>GOT Messages : _fetchAndInsertBusinessMessages : ${message.message}');
      if (message.convType == ConvType.business.index + 1) {
        // await _insertChatMessage(message, conversationData: conversation);
        await database.insertMessage(message);
      }
    } catch (e) {
      print(
          '======>>>GOT Messages : _fetchAndInsertBusinessMessages ::GOT ERROR :$e');
    }
    completer.complete();

    return completer.future;
  }

  // Future<void> _fetchAndInsertMessages(Conversation conversation,
  //     {bool shouldFetchLatest = false, String? lastMessageId}) async {
  //   final completer = Completer<void>();

  //   print(
  //       '===============>>>>>${conversation.senderId} :::${conversation.receiverId} :::${conversation.user?.name}');

  //   socket.emitWithAck(
  //       shouldFetchLatest ? 'getUnreadMessagesByLastId' : 'getMessagesByLastId',
  //       data: {
  //         "userId": pref.userData?.id,
  //         "receiverId": pref.userData?.id == conversation.receiverId
  //             ? conversation.senderId
  //             : conversation.receiverId,
  //         "lastId": lastMessageId
  //       }, handler: (mData) async {
  //     print(
  //         '==============>>>> > > >Event : ${shouldFetchLatest ? 'getUnreadMessagesByLastId' : 'getMessagesByLastId'} :: REsponse: $mData');
  //     for (var j = 0; j < mData.length; j++) {
  //       if (mData[j]["geoTag"] is GeoTag) {
  //         mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
  //       } else if (mData[j]["geoTag"] != null) {
  //         mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
  //       }

  //       if (mData[j]["reaction"] != null) {
  //         mData[j]["reaction"] = (mData[j]["reaction"] as List)
  //             .map((e) => ReactionData.fromJson(e))
  //             .toList();
  //       }

  //       // if (mData[j]["replyMessage"] is ReplyData) {
  //       //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
  //       // } else if (mData[j]["replyMessage"] != null) {
  //       //   mData[j]["replyMessage"] =
  //       //       ReplyData.fromJson(mData[j]["replyMessage"]);
  //       // }
  //       mData[j]["replyMessage"] = null;

  //       if (mData[j]["id"] == null) {
  //         mData[j]["id"] = mData[j]["mId"];
  //       } else if (mData[j]["mId"] == null) {
  //         mData[j]["mId"] = mData[j]["id"];
  //       }

  //       mData[j]['messageId'] = mData[j]['_id'];
  //       Message message = Message.fromJson(mData[j]);
  //       // await _insertChatMessage(message);
  //       await database.insertMessage(message);
  //     }
  //     completer.complete();
  //   });

  //   return completer.future;
  // }

  // Future<void> _fetchAndInsertGroupMessages(Conversation conversation,
  //     {bool shouldFetchLatest = false, String? lastMessageId}) async {
  //   final completer = Completer<void>();

  //   socket.emitWithAck(
  //       shouldFetchLatest
  //           ? 'getUnreadMessagesUsingChatIdByLastId'
  //           : 'getMessagesUsingChatIdByLastId',
  //       data: {"chatId": conversation.chatId, "lastId": lastMessageId},
  //       handler: (mData) async {
  //     print(
  //         '==============>>>> > > >Event : ${shouldFetchLatest ? 'getUnreadMessagesUsingChatIdByLastId' : 'getMessagesUsingChatIdByLastId'} :: REsponse: $mData');
  //     for (var j = 0; j < mData.length; j++) {
  //       if (mData[j]["geoTag"] is GeoTag) {
  //         mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
  //       } else if (mData[j]["geoTag"] != null) {
  //         mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
  //       }

  //       if (mData[j]["reaction"] != null) {
  //         mData[j]["reaction"] = (mData[j]["reaction"] as List)
  //             .map((e) => ReactionData.fromJson(e))
  //             .toList();
  //       }

  //       // if (mData[j]["replyMessage"] is ReplyData) {
  //       //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
  //       // } else if (mData[j]["replyMessage"] != null) {
  //       //   mData[j]["replyMessage"] =
  //       //       ReplyData.fromJson(mData[j]["replyMessage"]);
  //       // }
  //       mData[j]["replyMessage"] = null;

  //       if (mData[j]["id"] == null) {
  //         mData[j]["id"] = mData[j]["mId"];
  //       } else if (mData[j]["mId"] == null) {
  //         mData[j]["mId"] = mData[j]["id"];
  //       }

  //       mData[j]['messageId'] = mData[j]['_id'];
  //       Message message = Message.fromJson(mData[j]);

  //       if (message.msgType == 7) {
  //         AddRemoveMemberData addRemoveMemberData =
  //             AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));

  //         // await _insertChatMessage(message);
  //         await database.insertMessage(message);
  //         bool isActive = false;
  //         List<ChatUser>? membersList =
  //             List<ChatUser>.from(conversation.members ?? []);
  //         if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
  //           membersList.removeWhere((element) {
  //             return element.id == addRemoveMemberData.actionUserId;
  //           });
  //           isActive = true;
  //         } else if (addRemoveMemberData.type ==
  //             GroupAction.someOneRemoveMe.value) {
  //           membersList.removeWhere((element) {
  //             return element.id == addRemoveMemberData.affectedUserId;
  //           });

  //           isActive = addRemoveMemberData.affectedUserId != pref.userData?.id;
  //           if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
  //             Singletons.I.eventBus.fire(AppConstants.removeFromGroup, true);
  //           }
  //         } else if (addRemoveMemberData.type ==
  //             GroupAction.someOneAddMe.value) {
  //           //Log.debug("AddUserInGroup");
  //           membersList.add(ChatUser(
  //               id: addRemoveMemberData.affectedUserId,
  //               name: addRemoveMemberData.affectedUserDetail));
  //           isActive = true;
  //           if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
  //             Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
  //           }
  //         }

  //         var conversationData = addRemoveMemberData.type == 2
  //             ? database.getGroupConversationDeActive(
  //                 pref.userData?.id, conversation.groupId)
  //             : database.getGroupConversation(
  //                 pref.userData?.id, conversation.groupId);

  //         var gData = await conversationData.get();
  //         if (gData.isNotEmpty) {
  //           var conversationData1 = gData[0].copyWith(
  //               id: gData[0].id,
  //               members: drift.Value(membersList),
  //               active: drift.Value(isActive));

  //           await database.insertConversation(conversationData1);
  //         }
  //       } else {
  //         if (message.convType == ConvType.group.index + 1) {
  //           // await _insertChatMessage(message);
  //           await database.insertMessage(message);
  //         }
  //       }
  //     }
  //     completer.complete();
  //   });

  //   return completer.future;
  // }

  // Future<void> _fetchAndInsertBusinessMessages(Conversation conversation,
  //     {bool shouldFetchLatest = false, String? lastMessageId}) async {
  //   final completer = Completer<void>();

  //   socket.emitWithAck(
  //       shouldFetchLatest
  //           ? 'getUnreadMessagesUsingChatIdByLastId'
  //           : 'getMessagesUsingChatIdByLastId',
  //       data: {"chatId": conversation.chatId, "lastId": lastMessageId},
  //       handler: (mData) async {
  //     print(
  //         '==============>>>> > > >Event : ${shouldFetchLatest ? 'getUnreadMessagesUsingChatIdByLastId' : 'getMessagesUsingChatIdByLastId'} :: REsponse: $mData');
  //     for (var j = 0; j < mData.length; j++) {
  //       if (mData[j]["geoTag"] is GeoTag) {
  //         mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
  //       } else if (mData[j]["geoTag"] != null) {
  //         mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
  //       }

  //       if (mData[j]["reaction"] != null) {
  //         mData[j]["reaction"] = (mData[j]["reaction"] as List)
  //             .map((e) => ReactionData.fromJson(e))
  //             .toList();
  //       }

  //       // if (mData[j]["replyMessage"] is ReplyData) {
  //       //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
  //       // } else if (mData[j]["replyMessage"] != null) {
  //       //   mData[j]["replyMessage"] =
  //       //       ReplyData.fromJson(mData[j]["replyMessage"]);
  //       // }
  //       mData[j]["replyMessage"] = null;

  //       if (mData[j]["id"] == null) {
  //         mData[j]["id"] = mData[j]["mId"];
  //       } else if (mData[j]["mId"] == null) {
  //         mData[j]["mId"] = mData[j]["id"];
  //       }

  //       mData[j]['messageId'] = mData[j]['_id'];
  //       Message message = Message.fromJson(mData[j]);

  //       if (message.convType == ConvType.business.index + 1) {
  //         // await _insertChatMessage(message, conversationData: conversation);
  //         await database.insertMessage(message);
  //       }
  //     }
  //     completer.complete();
  //   });

  //   return completer.future;
  // }
}
