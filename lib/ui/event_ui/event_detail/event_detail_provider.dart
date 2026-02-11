part of 'event_detail_view.dart';

class EventDetailProvider extends BaseProvider {
  TextEditingController reasonController = TextEditingController();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  GlobalKey<FormState> formKey = GlobalKey();
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  EventModel event = EventModel();
  List<EventAddress> eventLocationList = [];
  dynamic date;
  double latitude = 0.0;
  double longitude = 0.0;
  String physicalAddress = "";
  String eventDateFormat = "yyyy-MM-dd HH:mm:ss";
  String eventUtcDateFormat = "yyyy-MM-dd HH:mm:ss.SSS'Z'";
  String rsvpDateFormat = "yyyy-MM-dd";
  String? dayName;
  List<MediaClass> imageVideoList = [];
  List<geo.Placemark> placeMarksAddress = [];
  geo.Placemark placeAddress = geo.Placemark();
  String address = "";
  List<EventInvitedUser> eventInvitedUser = [];
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  Timer? _timer;
  Duration? difference;
  int activeEventStatus = -1;
  int currentIndex = 0;

  // String countDownText = "";
  // List<String> hourMinutesSecond = [];

  // String? eventId;
  bool isInRadius = false;
  bool isEventDateTimeShow = false;
  DateTime currentServerDate = DateTime.now();

  EventInviteDetail? eventInviteDetail;
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  EventArgument eventArgument;
  final List<StreamSubscription> listStreamSubscription = [];

  EventDetailProvider(super.context, {required this.eventArgument}) {
    getEventDetails();
    getEventInvitedUser();
    getEventInviteDetail();
    getCurrentUser();
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
  }

  @override
  void onCreate() {
    if (eventArgument.notificationId != null) {
      readNotification(eventArgument.notificationId ?? "");
    }
    super.onCreate();
  }

  Future<void> _onBusEvent(BusEvent busEvent) async {
    //  Log.success("_onBusEvent Profile :${busEvent.tag}");

    switch (busEvent.tag) {
      case AppConstants.followUnfollowUser:
        var updateData = busEvent.data;
        // Log.debug("GetUpdateDataFromEvent: $updateData");
        var followerId = updateData["userId"];
        if (updateData["isBusiness"] == true) {
          if (event.businessId == followerId) {
            updateView();
          }
        } else {
          if (event.userId == followerId) {
            updateView();
          }
        }
        break;
    }
  }

  Future<void> readNotification(String notificationId) async {
    processData<dynamic>(
      _userRepository.readNotification(id: notificationId),
      onSuccess: (response) async {
        eventBus.fire("notificationCountUpdating");
      },
    );
  }

  Future<void> getContinueLocation() async {
    pref.isLocationTimerStart = true;
    // Log.debug("getContinueLocationCalled");

    Position position = await Geolocator.getCurrentPosition();
    var newLongitude = position.longitude;
    var newLatitude = position.latitude;

    double distance = calculateDistance(
      newLatitude,
      newLongitude,
      event.addresses.first.location?.coordinates.last ?? 0.0,
      event.addresses.first.location?.coordinates.first ?? 0.0,
    );

    // Log.debug(
    // "distance: ${event.addresses.first.location?.coordinates.last ?? 0.0} ${event.addresses.first.location?.coordinates.first ?? 0.0}, $newLongitude, Distance: $distance, Time: ${DateTime.now()}");
    // Log.debug("distance1: $newLatitude, $newLongitude, Distance: $distance, Time: ${DateTime.now()}");

    if (distance <= 0.5) {
      isInRadius = true;
      notifyListeners();
    }
  }

  Future<void> getCurrentUser() async {
    Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;

    getAddressFromLatLng(latitude, longitude);
  }

  void getAddressFromLatLng(double? latitude, double? longitude) async {
    try {
      if (latitude == null && longitude == null) return;
      List<geo.Placemark> placeMarksAddress =
          await geo.placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      geo.Placemark placeAddress = placeMarksAddress[0];

      //   Log.success(placeAddress.toJson());

      physicalAddress =
          '${placeAddress.locality}, ${placeAddress.administrativeArea}';

      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  void getEventMemberList() async {
    await processData(
      _eventListRepository.eventMemberList(eventId: eventArgument.id),
      onSuccess: (data) {},
    );
  }

  void getEventDetails() async {
    await processData<EventModel>(
        _eventListRepository.eventDetails(id: eventArgument.id),
        onSuccess: (data) async {
      // Log.debug("EventDetailsData: ${data.toJson()}");
      event = data;

      Position position = await Geolocator.getCurrentPosition();
      var newLongitude = position.longitude;
      var newLatitude = position.latitude;
      eventLocationList = List<EventAddress>.from(event.addresses);

      for (var element in eventLocationList) {
        element.distance = calculateDistance(
          newLatitude,
          newLongitude,
          element.location?.coordinates.last ?? 0.0,
          element.location?.coordinates.first ?? 0.0,
        ).round();
      }

      (eventLocationList).sort((a, b) {
        return (a.distance ?? 0).compareTo((b.distance ?? 0));
      });

      DateTime parseDate =
          DateFormat("yyyy-MM-dd HH:mm:ss").parse(data.startDateTime);
      var inputDate = DateTime.parse(parseDate.toString());
      var outputFormat = DateFormat('dd MMM yyyy');
      date = outputFormat.format(inputDate);
      dayName =
          DateFormat('EEEE').format(DateFormat("dd MMM yyyy").parse(date));
      data.video?.forEach((element) {
        imageVideoList.add(MediaClass(
            imageOrVideoPath: element.video,
            postUploadType: PostUploadType.networkVideo,
            thumbnail: element.thumbnail));
      });
      data.image?.forEach((element) {
        imageVideoList.add(MediaClass(
            imageOrVideoPath: element,
            postUploadType: PostUploadType.networkImage));
      });

      notifyListeners();
      getContinueLocation();
      getTimeDifference();
      notifyListeners();
      isCheckInEligible();
    });
  }

  void onCancel() {
    showDialog(
      context: context,
      builder: (_) => CancelDialog(
        formKey: formKey,
        reasonController: reasonController,
        onCancelPress: onTapCancelEvent,
      ),
    );
  }

  Future<void> onTapCancelEvent() async {
    if (formKey.currentState!.validate()) {
      await processData(
          _eventListRepository.cancelEvent(
            id: event.eId ?? "",
            cancelReasonRequest: CancelReasonRequest(
                reason: reasonController.text.trim(), isCancle: 1),
          ), onSuccess: (data) {
        Navigator.of(context)
            .popAndPushNamed(
          EventCreateCancelView.routeName,
          arguments: SuccessArgument(
            date: date,
            time: DateFormat('h:mm a')
                .format(DateFormat("HH:mm:ss").parse(event.time ?? ""))
                .toString(),
            isBack: false,
            eventId: event.eId ?? "",
            businessId: event.businessId ?? "",
            eventModel: event,
          ),
        )
            .then((value) {
          Navigator.pop(context, true);
        });
      });
      reasonController.clear();
    }
  }

  void onGuestList() {
    Navigator.of(context).pushNamed(
      GuestListView.routeName,
      arguments: GuestDataArguments(
          id: event.eId ?? "",
          isPrivate: event.visibility != 0,
          userId: event.userId ?? ""),
    );
  }

  void inviteMore() {
    Navigator.of(context).pushNamed(InvitePeopleView.routeName,
        arguments: InvitePeopleModel(
          eventId: event.eId ?? "",
          businessId: event.businessId ?? "",
          eventModel: event,
          isFromCreateUpdate: false,
        ));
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

  void onChat() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify = false) {
          onGetEventDetails();
        } else {
          onGetEventDetails();
        }
      }
      // Navigator.of(context).pushNamed(ChatView.routeName);
    }
  }

  void onGetEventDetails() {
    if (eventInviteDetail?.status == EventActionStatus.eventAccepted.value ||
        eventInviteDetail?.status ==
            EventActionStatus.youRsvpMemberForEvent.value ||
        eventInviteDetail?.status ==
            EventActionStatus.youInterestedForEvent.value ||
        event.userId == pref.userData?.id) {
      joinGroup();
    }
  }

  Future<void> joinGroup({bool isFromChatClick = true}) async {
    handleLoader(isFromChatClick);
    joinGroupConversation(
        eventId: event.eId ?? "",
        onSuccess: (inboxData) {
          if (isFromChatClick) {
            handleLoader(false);
            Navigator.of(context)
                .pushNamed(GroupChatView.routeName, arguments: inboxData);
          }
        });

    /*var hasConversation1 = database.getGroupConversation(pref.userData?.id, event.eId);
    Log.debug("GetConversation: ${hasConversation1.get()}");
    var conversationData = await hasConversation1.get();
    handleLoader(true);

    // if (hasConversation == null) {
    if (conversationData.isEmpty) {
      socket.emitWithAck("createGroupConversation", data: {
        "userId": pref.userData?.id,
        "groupId": event.eId,
        "isJoin": true,
        // "chatCategory": "${event.title} enquiry",
      }, handler: (data) async {
        Log.debug("EventDetails.createGroupConversation: $data");

        data["senderId"] = pref.userData?.id;
        data["groupData"] = Group.fromJson(data["groupData"]);
        if (data["members"] != null) {
          data["members"] = (data["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
        }
        if (data["admins"] != null) {
          data["admins"] = (data["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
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

        var inbox = await database.getGroupInboxData(pref.userData!.id!, event.eId ?? "");
        // inbox = inbox?.copyWith(message: selectedMessageSubject);
        Log.success("INBOX DETAILS ${inbox?.toJson()}");
        handleLoader(false);
        Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getGroupInboxData(pref.userData!.id!, event.eId ?? "");
      // inbox = inbox?.copyWith(message: selectedMessageSubject);
      Log.success("INBOX DETAILS ${inbox?.toJson()}");
      handleLoader(false);
      Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);
    }*/
  }

  void openPhoto(String image) {
    if (imageVideoList.first.postUploadType == PostUploadType.networkImage) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => OpenImage(
            userImage: image,
            isSocialPost: true,
          ),
        ),
      );
    } else {
      null;
    }
  }

  void interested(int status) {
    if (status == EventActionStatus.youRsvpMemberForEvent.value) {
      // Log.debug("event.eventDates.last.date :${event.eventDates.last.date}");
      if (isRsvpDateCheck(rsvpDate: event.rsvpDate ?? "")) {
        commonSnackBar("rsvp date is over for this event");

        return;
      }
    }

    Map<String, dynamic> map = {};
    map["eventId"] = event.eId;
    map["status"] = status;

    processData(
      _eventListRepository.eventJoin(data: map),
      onSuccess: (data) {
        eventBus.fire(AppConstants.updateEvent);
        if (status == 4) {
          event = event.copyWith(
              interestedUserCount: event.interestedUserCount + 1);
        } else if (status == 3) {
          event = event.copyWith(rsvpUserCount: event.rsvpUserCount + 1);
        }
        joinGroup(isFromChatClick: false);
        getEventInviteDetail();
        notifyListeners();
      },
    );
  }

  void interestedToRsvp(int status) {
    if (status == EventActionStatus.youRsvpMemberForEvent.value) {
      // Log.debug("event.eventDates.last.date :${event.eventDates.last.date}");
      if (isRsvpDateCheck(rsvpDate: event.rsvpDate ?? "")) {
        commonSnackBar("rsvp date is over for this event");

        return;
      }
    }

    Map<String, dynamic> map = {};
    map["eventId"] = event.eId;
    map["status"] = status;

    processData(
      _eventListRepository.interestedToRsvp(data: map),
      onSuccess: (data) {
        eventBus.fire(AppConstants.updateEvent);
        event = event.copyWith(
            rsvpUserCount: event.rsvpUserCount + 1,
            interestedUserCount: event.interestedUserCount - 1);
        joinGroup(isFromChatClick: false);
        getEventInviteDetail();
        notifyListeners();
      },
    );
  }

  void eventCheckin() {
    Map<String, dynamic> map = {};
    map["eventId"] = event.eId;
    map["physicalAddress"] = physicalAddress;
    map["location"] =
        Location(type: "Point", coordinates: [latitude, longitude]).toJson();

    processData(
      _eventListRepository.eventCheckIn(data: map),
      onSuccess: (data) {
        getEventInviteDetail();
      },
    );
  }

  Future<void> getEventInviteDetail() async {
    await processData<EventInviteDetail>(
      _eventListRepository.eventInviteDetail(eventId: eventArgument.id),
      onSuccess: (data) {
        // Log.debug("EventInvitationDetailsData: ${data.toJson()}");
        eventInviteDetail = data;
        notifyListeners();
      },
    );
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

  void onEdit() {
    Navigator.of(context).pushReplacementNamed(
      CreateEventView.routeName,
      arguments: event,
    );
  }

  void onReport() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          navigateReport();
        }
      } else {
        navigateReport();
      }
    }
  }

  void navigateReport() {
    Navigator.of(context).pushNamed(ReportIssueView.routeName,
        arguments: ReportTypeArgsModel(
            reportToTypeId: ReportToType.event.index, reportId: event.eId));
  }

  void getEventInvitedUser() {
    processData<List<EventInvitedUser>>(
        _eventListRepository.getEventInvitedList(eventId: eventArgument.id),
        showLoading: false, onSuccess: (data) {
      var list = List<EventInvitedUser>.from(data
          .where((element) => element.userId != pref.userData?.id)
          .toList());
      eventInvitedUser.addAll(list);
      notifyListeners();
    });
  }

  void onLink() {
    // Log.debug("id = ${event.userId}");
    if (event.friendStatus == 0 || event.friendStatus == 4) {
      if (event.businessId != null) {
        processData(
            _linkListRepository.linkedBusiness(businessId: event.userId ?? ""),
            onSuccess: (data) {
          event.friendStatus = 1;
          notifyListeners();
        });
      } else {
        processData(
          _linkListRepository.linkedUser(userId: event.userId ?? ""),
          onSuccess: (data) {
            event.friendStatus = 1;
            notifyListeners();
          },
        );
      }
    }
  }

  Widget getBottomContent() {
    if (!isEventExpire(
          event.endDateTime,
          endUtcDateTime: (event.eventDates.last.endUtc ?? ""),
        ) &&
        eventInviteDetail != null) {
      if ((eventInviteDetail?.checkInTime ?? "").isNullOrEmpty) {
        if (eventInviteDetail?.status ==
            EventActionStatus.acceptOrRejectRequest.value) {
          return Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    acceptEventRequest(id: eventInviteDetail?.id ?? "");
                  },
                  child: commonEventButton(context,
                      colorCode: event.colorCode ?? "",
                      icon: AppImages.rsvp,
                      height: 36,
                      width: 36,
                      iconHeight: 26),
                ),
                const Gap(8),
                InkWell(
                  onTap: () {
                    rejectEventDialog(eventInviteDetail?.id ?? "");
                  },
                  child: commonEventButton(context,
                      colorCode: event.colorCode ?? "",
                      icon: AppImages.btnCloseRed,
                      height: 36,
                      width: 36,
                      iconHeight: 26),
                ),
              ],
            ),
          );
        } else if (eventInviteDetail?.status ==
            EventActionStatus.eventAccepted.value) {
          return const SizedBox.shrink();
        } else if (eventInviteDetail?.status ==
            EventActionStatus.eventRejected.value) {
          return const SizedBox.shrink();
        } else if (eventInviteDetail?.status ==
            EventActionStatus.youRsvpMemberForEvent.value) {
          return const SizedBox.shrink();
        } else if (eventInviteDetail?.status ==
            EventActionStatus.youInterestedForEvent.value) {
          return InkWell(
            onTap: () {
              interestedToRsvp(EventActionStatus.youRsvpMemberForEvent.value);
            },
            child: commonEventButton(context,
                colorCode: event.colorCode ?? "",
                icon: AppImages.rsvp,
                height: 36,
                width: 36,
                iconHeight: 26),
          );
        } else {
          /// RSVP and Interested
          return Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    interested(4);
                  },
                  child: commonEventButton(context,
                      colorCode: event.colorCode ?? "",
                      icon: AppImages.interested,
                      height: 36,
                      width: 36,
                      iconHeight: 26),
                ),
                if (event.visibility == 0) ...[
                  const Gap(8),
                  InkWell(
                    onTap: () {
                      interested(3);
                    },
                    child: commonEventButton(context,
                        colorCode: event.colorCode ?? "",
                        icon: AppImages.rsvp,
                        height: 36,
                        width: 36,
                        iconHeight: 26),
                  ),
                ],
              ],
            ),
          );
        }
      } else {
        return Text(
          "you have checked in this event",
          style: context.textTheme.headlineLarge?.copyWith(
            color: AppColor.green.shade600,
            fontSize: 14,
          ),
        );
      }
    } else {
      return const SizedBox.shrink();
    }
  }

  void rejectEventDialog(String id) {
    showDialog(context: context, builder: (context) => rejectDialog(id));
  }

  rejectDialog(String id) {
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
                          style: context.textTheme.headlineLarge?.copyWith(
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
                        rejectEvent(id: id);
                      },
                      child: FittedBox(
                        fit: BoxFit.fill,
                        child: Text(
                          S.of(context).decline,
                          style: context.textTheme.headlineLarge?.copyWith(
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
  }

  void showUpdateDialog({required String reason}) {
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
                    S.of(context).rejectReason,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    reason,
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
                          vertical: 8, horizontal: 26),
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

  void rejectEvent({required String id}) {
    if (formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      processData<MessageResponse>(
          _eventListRepository.acceptAndRejectEventRequest(
              id: id,
              acceptAndRejectRequest: AcceptAndRejectRequest(
                  status: 2,
                  rejectReason: reasonController.text)), onSuccess: (data) {
        eventBus.fire(AppConstants.updateEvent);
        eventInviteDetail?.status = 2;
        notifyListeners();
      });
    }
    reasonController.clear();
  }

  void acceptEventRequest({required String id}) {
    if (isRsvpDateCheck(rsvpDate: event.rsvpDate ?? "")) {
      commonSnackBar("rsvp date is over for this event");

      return;
    }

    processData<MessageResponse>(
        _eventListRepository.acceptAndRejectEventRequest(
            id: id,
            acceptAndRejectRequest: AcceptAndRejectRequest(
                status: EventActionStatus.youRsvpMemberForEvent.value)),
        onSuccess: (data) {
      eventBus.fire(AppConstants.updateEvent);
      // Log.debug("accept : $data");
      eventInviteDetail?.status = EventActionStatus.youRsvpMemberForEvent.value;
      event = event.copyWith(rsvpUserCount: event.rsvpUserCount + 1);
      joinGroup(isFromChatClick: false);
      notifyListeners();
    });
  }

  void openUserProfile() {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(
          userId: event.businessId ?? event.userId ?? "",
          isBusiness: (event.businessId ?? "").isNotEmpty,
        ));
  }

  void followUnfollow() {
    Map<String, dynamic> map = {};
    map['toUserfollow'] =
        (event.businessName ?? "").isNotEmpty ? event.businessId : event.userId;
    map['isBusiness'] = (event.businessName ?? "").isNotEmpty ? 1 : 0;
    processData(
      _socialsRepository.followUnFollowUser(data: map),
      onSuccess: (data) {
        eventBus.fire(AppConstants.followUnfollowUser, {
          "userId": (event.businessName ?? "").isNotEmpty
              ? event.businessId
              : event.userId,
          "isBusiness": (event.businessName ?? "").isNotEmpty,
        });

        if ((event.businessName ?? "").isNotEmpty) {
          commonSnackBar(
              "${event.isFollowBusiness == 1 ? "you are now following" : "you are not following"} ${event.businessName ?? event.userName ?? ""}");
        } else {
          commonSnackBar(
              "${event.isFollow == 1 ? "you are now following" : "you are not following"} ${event.businessName ?? event.userName ?? ""}");
        }

        //updateView();
      },
    );
  }

  void updateView() {
    if ((event.businessName ?? "").isNotEmpty) {
      event.isFollowBusiness = event.isFollowBusiness == 0 ? 1 : 0;
    } else {
      event.isFollow = event.isFollow == 0 ? 1 : 0;
    }
    notifyListeners();
  }

  void openNavigateRoute(EventAddress addressData) {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
          source: LatLng(latitude, longitude),
          destination: LatLng(
            addressData.location?.coordinates.last ?? 0,
            addressData.location?.coordinates.first ?? 0,
          ),
        ),
      );
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
    }
  }

  void openLocationView(EventAddress addressData) {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      /// Location Map View
      /*MyActivity myActivity = MyActivity(
        id: event.eId,
        formattedDate: (DateTime.parse(event.startDateTime)).toLocalString("dd/MM/yyyy"),
        formattedTime: (DateTime.parse(event.startDateTime)).toLocalString("hh:mm a"),
        locations: ActivityLocation(
          type: "",
          address: addressData.physicalAddress,
          location: Location(
            coordinates: [
              addressData.location?.coordinates.first ?? 0,
              addressData.location?.coordinates.last ?? 0,
            ],
          ),
        ),
      );

      Log.debug("GetPostLocation: ${myActivity.locations?.toJson()}");

      Navigator.of(context).pushNamed(
        MyLocationMapView.routeName,
        arguments: LocationMapArgument(
          myData: [myActivity],
          type: 'fromEvent',
          name: event.title,
          event: event,
          userImage: "",
          userId: event.eId,
        ),
      );*/
      Navigator.of(context).pushNamed(
        AllBusinessLocationMapView.routeName,
        arguments: AllBusinessMapArgument(
          eventAddressList: [addressData],
          event: event,
        ),
      );
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
    }
  }

  void openAllLocationView() {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      /// Location Map View
      /*List<MyActivity> myActivityList = [];
      eventLocationList.forEach((addressData) {
        myActivityList.add(MyActivity(
          id: event.eId,
          formattedDate: (DateTime.parse(event.startDateTime)).toLocalString("dd/MM/yyyy"),
          formattedTime: (DateTime.parse(event.startDateTime)).toLocalString("hh:mm a"),
          locations: ActivityLocation(
            type: "",
            address: addressData.physicalAddress,
            location: Location(
              coordinates: [
                addressData.location?.coordinates.first ?? 0,
                addressData.location?.coordinates.last ?? 0,
              ],
            ),
          ),
        ));
      });

      Navigator.of(context).pushNamed(
        MyLocationMapView.routeName,
        arguments: LocationMapArgument(
          myData: myActivityList,
          type: 'fromAllEvent',
          name: event.title,
          event: event,
          userImage: "",
          userId: event.eId,
        ),
      );*/
      Navigator.of(context).pushNamed(
        AllBusinessLocationMapView.routeName,
        arguments: AllBusinessMapArgument(
          eventAddressList: eventLocationList,
          event: event,
        ),
      );
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
    }
  }

  void openRideView() {
    commonSnackBar(S.of(context).thisFeaturesIsNotAvailable);
  }

  String getIcon() {
    if (eventInviteDetail?.status == EventActionStatus.eventAccepted.value ||
        eventInviteDetail?.status ==
            EventActionStatus.youRsvpMemberForEvent.value) {
      return AppImages.rsvp;
    } else if (eventInviteDetail?.status ==
        EventActionStatus.youInterestedForEvent.value) {
      return AppImages.interested;
    } else if (eventInviteDetail?.status ==
        EventActionStatus.eventRejected.value) {
      return AppImages.btnCloseRed;
    } else {
      return "";
    }
  }

  Future<void> onUserChat() async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          onTapUserChat();
        }
      } else {
        onTapUserChat();
      }
    }
  }

  checkActiveEventStatus() {
    if (difference == null) {
      activeEventStatus = -1;
      notifyListeners();
      //return false;
    } else if (difference!.isNegative) {
      /*DateTime parseDate = DateFormat(eventDateFormat).parse(event.endDateTime);
      var inputDate = DateTime.parse(parseDate.toString());*/

      DateTime parseDate = DateFormat(eventDateFormat).parse(
        (event.eventDates.last.endUtc ?? "").isNotEmpty
            ? (event.eventDates.last.endUtc ?? "")
            : event.endDateTime,
        (event.eventDates.last.endUtc ?? "").isNotEmpty,
      );
      var inputDate = DateTime.parse(parseDate.toString());

      // Log.debug("EventEndDateAndTime: $inputDate, ${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
      var eventEndDateTime = DateTime.parse(
          "${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
      var checkDifference = (eventEndDateTime).difference(currentServerDate);
      // Log.debug("checkDifference: $checkDifference, $eventEndDateTime");
      if (checkDifference.isNegative) {
        activeEventStatus = ActiveEventStatus.completed.index;
      } else {
        activeEventStatus = ActiveEventStatus.onGoing.index;
      }
      notifyListeners();
      // return !checkDifference.isNegative;
    } else {
      // activeEventStatus = -1;
      activeEventStatus = ActiveEventStatus.upcoming.index;
      notifyListeners();
      //return false;
    }
  }

  String getActiveEventStatusName() {
    if (activeEventStatus == ActiveEventStatus.upcoming.index) {
      return S.of(context).upcoming;
    } else if (activeEventStatus == ActiveEventStatus.onGoing.index) {
      return S.of(context).inProgress;
    } else if (activeEventStatus == ActiveEventStatus.completed.index) {
      return S.of(context).completed;
    } else {
      return "";
    }
  }

  getActiveEventColorName() {
    if (activeEventStatus == ActiveEventStatus.upcoming.index) {
      return AppColor.orange;
    } else if (activeEventStatus == ActiveEventStatus.onGoing.index) {
      return AppColor.colorGreen;
    } else if (activeEventStatus == ActiveEventStatus.completed.index) {
      return AppColor.error;
    } else {
      return "";
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String getEventDate() {
    var eventDate = "";
    if (event.eventDates.length > 1) {
      eventDate =
          "${DateFormat('dd MMM').format(DateFormat(eventDateFormat).parse(event.startDateTime)).toString()} to ${DateFormat('dd MMM yyyy').format(DateFormat(eventDateFormat).parse(event.endDateTime)).toString()}";
    } else {
      eventDate = DateFormat('dd MMM yyyy')
          .format(DateFormat(eventDateFormat).parse(event.startDateTime))
          .toString();
    }
    return eventDate;
  }

  String getRsvpDate() {
    return DateFormat('dd MMM yyyy')
        .format(DateFormat(rsvpDateFormat).parse(event.rsvpDate ?? ""))
        .toString();
  }

  void viewEventDateTime() {
    isEventDateTimeShow = !isEventDateTimeShow;
    notifyListeners();
  }

  bool isUserBusinessFollow() {
    if ((event.businessName ?? "").isNotEmpty) {
      return event.isFollowBusiness == 1;
    } else {
      return event.isFollow == 1;
    }
  }

  void updateCurrentIndex(int value) {
    currentIndex = value;
    notifyListeners();
  }

  getSms() {
    return "${pref.userData?.userName ?? pref.userData?.fullName} would like to share an event with you. ${event.title}\nhttps://api.beemxyz.com/user/events/${event.eId}";
  }

  String getCopyText() {
    return "https://api.beemxyz.com/user/events/${event.eId}";
  }

  Future<void> copyLink() async {
    await Clipboard.setData(ClipboardData(text: getCopyText()));
    commonSnackBar("link copied...");
  }

  int getTimeDifference() {
    // var currentServerDate = DateTime.now()/*.add(const Duration(days: 1))*/;
    currentServerDate =
        ((event.currentServerDate).toDateTime() ?? DateTime.now());
    // Log.debug("GetCurrentDate: $currentServerDate, ${currentServerDate.add(const Duration(days: 1))}");
    DateTime parseDate;
    if (event.eventUtcTime.isNotEmpty) {
      parseDate =
          DateFormat(eventUtcDateFormat).parse(event.eventUtcTime, true);
    } else {
      parseDate = DateFormat(eventDateFormat).parse(event.startDateTime);
    }
    var inputDate = DateTime.parse(parseDate.toString());

    // Log.debug("EventDateAndTime: $inputDate, ${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
    var eventCheckIdDate = DateTime.parse(
        "${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");

    _timer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
      currentServerDate = currentServerDate.add(const Duration(seconds: 1));
      difference = (eventCheckIdDate).difference(currentServerDate);
      // Log.debug("CheckDifference: $difference, ${difference?.isNegative}");
      if (difference?.isNegative == true) {
        _timer?.cancel();
      }
      notifyListeners();
      checkActiveEventStatus();
    });

    return 0;
  }

  bool isCheckInEligible() {
    for (var element in event.eventDates) {
      // Log.debug("eventDates day :${element.startUtc}");
      DateTime startDate;
      if ((element.startUtc ?? "").isNotEmpty) {
        startDate = DateFormat(eventDateFormat).parse(
            element.startUtc ??
                "${element.date} ${element.start ?? DateTime.now().toString()}",
            (element.startUtc ?? "").isNotEmpty);
      } else {
        startDate = DateFormat(eventDateFormat).parse(
            "${element.date} ${element.start ?? DateTime.now().toString()}");
      }

      var startInputDate = DateTime.parse(startDate.toString());

      // Log.debug("parseDate :::${startDate}");
      // Log.debug("inputDate :::${startInputDate}");
      // Log.debug("inputDate Local:::${startInputDate.toLocal()}");

      if ((startInputDate.day == currentServerDate.day) &&
          (startInputDate.month == currentServerDate.month)) {
        var timeDuration = startInputDate.difference(currentServerDate);
        // var timeDuration = DateTime.parse(element.date).difference(serverDate);
        // Log.error("serverDateStart:: :$timeDuration");

        if (timeDuration.isNegative) {
          // DateTime endDate = DateFormat(eventDateFormat).parse("${element.date} ${element.end ?? DateTime.now().toString()}");
          DateTime endDate;
          if ((element.endUtc ?? "").isNotEmpty) {
            endDate = DateFormat(eventDateFormat).parse(
                element.endUtc ??
                    "${element.date} ${element.end ?? DateTime.now().toString()}",
                (element.endUtc ?? "").isNotEmpty);
          } else {
            endDate = DateFormat(eventDateFormat).parse(
                "${element.date} ${element.end ?? DateTime.now().toString()}");
          }

          /*DateTime endDate = DateFormat(eventDateFormat)
              .parse(element.endUtc ?? "${element.date} ${element.end ?? DateTime.now().toString()}", (element.endUtc ?? "").isNotEmpty);*/
          var endInputDate = DateTime.parse(endDate.toString());
          if ((endInputDate.day == currentServerDate.day) &&
              (endInputDate.month == currentServerDate.month)) {
            var timeDuration = endInputDate.difference(currentServerDate);
            //  Log.error("serverDateEnd:: :$timeDuration");
            return !timeDuration.isNegative;
          } else {
            return false;
          }
        } else {
          return timeDuration.inHours < 1 && !timeDuration.isNegative;
        }
      } else {
        return false;
      }
    }

    return false;
  }

  Future<void> onBusinessChat() async {
    var hasConversation = await database
        .getBusinessConversation(
          pref.userData?.id,
          event.businessId ?? "",
          ConvType.business.index + 1,
        )
        .getSingleOrNull();
    if (hasConversation == null) {
      createBusinessChat();
    } else {
      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, event.businessId ?? "", '');
      inbox = inbox?.copyWith(message: "enquiry about ${event.title}");
      Navigator.of(context)
          .pushNamed(BusinessChatView.routeName, arguments: inbox);
    }
  }

  void createBusinessChat() {
    socket.emitWithAck("createBusinessConversation", data: {
      "to": event.businessId ?? "",
      "from": pref.userData?.id,
      "type": ConvType.business.index + 1,
      "chatCategory": "${event.title} enquiry",
      "employee": "",
      "employeeId": "",
      "businessAddressId": "",
    }, handler: (data) async {
      Log.debug("MainProvider.createConversation: $data");
      Log.debug("MainProvider.createConversation: ${data["chatCategory"]}");

      data["senderId"] = pref.userData?.id;
      data["businessAddressId"] = "";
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
      // data["chatCategory"] = "event enquiry";
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.receiverId ?? ""]);

      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, event.businessId ?? "", data["chatCategory"]);
      inbox = inbox?.copyWith(message: "enquiry about ${event.title}");

      Navigator.of(context)
          .pushNamed(BusinessChatView.routeName, arguments: inbox);
    });
  }

  int getDescLine() {
    final numLines = '\n'.allMatches(event.description ?? "").length + 1;
    // Log.debug("GetDescLine: $numLines");
    return numLines;
  }

  void onTapUserChat() async {
    if ((event.businessId ?? "").isNotEmpty) {
      onBusinessChat();
      return;
    }
    handleLoader(true);
    var hasConversation = await database
        .getConversation(pref.userData?.id, event.userId, 1)
        .getSingleOrNull();

    if (hasConversation == null) {
      socket.emitWithAck("createConversation", data: {
        "to": event.userId,
        "from": pref.userData?.id,
        "type": 1,
        "chatCategory": "${event.title} enquiry",
      }, handler: (data) async {
        //   print("EventDetailsProvider.createConversation: $data");
        //   print("EventDetailsProvider.createConversation: ${data["chatCategory"]}");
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
            await database.getInboxData(pref.userData!.id!, event.userId ?? "");

        handleLoader(false);
        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox =
          await database.getInboxData(pref.userData!.id!, event.userId ?? "");
      handleLoader(false);
      Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
    }
  }
}

enum EventType { upcoming, posted, profile }

enum ActiveEventStatus { upcoming, onGoing, completed }

class EventArgument {
  final EventType? type;
  final String id;
  final String? notificationId;

  EventArgument({this.type, required this.id, this.notificationId});
}
