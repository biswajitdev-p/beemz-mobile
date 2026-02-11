part of 'create_event_view.dart';

enum CameraSource { photo, video }

class CreateEventProvider extends BaseProvider {
  GlobalKey<FormState> cancelFormKey = GlobalKey();
  TextEditingController reasonController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController eventNameController = TextEditingController();
  TextEditingController eventDescController = TextEditingController();
  TextEditingController eventLocationController = TextEditingController();
  TextEditingController eventDateController = TextEditingController();
  TextEditingController eventTimeController = TextEditingController();
  TextEditingController rsvpDateController = TextEditingController();
  DateRangePickerController datePickerController = DateRangePickerController();
  EventModel? eventArgument;
  Addresses? selectedAddress;
  String address = '';
  final EventListRepository _eventListRepository = Singletons.I<EventListRepository>();
  final SocialsRepository _socialsRepository = Singletons.I<SocialsRepository>();
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final ImagePicker imagePicker = ImagePicker();
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];
  String selectedDuration = "";
  DateTime selectedDate = DateTime.now();
  DateTime? selectedRsvpDate;
  TimeOfDay selectedTime = TimeOfDay.now();
  List<String> uploadImages = [];
  double latitude = 0.0;
  double longitude = 0.0;
  TextEditingController eventColorController = TextEditingController();
  TextEditingController eventTotalGuestController = TextEditingController();
  List<SocialEventAddressData> listOfLocation = [];
  List<MediaClass> media = [];
  List<MediaClass> deleteImageVideoList = [];
  VideoPlayerController? videoController;
  String? selectedEventType;
  EventLimitationData? eventLimitationData;
  String? eventTime;
  bool privateSwitch = false;
  bool linkListCheckBox = true;
  bool followListCheckBox = true;
  bool deleteAutoCheckBox = true;
  bool guestListShow = true;
  bool isMultiCheckInEnable = false;
  List<String> invitePeopleId = [];
  List<String> oldInvitePeopleId = [];
  List<String> visibilityList = [];
  List<String>? selectedDateList;
  List<EventDateTimeData> eventDateTimeList = [];
  String? startedDate;
  String? endDate;
  String eventDateFormat = "yyyy-MM-dd HH:mm:ss";
  int isEventDatesUpdate = 0;
  int isAddressUpdate = 0;

  Duration? visibilityDuration;

  Duration? difference;
  int activeEventStatus = -1;
  DateTime currentServerDate = DateTime.now();
  Timer? _timer;

  CreateEventProvider(super.context, {required this.eventArgument}) {
    eventLimitationData = pref.limitationData?.personalEvent;
    // selectedDuration = visibilityList.first;
    setUpdateEventData();
    getCurrentLocation();
    // getTimeZone();
  }

  void setUpdateEventData() {
    if (eventArgument != null) {
    //  Log.success("Update");
      if (eventArgument?.image != null) {
        eventArgument?.image?.forEach((element) {
          media.add(
            MediaClass(
              imageOrVideoPath: element,
              postUploadType: PostUploadType.networkImage,
            ),
          );
        });
      }
      if (eventArgument?.video != null) {
        eventArgument?.video?.forEach((element) {
          media.add(
            MediaClass(
              imageOrVideoPath: element.video,
              postUploadType: PostUploadType.networkVideo,
              thumbnail: element.thumbnail,
            ),
          );
        });
      }
      eventNameController.text = eventArgument?.title ?? "";
      eventDescController.text = eventArgument?.description ?? "";
      eventDateTimeList = List<EventDateTimeData>.from(eventArgument?.eventDates ?? []);
      selectedDateList = List.from((eventArgument?.eventDates ?? []).map((e) => e.date).toList());

      var inviteList = List<EventInvitationData>.from(eventArgument?.eventInvitations ?? []);
      inviteList= inviteList.where((element) => element.invitedUserId != pref.userData?.id).toList();
      // invitePeopleId = List<String>.from((eventArgument?.eventInvitations ?? []).map((e) => e.invitedUserId).toList());
      // oldInvitePeopleId = List<String>.from((eventArgument?.eventInvitations ?? []).map((e) => e.invitedUserId).toList());
      invitePeopleId = List<String>.from((inviteList).map((e) => e.invitedUserId).toList());
      oldInvitePeopleId = List<String>.from((inviteList).map((e) => e.invitedUserId).toList());
      showCalenderDate(isFromNew: true);
      /*eventDateController.text = DateFormat('dd MMM yyyy').format(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventArgument?.eventDate ?? "")).toString();
      eventTimeController.text = DateFormat("h:mm a").format(DateFormat("HH:mm:ss").parse(eventArgument?.time ?? ""));*/
      eventColorController.text = eventArgument?.colorCode ?? "";
      eventTotalGuestController.text = (eventArgument?.noOfGuest != null ? eventArgument?.noOfGuest.toString() : "0")!;
      eventArgument?.addresses.forEach((element) {
        listOfLocation.add(SocialEventAddressData(location: element.location, physicalAddress: element.physicalAddress));
      });
      // selectedDuration = "${eventArgument?.duration.toString()} hour";
      var selectedMonths = int.parse(eventArgument?.duration.toString() ?? "30") / 30;
      visibilityList.clear();
      visibilityMonthAdd(selectedMonths.floor());

      // Log.debug("GetSelectedMonths: $selectedMonths");

      privateSwitch = eventArgument?.visibility == 0 ? false : true;
      linkListCheckBox = eventArgument?.visibility == 2 ? true : false;
      followListCheckBox = eventArgument?.visibility == 3 ? true : false;
      guestListShow = eventArgument?.isGuestShow == 1;
      eventArgument?.visibility == 1 ? ((followListCheckBox = true) && (linkListCheckBox = true)) : false;
      selectedEventType = (eventArgument?.businessName != null) ? "1" : "0";
      isMultiCheckInEnable = eventArgument?.isCheckIn == 2;

      if (!eventArgument!.rsvpDate.isNullOrEmpty) {
        rsvpDateController.text = eventArgument?.rsvpDate ?? "";

        Duration rsvpDateDuration = DateTime.parse(eventArgument?.rsvpDate ?? "").difference(DateTime.now());
        // Log.debug("rsvpDateDuration :${rsvpDateDuration.isNegative} :${rsvpDateDuration.inHours}");
        selectedDate = rsvpDateDuration.isNegative ? DateTime.now() : DateTime.parse(eventArgument?.rsvpDate ?? "").toLocal();
      //  Log.error("selectedDate ::${selectedDate.toString()}");
      }
      //notifyListeners();
    }
  }

  int getTimeDifference() {
    // var currentServerDate = DateTime.now()/*.add(const Duration(days: 1))*/;
    currentServerDate = ((eventArgument?.currentServerDate ?? "").toDateTime() ?? DateTime.now());
    // Log.debug("GetCurrentDate: $currentServerDate, ${currentServerDate.add(const Duration(days: 1))}");
    DateTime parseDate = DateFormat(eventDateFormat).parse(eventArgument!.startDateTime);
    var inputDate = DateTime.parse(parseDate.toString());

    // Log.debug("EventDateAndTime: $inputDate, ${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
    var eventCheckIdDate = DateTime.parse("${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");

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

  checkActiveEventStatus() {
    if (difference == null) {
      activeEventStatus = -1;
      notifyListeners();
      //return false;
    } else if (difference!.isNegative) {
      DateTime parseDate = DateFormat(eventDateFormat).parse(eventArgument!.endDateTime);
      var inputDate = DateTime.parse(parseDate.toString());

      // Log.debug("EventEndDateAndTime: $inputDate, ${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
      var eventEndDateTime = DateTime.parse("${inputDate.toString().split(" ")[0]} ${inputDate.toString().split(" ")[1]}");
      var checkDifference = (eventEndDateTime).difference(currentServerDate);
      // Log.debug("checkDifference: $checkDifference");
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

  void setSelectedDuration(String value) {
    selectedDuration = value;
    notifyListeners();
  }

  void setSelectedEventType(String? value) {
    selectedEventType = value;
    if (selectedEventType == "1") {
      eventLimitationData = pref.limitationData?.businessEvent;
    } else {
      eventLimitationData = pref.limitationData?.personalEvent;
    }
    notifyListeners();
  }

  void onGuestList() {
    Navigator.of(context).pushNamed(
      GuestListView.routeName,
      arguments: GuestDataArguments(id: eventArgument?.eId ?? "", isPrivate: eventArgument?.visibility != 0, userId: eventArgument?.userId ?? ""),
    );
  }

  Future<DateTime?> showDatePickerDialog(BuildContext context) async {
  //  Log.error("selectedDate ::::${selectedDate.toString()}");

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: (eventArgument != null && eventArgument?.rsvpDate != null) ? selectedDate : DateTime.now() /*DateTime.now().add(const Duration(days: 1))*/,
      firstDate: (eventArgument != null && eventArgument?.rsvpDate != null)
          ? DateTime.now()
          // : DateTime.now().add(const Duration(days: 1)),
          : DateTime.now(),
      lastDate: DateTime.parse((selectedDateList ?? []).last),
    );
    return date;
  }

  void selectDate(DateTime? newDate) {
    if (newDate == null) {
      rsvpDateController.text = rsvpDateController.text;
    } else if (newDate.toString().isNotEmpty) {
      selectedDate = newDate;
      // Log.debug("selected = $selectedDate");
      rsvpDateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
    }
    notifyListeners();
  }

  void selectTime(TimeOfDay? newTime) {
    if (newTime == null) {
      eventTimeController.text = eventTimeController.text;
      // Log.debug("date :$eventTime");
      eventTime = DateFormat("HH:mm:ss").format(DateFormat.jm().parse(eventTimeController.text));
    } else if (newTime.toString().isNotEmpty) {
      selectedTime = newTime;
      eventTimeController.text = newTime.format(context);
      //convert 24 hours
      eventTime = DateFormat("HH:mm:ss").format(DateFormat.jm().parse(eventTimeController.text));
      // Log.debug("eventTime = $eventTime");
    }
    notifyListeners();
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
  Future<void> onCreateNext() async {
    if (formKey.currentState!.validate()) {
      if (listOfLocation.where((element) => (element.physicalAddress ?? "").isEmpty).toList().isEmpty) {
        if (eventDateTimeList.where((element) => (element.start ?? "").isEmpty || (element.end ?? "").isEmpty).toList().isEmpty) {
          var videos = media.where((element) => element.postUploadType == PostUploadType.video).map((e) => e.imageOrVideoPath).toList();
          var images = media.where((element) => element.postUploadType == PostUploadType.image).map((e) => e.imageOrVideoPath).toList();

         
          commonSnackBar("uploading…please wait");
          processData<MultipleImageVideoResponse>(_socialsRepository.uploadMultipleImageVideo(videos: videos, images: images), onSuccess: (data) {
         
            commonSnackBar("upload complete");
            createEvent(data);
          });
        } else {
          commonSnackBar("please enter start and end times for each event date");
          
          return;
        }
      } else {
        commonSnackBar("please enter location address");
     
      }
    }

    /*eventNameController.clear();
    eventDescController.clear();
    eventLocationController.clear();
    eventDateController.clear();
    eventTimeController.clear();*/
  }

  getCurrentLocation() async {
    try {
      var position = await GeolocatorPlatform.instance.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high));
      var currentLatLng = LatLng(position.latitude, position.longitude);
      if (currentLatLng == null) return;
      List<Placemark> placeMarksAddress = await placemarkFromCoordinates(currentLatLng!.latitude, currentLatLng!.longitude);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      // Log.debug("placeMarksAddress --> $placeMarksAddress");
      selectedAddress = Addresses(latitude: currentLatLng.latitude, longitude: currentLatLng.longitude);

      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  void onTapLocation() {
    Navigator.of(context)
        .pushNamed(LocationView.routeName,
            arguments: AddressArgument(
              type: (selectedAddress?.latitude ?? 0.0) == 0.0 ? '' : 'updateAddress',
              latitude: selectedAddress?.latitude ?? 0.0,
              longitude: selectedAddress?.longitude ?? 0.0,
            ))
        .then((addresses) async {
      if (addresses != null && addresses is Addresses) {
        selectedAddress = addresses;
        latitude = selectedAddress!.latitude!;
        longitude = selectedAddress!.longitude!;
      //  debugPrint("address is ${addresses.toJson()}");
        getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses);
      }
    });
  }

  getAddressFromLatLng(double? latitude, double? longitude, Addresses? addresses) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      // Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      // Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      listOfLocation.add(SocialEventAddressData(physicalAddress: address, location: LocationData(coordinates: [longitude, latitude])));
      if (eventArgument != null) {
        isAddressUpdate = 1;
      }

      // Log.debug("listAddress = ${listOfLocation.first.location?.coordinates}");
      // Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  void createEvent(MultipleImageVideoResponse imageAndVideoData) async {
    context.hideKeyboard();
    for (var element in eventDateTimeList) {
      element.timeZone = element.timeZone ?? placeAddress.country;
    }

    if (eventArgument != null) {
      if (rsvpDateController.text.isNullOrEmpty && activeEventStatus == ActiveEventStatus.onGoing.index) {
        rsvpDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
        // Log.debug("rsvpDateController.text :${rsvpDateController.text}");
      }

      //var dateValue = DateFormat("yyyy-MM-dd").format(DateFormat("dd MMM yyyy").parse(eventDateController.text)).toString();
      List<String> newInviteList = [];
      for (var element in invitePeopleId) {
        if (!oldInvitePeopleId.contains(element)) {
          newInviteList.add(element);
        }
      }

      var oldPrivateSwitch = eventArgument?.visibility == 1 ? true : false;

      var startDateTime = "${eventDateTimeList.first.date} ${eventDateTimeList.first.start}";

      var updateEventData = CreateEventRequest(
        title: eventNameController.text.trim(),
        isTitle: (eventArgument?.title ?? "").trim() == eventNameController.text.trim() ? 0 : 1,
        description: eventDescController.text.trim(),
        isDescription: (eventArgument?.description ?? "").trim() == eventDescController.text.trim() ? 0 : 1,
        isGuestShow: guestListShow ? 1 : 0,
        image:
            imageAndVideoData.images + media.where((element) => element.postUploadType == PostUploadType.networkImage).map((e) => e.imageOrVideoPath).toList(),
        video: imageAndVideoData.video +
            media
                .where((element) => element.postUploadType == PostUploadType.networkVideo)
                .map((e) => VideoResponse(video: e.imageOrVideoPath, thumbnail: e.thumbnail ?? ""))
                .toList(),
        colorCode: eventColorController.text.trim(),
        // eventDate: dateValue,
        // time: eventTime ?? DateFormat("HH:mm:ss").format(DateFormat.jm().parse(eventTimeController.text)),
        address: listOfLocation
            .map(
              (e) => SocialEventAddressData(
                physicalAddress: e.physicalAddress,
                location: LocationData(coordinates: e.location?.coordinates ?? [0.0, 0.0], type: "Point"),
              ),
            )
            .toList(),
        visibility: !privateSwitch
            ? 0
            : linkListCheckBox && followListCheckBox
                ? 1
                : linkListCheckBox
                    ? 2
                    : followListCheckBox
                        ? 3
                        : 0,
        /*visibilityPrivate: privateSwitch ? 1 : 0,
        visibilityPublic: !privateSwitch ? 1 : 0,*/
        visibilityPrivate: privateSwitch == oldPrivateSwitch
            ? 0
            : privateSwitch
                ? 1
                : 0,
        visibilityPublic: privateSwitch == oldPrivateSwitch
            ? 0
            : !privateSwitch
                ? 1
                : 0,
        noOfGuest: eventTotalGuestController.text.toInt(),
        eventDates: eventDateTimeList,
        isEventDates: isEventDatesUpdate,
        isAddress: isAddressUpdate,
        // eventUtcTime: startDateTime,
        eventUtcTime: "${(startDateTime.toDateTime())?.toUtc()}",
        startDateTime: "${eventDateTimeList.first.date} ${eventDateTimeList.first.start}",
        endDateTime: "${eventDateTimeList.last.date} ${eventDateTimeList.last.end}",
        duration: int.parse(selectedDuration.toString().split(' ').first) * 30,
        isBusiness: selectedEventType == "1" ? 1 : 0,
        businessId: selectedEventType == "1" ? (pref.businessData?.id ?? pref.userData?.businessId) : null,
        isCheckIn: (selectedDateList != null && selectedDateList!.length > 1) ? 2 : 1,
        rsvpDate: rsvpDateController.text,
        deleteImages: deleteImageVideoList.where((element) => element.postUploadType == PostUploadType.networkImage).map((e) => e.imageOrVideoPath).toList(),
        inviteUserIdList: newInviteList,
        deleteVideos: deleteImageVideoList
            .where((element) => element.postUploadType == PostUploadType.networkVideo)
            .map((e) => VideoResponse(video: e.imageOrVideoPath, thumbnail: e.thumbnail ?? ""))
            .toList(),
      );
      //handleLoader(true);
      await processData(
        _eventListRepository.updateEvent(
          id: eventArgument?.eId ?? "",
          createEventRequest: updateEventData,
        ),
        showLoading: true,
        onSuccess: (data) {
          eventBus.fire(AppConstants.updateEvent);
          var geoTag = GeoTag(
            location: LocationData(
              type: "Point",
              coordinates: updateEventData.address.first.location?.coordinates ?? [],
            ),
            address: updateEventData.address.first.physicalAddress?.trim(),
            name: updateEventData.address.first.physicalAddress?.trim(),
          );

          AddEditGroupData addEditGroupData = AddEditGroupData(
              title: updateEventData.title.trim(),
              description: updateEventData.description.trim(),
              address: (updateEventData.address.first.physicalAddress ?? "").trim(),
              image: (updateEventData.image).isNotEmpty
                  ? (updateEventData.image).first
                  : (updateEventData.video).isNotEmpty
                      ? updateEventData.video.first.thumbnail
                      : "",
              isPrivate: updateEventData.visibility != 0,
              geoTag: geoTag);
          processData(
            _chatRepository.editGroup(
              grouId: eventArgument?.eId ?? "",
              addEditGroupData: addEditGroupData,
            ),
            showLoading: true,
            onFailure: (error) {
              //handleLoader(false);
            },
            onSuccess: (data) {
              socket.emitWithAck(
                'createGroupConversation',
                data: {
                  'userId': pref.userData?.id ?? "",
                  'groupId': eventArgument?.eId ?? "",
                  // "chatCategory": "${updateEventData.title.trim()} enquiry",
                },
                handler: (data) async {
           //       Log.success("Data ::- $data");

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
                  Singletons.I.eventBus.fire("editGroupInfo", addEditGroupData);

                  //handleLoader(false);

                  Navigator.of(context).pushReplacementNamed(
                    EventCreateCancelView.routeName,
                    arguments: SuccessArgument(
                      date: eventDateController.text,
                      time: eventTimeController.text,
                      isBack: true,
                      visible: 0,
                      businessId: eventArgument?.businessId ?? "",
                      isUpdated: true,
                      eventId: eventArgument?.eId ?? "",
                      eventModel: eventArgument,
                    ),
                  );
                },
              );
            },
          );
        },
        onFailure: (error) {
          handleLoader(false);
        },
      );
    } else {
      var startDateTime = "${eventDateTimeList.first.date} ${eventDateTimeList.first.start}";

      var createEventData = CreateEventRequest(
        title: eventNameController.text.trim(),
        description: eventDescController.text.trim(),
        image: imageAndVideoData.images,
        video: imageAndVideoData.video,
        colorCode: eventColorController.text.trim(),
        isGuestShow: guestListShow ? 1 : 0,
        // eventDate: dateValue,
        eventDates: eventDateTimeList,
        eventUtcTime: "${(startDateTime.toDateTime())?.toUtc()}",
        // startDateTime: getStartEndDateTime(isFromStart: true),
        // endDateTime: getStartEndDateTime(isFromStart: false),
        startDateTime: "${eventDateTimeList.first.date} ${eventDateTimeList.first.start}",
        endDateTime: "${eventDateTimeList.last.date} ${eventDateTimeList.last.end}",
        // time: eventTime?.trim() ?? DateFormat("HH:mm:ss").format(DateFormat.jm().parse(eventTimeController.text)),
        address: listOfLocation
            .map(
              (e) => SocialEventAddressData(
                physicalAddress: e.physicalAddress,
                location: LocationData(coordinates: e.location?.coordinates ?? [0.0, 0.0], type: "Point"),
              ),
            )
            .toList(),
        visibility: privateSwitch == false
            ? 0
            : linkListCheckBox == true && followListCheckBox == true
                ? 1
                : linkListCheckBox == true
                    ? 2
                    : followListCheckBox == true
                        ? 3
                        : 0,
        noOfGuest: eventTotalGuestController.text.toInt(),
        duration: int.parse(selectedDuration.toString().split(' ').first) * 30,
        isBusiness: selectedEventType == "1" ? 1 : 0,
        businessId: selectedEventType == "1" ? (pref.businessData?.id ?? pref.userData?.businessId) : null,
        inviteUserIdList: invitePeopleId,
        isCheckIn: (selectedDateList != null && selectedDateList!.length > 1) ? 2 : 1,
        rsvpDate: rsvpDateController.text,
      );
      // Log.debug("create  ${jsonEncode(createEventData)}");
      //handleLoader(true);
      await processData<EventModel>(
        _eventListRepository.createEventPost(
          createEventRequest: createEventData,
        ),
        showLoading: true,
        onSuccess: (data) {
          eventBus.fire(AppConstants.updateEvent);
          createChat(createEventData, data);
        },
      );
    }
  }

  void showColorPicker() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        title: const Text("Pick a color!"),
        titlePadding: const EdgeInsets.all(20),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ColorPicker(
              onColorChanged: (color) {
                eventColorController.text = color.toHex(leadingHashSign: true);
                notifyListeners();
              },
              pickerColor: eventColorController.text.isNotEmpty ? hexToColor(eventColorController.text) : context.colorScheme.primary,
              paletteType: PaletteType.hueWheel,
              displayThumbColor: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (eventColorController.text.isEmpty) {
                eventColorController.text = "#6200EE";
                notifyListeners();
              }
              Navigator.of(context).pop();
            },
            child: Text(S.of(context).btnOkay),
          ),
        ],
      ),
    );
  }

  void removeLocation(index) {
    listOfLocation.removeAt(index);
    notifyListeners();
  }

  void removeMedia(MediaClass mediaPath) {
    media.remove(mediaPath);
    deleteImageVideoList.add(
      MediaClass(imageOrVideoPath: mediaPath.imageOrVideoPath, postUploadType: mediaPath.postUploadType, thumbnail: mediaPath.thumbnail),
    );
    notifyListeners();
  }

  Color hexToColor(String code) {
    return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }

  Future pickImageVideo() async {
    image_picker.ImageSource? result = await ImagePickerDialog.show(context: context, forMedia: true);

    if (result != null) {
      if (result == image_picker.ImageSource.camera) {
        CameraSource? source = await openMediaDialog();
        if (source != null) {
          File? result;
          switch (source) {
            case CameraSource.photo:
              result = await ImagePicker(imageSource: image_picker.ImageSource.camera).pickImage(context, isShowDialog: true);
              break;
            case CameraSource.video:
              result = await ImagePicker(imageSource: image_picker.ImageSource.camera).pickVideo(context);
              break;
          }
          // Log.debug("GetVideoPath: $result");
          if (result != null) {
            // Log.debug("GetVideoPath5689: $result");
            handleLoader(true);
            /*ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("please wait...compressing video"),
              ),
            );*/
            setMedia(FilePickerResult(
                [PlatformFile(path: result.path, name: path.basename(result.path), size: File(result.path).readAsBytesSync().lengthInBytes)])).then((value) {
              handleLoader(false);
              /*ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("compress completed"),
                ),
              );*/
              media = value;
              notifyListeners();
            });
          }
        }
      } else {
        FilePickerResult? result = await ImagePicker(imageSource: image_picker.ImageSource.gallery).pickMultipleImageVideo(context, isShowDialog: false);
        if (result != null) {
          handleLoader(true);
          /* ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("please wait...compressing video"),
            ),
          );*/
          setMedia(result).then((value) {
          //  Log.error("value :::::$value");
            handleLoader(false);
            /*ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("compress completed"),
              ),
            );*/
            media = value;
            notifyListeners();
          });
        }
      }
    }
  }


  Future<CameraSource?> openMediaDialog() async {
    final theme = Theme.of(context);
    final dialogTheme = theme.dialogTheme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return showDialog<CameraSource>(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.hardEdge,
          backgroundColor: AppColor.white,
          elevation: 8,
          insetPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 8),
            constraints: const BoxConstraints(maxHeight: AdaptiveBreakpoints.small),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(S.current.labelSelectCameraSource, style: dialogTheme.titleTextStyle, textAlign: TextAlign.center),
                const Gap(16),
                ListTile(
                  onTap: () => Navigator.of(context).pop(CameraSource.video),
                  title: Text(S.current.video),
                  leading: Icon(Icons.videocam, color: colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                ListTile(
                  onTap: () => Navigator.of(context).pop(CameraSource.photo),
                  title: Text(S.current.photo),
                  leading: Icon(Icons.photo, color: colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                InkWell(
                  onTap: Navigator.of(context).pop,
                  splashColor: context.colorScheme.error.withOpacity(0.1),
                  highlightColor: context.colorScheme.error.withOpacity(0.05),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      S.of(context).btnCancel,
                      style: textTheme.labelLarge
                          ?.copyWith(color: colorScheme.error),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<List<MediaClass>> setMedia(FilePickerResult result) async {
    // Log.debug("GetVideoPath123: $result");
    List<MediaClass> mediaClass = media;

    for (var path in result.paths) {
      var index = result.paths.indexOf(path);
      var imageLength = int.parse(eventLimitationData?.noOfAttachment.toString() ?? "5");
      if (index < imageLength && mediaClass.length < imageLength) {
        var extensionName = path?.split(".").last.toLowerCase();
        // Log.debug("path = $path");
        if (extensionName == "png" || extensionName == "jpeg" || extensionName == "jpg") {
          if (isFileLarge(path ?? "", maxMb: (pref.limitationData?.event?.images ?? "5").toInt())) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("event photo size should be up to ${pref.limitationData?.event?.images} mb")),
            );
          } else {
            mediaClass.add(MediaClass(imageOrVideoPath: path!, postUploadType: PostUploadType.image));
          }
        } else if (extensionName == "mpg" ||
            extensionName == "m4v" ||
            extensionName == "mkv" ||
            extensionName == "webm" ||
            extensionName == "mov" ||
            extensionName == "avi" ||
            extensionName == "mp4") {
          if (isFileLarge(path ?? "", maxMb: (pref.limitationData?.event?.video ?? "5").toInt())) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("event video size should be up to ${pref.limitationData?.event?.video} mb")),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("please wait...compressing video"),
              ),
            );
            MediaInfo? mediaInfo = await VideoCompressV2.compressVideo(
              path!,
              quality: VideoQuality.Res1280x720Quality,
              deleteOrigin: false,
              includeAudio: true,
            );

            // Log.debug("MediaInfo: $mediaInfo");

            final fileName = await VideoThumbnail.thumbnailFile(
              video: mediaInfo!.path!,
              thumbnailPath:
                  Platform.isIOS ? (await path_provider.getApplicationDocumentsDirectory()).path : (await path_provider.getExternalStorageDirectory())!.path,
              imageFormat: ImageFormat.JPEG,
              maxHeight: 64,
              quality: 100,
            );

            // Log.debug("FileName: $fileName");

            media.add(MediaClass(imageOrVideoPath: mediaInfo.file!.path, postUploadType: PostUploadType.video, thumbnail: fileName));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("compress completed"),
              ),
            );
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("please select upto $imageLength image or video.")),
        );
        break;
      }
    }
    return mediaClass;
  }

  void onChangeSwitch(String key, bool isSwitch) {
    if (key == "private") {
      // Log.debug("isSwitch = $isSwitch");
      if (isSwitch) {
        followListCheckBox = true;
        linkListCheckBox = true;
      }
      privateSwitch = isSwitch;
    }
    notifyListeners();
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "followList") {
      if (linkListCheckBox) {
        followListCheckBox = value;
      }
    } else if (key == "linkList") {
      if (followListCheckBox) {
        linkListCheckBox = value;
      }
    } else if (key == "deleteAutomatic") {
      deleteAutoCheckBox = value;
    } else if (key == "guestListShow") {
      guestListShow = value;
    } else if (key == "multiCheckInEnable") {
      isMultiCheckInEnable = value;
    }
    notifyListeners();
  }

  void createChat(CreateEventRequest event, EventModel successData) {
    var geoTag = GeoTag(
      location: LocationData(
        type: "Point",
        coordinates: event.address.first.location?.coordinates ?? [],
      ),
      address: event.address.first.physicalAddress?.trim(),
      name: event.address.first.physicalAddress?.trim(),
    );

    processData<dynamic>(
        _chatRepository.createGroup(map: {
          'title': event.title.trim(),
          // 'chatCategory': "${event.title.trim()} enquiry",
          'description': event.description.trim(),
          'address': event.address.first.physicalAddress?.trim(),
          'geoTag': geoTag,
          'isPrivate': event.visibility != 0,
          'members': "",
          'image': (event.image).isNotEmpty
              ? (event.image).first
              : (event.video).isNotEmpty
                  ? event.video.first.thumbnail
                  : "",
          'eventId': successData.eId,

          /// 1 - Image, 2 - Video Thumb, 0 - Without Image/Video
          'isFromEvent': (event.image).isNotEmpty
              ? 1
              : (event.video).isNotEmpty
                  ? 2
                  : 0,
        }), onSuccess: (response) {
      handleLoader(true);
      socket.emitWithAck(
        'createGroupConversation',
        data: {'userId': pref.userData?.id ?? "", 'groupId': response['groupId']},
        handler: (data) async {
         // Log.success("Data ::- $data");

         // print("EventDetails.createConversation: $data");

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
          // data["chatCategory"] = "${event.title.trim()} enquiry";
          Conversation conversation = Conversation.fromJson(data);
          // Log.debug("GetConversationData: ${conversation.groupData?.toJson()}");
          await database.insertConversation(conversation);
          socket.join([conversation.chatId ?? ""]);

          /*var inbox = await database.getGroupInboxData(pref.userData!.id!, conversation.groupId!);
          Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inbox);*/

          handleLoader(false);
          Navigator.of(context).pushReplacementNamed(
            EventCreateCancelView.routeName,
            arguments: SuccessArgument(
              date: eventDateController.text,
              time: eventTimeController.text,
              isBack: true,
              visible: 0,
              businessId: successData.businessId ?? "",
              eventId: successData.eId ?? "",
              eventModel: successData,
            ),
          );
        },
      );
    });
  }

  Future<void> invitePeople() async {
   // Log.success("InvitePeople => $invitePeopleId");
    dynamic value = await Navigator.of(context).pushNamed(SelectInvitePeopleView.routeName,
        arguments: SelectInvitePeopleArguments(
            userIdList: invitePeopleId,
            alreadySelectedList: eventArgument != null ? List<String>.from((eventArgument?.eventInvitations ?? []).map((e) => e.invitedUserId).toList()) : [],
            isBusiness: selectedEventType == "1",
            isFromUpdate: eventArgument != null,
            eventModel: eventArgument));

   // Log.success("push value ->$value");

    if (value != null && value != true) {
      invitePeopleId = value as List<String>;
      notifyListeners();
    }
  }

  void onLocationValueChanged(SocialEventAddressData locationData, String value) {
    var index = listOfLocation.indexWhere((element) => element.location == locationData.location);
    if (index != -1) {
      listOfLocation[index].physicalAddress = value;
      if (eventArgument != null) {
        isAddressUpdate = 1;
      }
      // notifyListeners();
    }
  }

  void onCancel() {
    showDialog(
      context: context,
      builder: (_) => CancelDialog(
        formKey: cancelFormKey,
        reasonController: reasonController,
        onCancelPress: onTapCancelEvent,
      ),
    );
  }

  Future<void> onTapCancelEvent() async {
    if (cancelFormKey.currentState!.validate()) {
      await processData(
          _eventListRepository.cancelEvent(
            id: eventArgument?.eId ?? "",
            cancelReasonRequest: CancelReasonRequest(reason: reasonController.text.trim(), isCancle: 1),
          ), onSuccess: (data) {
        /*DateTime parseDate = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventArgument?.eventDate ?? "");
        var inputDate = DateTime.parse(parseDate.toString());
        var outputFormat = DateFormat('dd MMM yyyy');
        var date = outputFormat.format(inputDate);*/

        DateTime parseDate = DateFormat(eventDateFormat).parse(eventArgument?.startDateTime ?? "");
        var inputDate = DateTime.parse(parseDate.toString());
        var outputFormat = DateFormat('dd MMM yyyy');
        var date = outputFormat.format(inputDate);
        eventBus.fire(AppConstants.updateEvent);

        Navigator.of(context)
            .popAndPushNamed(
          EventCreateCancelView.routeName,
          arguments: SuccessArgument(
            date: date,
            // time: DateFormat('h:mm a').format(DateFormat("HH:mm:ss").parse(eventArgument?.time ?? "")).toString(),
            time: DateFormat('h:mm a').format(DateFormat(eventDateFormat).parse(eventArgument?.startDateTime ?? "")).toString(),
            isBack: false,
            eventId: eventArgument?.eId ?? "",
            businessId: eventArgument?.businessId ?? "",
            eventModel: eventArgument,
          ),
        )
            .then((value) {
          Navigator.pop(context, true);
        });
      });
      reasonController.clear();
    }
  }

  onTapSelectDate() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            height: context.height * .5,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: SfDateRangePicker(
              controller: datePickerController,
              initialSelectedDate: DateTime.now(),
              headerHeight: 60,
              view: DateRangePickerView.month,
              // minDate: DateTime.now().add(const Duration(days: 1)),
              minDate: DateTime.now(),
              selectionMode: DateRangePickerSelectionMode.extendableRange,
              headerStyle: DateRangePickerHeaderStyle(
                textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 18, color: context.colorScheme.primary),
              ),
              showActionButtons: true,
              cancelText: S.of(context).cancel,
              confirmText: S.of(context).ok,
              onSubmit: (value) {
                if (value != null) {
                  showCalenderDate();
                }
              },
              onCancel: () {
                Navigator.pop(context);
              },
              initialSelectedRange: (selectedDateList ?? []).isNotEmpty ? PickerDateRange(getStartDate(), getEndDate()) : null,
            ),
          ),
        );
      },
    );
  }

  // DateTime selectedDate = DateTime.now();

  Future<void> selectRsvpDate(BuildContext context, {required DateTime firstDate, required DateTime lastDate}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedRsvpDate!,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked != null && picked != selectedDate) {
      selectedDate = picked;

      // Log.debug("selectedDate :${selectedDate.toString()}");

      notifyListeners();
    }
  }

  void clearDates() {
    selectedDateList = [];
    eventDateTimeList.clear();
    eventDateController.text = "";
    datePickerController.selectedRange = null;
    rsvpDateController.clear();
    notifyListeners();
  }

  void showCalenderDate({bool isFromNew = false}) {
    if (!isFromNew) {
      selectedDateList = getDaysInBetween(
          datePickerController.selectedRange!.startDate!, datePickerController.selectedRange?.endDate ?? datePickerController.selectedRange!.startDate!);
    }
    // Log.debug("GetAllSelectedDates: $selectedDateList");

    if (!isFromNew) {
      eventDateTimeList.clear();

      for (var element in (selectedDateList ?? [])) {
        eventDateTimeList.add(EventDateTimeData(
          date: element,
        ));
      }
    }

    /*if ((selectedDateList ?? []).isNotEmpty) {
      startedDate = (selectedDateList ?? []).first;
      endDate = (selectedDateList ?? []).last;
      eventDateController.text = startedDate == endDate ? "$startedDate" : "${startedDate ?? ""}" " to " "${endDate ?? startedDate}";
    }*/

    if ((eventDateTimeList).isNotEmpty) {
      var startedDate = (eventDateTimeList).first.date;
      var endDate = (eventDateTimeList).last.date;
      eventDateController.text = startedDate == endDate ? startedDate : "$startedDate" " to " "$endDate";
    }

    if (!isFromNew) {
      Navigator.pop(context);
    }

    if (selectedDateList.isNullOrNotEmpty) {
      visibilityList.clear();
      var visibilityDurationOfMonth = DateTime.parse(selectedDateList!.last).toLocal().difference(DateTime.now().toLocal());
      var totalMonths = (visibilityDurationOfMonth.inDays / 30).floor();

   //   Log.error("totalMonths ::$totalMonths");
      visibilityMonthAdd(totalMonths != -1 ? totalMonths : 0);

      notifyListeners();
    }
  }

  void visibilityMonthAdd(int totalMonths) {
    // Log.debug("visibilityMonthAdd: $totalMonths");
    if (totalMonths == 0) {
      visibilityList.add("1 month");
    } else {
      visibilityList.addAll(List.generate(totalMonths.floor() > 3 ? 3 : totalMonths, (index) => "${index + 1} month"));
    }
    if (totalMonths >= 6) {
      visibilityList.add("6 month");
    }
    if (totalMonths >= 9) {
      visibilityList.add("9 month");
    }
    if (totalMonths > 12) {
      visibilityList.add("12 month");
    }

    // Log.debug("visibilityList :$visibilityList");
    if (eventArgument != null) {
      selectedDuration = visibilityList.last;
    } else {
      selectedDuration = visibilityList.first;
    }

    notifyListeners();
    // Log.debug("visibilityList :${jsonEncode(visibilityList)}");
  }

  List<String> getDaysInBetween(DateTime startDate, DateTime endDate) {
    List<DateTime> days = [];
    for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
      days.add(startDate.add(Duration(days: i)));
    }
    return days.map((e) => e.toLocalString("yyyy-MM-dd")).toList();
  }

  DateTime? getStartDate() {
    if ((selectedDateList ?? []).isNotEmpty) {
      return DateTime.parse((selectedDateList ?? []).first);
    }
    return null;
  }

  DateTime? getEndDate() {
    if ((selectedDateList ?? []).isNotEmpty) {
      return DateTime.parse((selectedDateList ?? []).last);
    }
    return null;
  }

  showTimePickerDialog(BuildContext context, {required String selectedEventTime, required int index, bool isFromStart = true}) async {
    TimeOfDay myEventTime = TimeOfDay.now();
    if (selectedEventTime.isEmpty) {
      myEventTime = TimeOfDay.now();
    } else {
      myEventTime = TimeOfDay(hour: int.parse(selectedEventTime.split(":")[0]), minute: int.parse(selectedEventTime.split(":")[1]));
    }

    showTimePicker(
      context: context,
      initialTime: myEventTime,
      initialEntryMode: TimePickerEntryMode.dial,
      builder: (context, child) {
        return MediaQuery(data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false), child: child!);
      },
    ).then((value) {
      if (value == null) return;
      var selectedTime = "${value.hour.toString().padLeft(2, "0")}:${value.minute.toString().padLeft(2, "0")}";
      // Log.debug("SelectedTime: ${value.hour}, ${value.minute},$selectedTime");

      if (isFromStart) {
        eventDateTimeList[index].start = DateFormat("HH:mm:ss").format(DateFormat("HH:mm").parse(selectedTime ?? ""));
        eventDateTimeList[index].startUtc = getStartEndDateTime(selectedTime: selectedTime, index: index);
        // eventDateTimeList[index].start = startUtc;
        if (eventArgument != null) {
          isEventDatesUpdate = 1;
        }
      } else {
        var endDateTime = DateFormat("yyyy-mm-dd HH:mm:ss").format(DateFormat("HH:mm").parse(selectedTime)).toDateTime() ?? DateTime.now();
        DateTime utcDate = endDateTime.toUtc();
        var endUtc = utcDate.toIso8601String();
        eventDateTimeList[index].end = DateFormat("HH:mm:ss").format(DateFormat("HH:mm").parse(selectedTime ?? ""));
        eventDateTimeList[index].endUtc = getStartEndDateTime(selectedTime: selectedTime, index: index);
        // eventDateTimeList[index].end = endUtc;

        if (eventArgument != null) {
          isEventDatesUpdate = 1;
        }
      }
      notifyListeners();
    });
  }

  String getStartEndDateTime({required String selectedTime, required int index}) {
    var startDateTime = DateFormat("yyyy-mm-dd HH:mm:ss").format(DateFormat("HH:mm").parse(selectedTime)).toDateTime() ?? DateTime.now();
    DateTime utcDate = DateTime.parse("$startDateTime").toUtc();
    var startUtc = utcDate.toIso8601String();
    var selectedDate = eventDateTimeList[index].date;
    var utcList = startUtc.split("T");
    var newStartUtc = "$selectedDate ${utcList[1].split(".")[0]}";
    // Log.debug("newStartUtc: $newStartUtc");
    return newStartUtc;
  }

  Future<void> getTimeZone() async {

    // Log.debug("CurrentTimeZone: ${DateTime.now().timeZoneName}");

    /*var queryParameters = {
      "key": AppConstants.googleApiKey,
      "location": "${pref.globalSearchLocation?.latitude ?? latitude},${pref.globalSearchLocation?.longitude ?? longitude}",
      "timestamp":1331161200,
    };
    var response = await Dio().get("https://maps.googleapis.com/maps/api/timezone/json", queryParameters: queryParameters);

    Log.debug("GetTimeZoneResponse: $response");*/
  }
}

enum PostUploadType { image, video, networkImage, networkVideo, none }

class MediaClass {
  final String imageOrVideoPath;
  final PostUploadType postUploadType;
  String? thumbnail;

  MediaClass({required this.imageOrVideoPath, required this.postUploadType, this.thumbnail});

  MediaClass copyWith({
    String? imageOrVideoPath,
    PostUploadType? postUploadType,
    String? thumbnail,
  }) {
    return MediaClass(
      imageOrVideoPath: imageOrVideoPath ?? this.imageOrVideoPath,
      postUploadType: postUploadType ?? this.postUploadType,
      thumbnail: thumbnail ?? this.thumbnail,
    );
  }
}
