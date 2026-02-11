part of 'notification_view.dart';

class NotificationProvider extends BaseProvider {
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  int notificationCount = 0;
  ValueNotifier<bool> isLoading = ValueNotifier(false);

  NotificationProvider(super.context, {required this.notificationCount}) {
    scrollController = ScrollController()..addListener(scrollListener);
  }

  @override
  void onCreate() {
    getNotification(lastId: '');
    super.onCreate();
  }

  List<NotificationData> notificationList = [];
  late ScrollController scrollController;
  String lastId = "";
  bool isReachEnd = false;
  String isUpdate = "";

  Future<void> getNotification(
      {required String lastId, bool showLoading = true}) async {
    isLoading.value = showLoading;
    Map<String, dynamic> map = {};
    map['lastId'] = lastId;
    map['type'] = [
      NotificationType.PERSONAL_MESSAGE.value,
      NotificationType.GROUP_MESSAGE.value,
      NotificationType.BUSINESS_MESSAGE.value,
      NotificationType.TRACE_USER_LIVE_LOCATION.value,
      NotificationType.TRACE_USER_WANT_LIVE_LOCATION.value,
    ].join(',');
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      //inspect(response);
      // print("responseresponseresponseresponseresponseresponseresponse notificationData----------------------------}");
      // inspect(response);
      // print("responseresponseresponseresponseresponseresponseresponse notificationData----------------------------}");

      if (lastId.isEmpty) notificationList.clear();
      if (response.notificationData.isNullOrNotEmpty) {
        isReachEnd = response.notificationData!.length < 15;
        notificationList.addAll(response.notificationData!);
        notifyListeners();
      } else {
        isReachEnd = true;
        notifyListeners();
      }
      isLoading.value = false;
    }, onFailure: (exception) {
      isLoading.value = false;
    }, showLoading: showLoading);
  }

  Future<void> readNotification(
      {required String id, required NotificationData notificationData}) async {
    if (!notificationData.isRead) {
      processData<dynamic>(
        _userRepository.readNotification(id: id),
        onSuccess: (response) async {
          // notificationList.firstWhere((element) => element.notificationId == id).isRead = true;
          //notifyListeners();

          redirectPage(notificationData: notificationData);
        },
      );
    } else {
      redirectPage(notificationData: notificationData);
    }
  }

  Future<void> redirectPage(
      {required NotificationData notificationData}) async {
    //Log.debug("redirectPage notificationData :${notificationData.toJson()}");
    var result;

    switch (NotificationType.values.firstWhere(
        (element) => element.value == notificationData.chatData!.type!)) {
      case NotificationType.TRUST_LEVEL_UPDATE:
        // bool isTrustRouteSetting = Singletons.I.pref.isBusinessSelect;
        if (Singletons.I.pref.isBusinessSelect) {
          Singletons.I.pref.isBusinessSelect = false;
        }
        Navigator.pushNamed(context, TrustSettingView.routeName).then((value) {
          // Log.debug("isTrustRouteSetting ::$isTrustRouteSetting");
          // if(isTrustRouteSetting){
          //   Singletons.I.pref.isBusinessSelect=true;
          // }

          updateTypeWiseNotification(NotificationType.TRUST_LEVEL_UPDATE.value,
              notificationData: notificationData);
        });
        break;
      case NotificationType.GLOBAL_NOTIFICATION:
      case NotificationType.PERSONAL_NOTIFICATION:
        personalGlobalNotification(
          context,
          title: notificationData.notification?.title ?? "",
          desc: notificationData.notification?.body ?? "",
        );
        updateTypeWiseNotification(NotificationType.PERSONAL_NOTIFICATION.value,
            notificationData: notificationData);
        break;
      case NotificationType.ADMIN_BUSINESS_REQUEST_REJECT:
        /*personalGlobalNotification(
          context,
          title: notificationData.notification?.title ?? "",
          desc: notificationData.notification?.body ?? "",
        );*/
        updateTypeWiseNotification(
            NotificationType.ADMIN_BUSINESS_REQUEST_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.BUSINESS_UPDATE_REQUEST:
        updateTypeWiseNotification(
            NotificationType.BUSINESS_UPDATE_REQUEST.value,
            notificationData: notificationData);
        break;
      case NotificationType.PERSONAL_MESSAGE:
      case NotificationType.GROUP_MESSAGE:
      case NotificationType.BUSINESS_MESSAGE:
        break;
      case NotificationType.BUSINESS_REQUEST:
        Navigator.pushNamed(context, RequestView.routeName).then((value) =>
            updateTypeWiseNotification(NotificationType.BUSINESS_REQUEST.value,
                notificationData: notificationData));

        break;
      case NotificationType.SINGLE_REQUEST:
        result = await Navigator.pushNamed(context, RequestView.routeName)
            as String?;

        if (result != null) {
          isUpdate = result;
          notifyListeners();
        }

        break;
      case NotificationType.SINGLE_REQUEST_REJECT:
        updateTypeWiseNotification(NotificationType.SINGLE_REQUEST_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.SINGLE_REQUEST_APPROVE:
        Navigator.pushNamed(context, LinkedContactView.routeName,
                arguments:
                    LinkData(userId: pref.businessData?.id ?? "0", type: 3))
            .then((value) => updateTypeWiseNotification(
                NotificationType.SINGLE_REQUEST_APPROVE.value,
                notificationData: notificationData));

        break;
      case NotificationType.REFERENCE_REQUEST:
        result =
            await Navigator.pushNamed(context, ReferenceRequestView.routeName)
                as String?;
        if (result != null) {
          updateTypeWiseNotification(result,
              notificationData: notificationData);
        }
        break;
      case NotificationType.REFERENCE_REQUEST_REJECT:
        updateTypeWiseNotification(
            NotificationType.REFERENCE_REQUEST_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION:
        updateTypeWiseNotification(
            NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION.value,
            notificationData: notificationData);
        Navigator.of(context).pushNamed(MyActivityView.routeName,
            arguments: TrackTrace(type: "Profile"));
        break;
      case NotificationType.REFERENCE_REQUEST_APPROVE:
        Navigator.pushNamed(context, CreateReferenceView.routeName).then(
            (value) => updateTypeWiseNotification(
                NotificationType.REFERENCE_REQUEST_APPROVE.value,
                notificationData: notificationData));

        break;
      case NotificationType.EMPLOYEE_REQUEST:
        result =
            await Navigator.pushNamed(context, EmployeeRequestView.routeName)
                as String?;
        if (result != null) {
          updateTypeWiseNotification(result,
              notificationData: notificationData);
        }
        break;
      case NotificationType.EMPLOYEE_REQUEST_REJECT:
        updateTypeWiseNotification(
            NotificationType.EMPLOYEE_REQUEST_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.BUSINESS_EMPLOYEE_DELETE:
        updateTypeWiseNotification(
            NotificationType.BUSINESS_EMPLOYEE_DELETE.value,
            notificationData: notificationData);
        break;
      case NotificationType.EMPLOYEE_REQUEST_APPROVE:
        Navigator.pushNamed(context, AssignBusinessEmployeeView.routeName,
                arguments: notificationData.chatData?.businessId)
            .then((value) => updateTypeWiseNotification(
                NotificationType.EMPLOYEE_REQUEST_APPROVE.value,
                notificationData: notificationData));

        break;
      case NotificationType.EMPLOYEE_AVAILABILITY_REQUEST:
        /*Navigator.pushNamed(context, AssignBusinessEmployeeView.routeName)
            .then((value) => updateTypeWiseNotification(NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value, notificationData: notificationData));*/

        Navigator.pushNamed(context, BusinessEmployeeAvailabilityView.routeName)
            .then((value) => updateTypeWiseNotification(
                NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value,
                notificationData: notificationData));

        break;
      case NotificationType.EMPLOYEE_AVAILABILITY_REJECT:
        updateTypeWiseNotification(
            NotificationType.EMPLOYEE_AVAILABILITY_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.EMPLOYEE_AVAILABILITY_APPROVE:
      case NotificationType.BUSINESS_SENT_APPLIED_LEAVE:
        /*Navigator.pushNamed(context, EmployeeRequestView.routeName)
            .then((value) => updateTypeWiseNotification(NotificationType.EMPLOYEE_AVAILABILITY_APPROVE.value, notificationData: notificationData));*/

        Navigator.pushNamed(context, EmployeeLeaveView.routeName).then((value) {
          if (NotificationType.values.firstWhere((element) =>
                  element.value == notificationData.chatData!.type!) ==
              NotificationType.BUSINESS_SENT_APPLIED_LEAVE) {
            updateTypeWiseNotification(
                NotificationType.BUSINESS_SENT_APPLIED_LEAVE.value,
                notificationData: notificationData);
          } else {
            updateTypeWiseNotification(
                NotificationType.EMPLOYEE_AVAILABILITY_APPROVE.value,
                notificationData: notificationData);
          }
        });

        break;
      case NotificationType.PARENT_VERIFICATION_REQUEST:
        result = await Navigator.pushNamed(
            context, ParentGuardianRequestView.routeName) as String?;
        if (result != null) {
          updateTypeWiseNotification(result,
              notificationData: notificationData);
        }
        break;
      case NotificationType.PARENT_VERIFICATION_REJECT:
        updateTypeWiseNotification(
            NotificationType.PARENT_VERIFICATION_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.PARENT_VERIFICATION_APPROVE:
        Navigator.pushNamed(context, RegistrationIdVerificationView.routeName)
            .then((value) => updateTypeWiseNotification(
                NotificationType.PARENT_VERIFICATION_APPROVE.value,
                notificationData: notificationData));
        break;
      case NotificationType.TRACE_USER_REQUEST:
        result = await Navigator.pushNamed(context, TraceRequestView.routeName,
            arguments: TrackArgument(type: 'track-request')) as String?;
        //  Log.success("TRACE_USER_REQUEST :$result");
        if (result != null) {
          updateTypeWiseNotification(result,
              notificationData: notificationData);
        }
        break;
      case NotificationType.TRACE_USER_REQUEST_REJECT:
        updateTypeWiseNotification(
            NotificationType.TRACE_USER_REQUEST_REJECT.value,
            notificationData: notificationData);
        break;
      case NotificationType.TRACE_USER_REQUEST_APPROVE:
        result = await Navigator.pushNamed(context, TrackHistoryView.routeName,
            arguments: TrackArgument(type: 'track-history')) as String?;
        if (result != null) {
          updateTypeWiseNotification(result,
              notificationData: notificationData);
        }
        break;
      case NotificationType.UPLOAD_POST:
        context.navigator
            .pushNamed(OtherPostView.routeName,
                arguments: OtherPostArgument(
                    postId: notificationData.chatData?.postId ?? "",
                    isFromNotification: true))
            .then((value) => updateTypeWiseNotification(
                NotificationType.UPLOAD_POST.value,
                notificationData: notificationData));
        break;
      case NotificationType.COMMENT_POST:
        getPostDetails(
          notificationData.chatData?.postId ?? "",
          (postData) {
            Navigator.of(context).pushNamed(OtherPostView.routeName,
                arguments: OtherPostArgument(
                    postId: notificationData.chatData?.postId ?? "",
                    isFromNotification: true));
          },
        ).then((value) {
          updateTypeWiseNotification(NotificationType.COMMENT_POST.value,
              notificationData: notificationData);
        });

        /*context.navigator
            .pushNamed(OtherPostView.routeName,
                arguments: OtherPostArgument(postId: notificationData.chatData?.postId ?? "", isFromNotification: true))
            .then((value) => updateTypeWiseNotification(NotificationType.COMMENT_POST.value, notificationData: notificationData));*/
        break;
      case NotificationType.LIKE_POST:
        context.navigator
            .pushNamed(OtherPostView.routeName,
                arguments: OtherPostArgument(
                    postId: notificationData.chatData?.postId ?? "",
                    isFromNotification: true))
            .then((value) => updateTypeWiseNotification(
                NotificationType.LIKE_POST.value,
                notificationData: notificationData));
        break;
      case NotificationType.NEW_EVENT:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.NEW_EVENT.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_INVITATION:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_INVITATION.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_APPROVED:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_APPROVED.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_REJECTED:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_REJECTED.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_RSVP:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_RSVP.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_UPDATE:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_UPDATE.value,
                notificationData: notificationData));
        break;
      case NotificationType.EVENT_INTRESTED:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.EVENT_INTRESTED.value,
                notificationData: notificationData));
        break;
      case NotificationType.REPLY_TO_USER_REPORT:
        updateTypeWiseNotification(NotificationType.REPLY_TO_USER_REPORT.value,
            notificationData: notificationData);
        break;
      case NotificationType.FOLLOW_USER:
        //  Log.debug("GetUserId: ${notificationData.chatData?.senderId ?? ""}");
        context.navigator
            .pushNamed(OtherProfileViewStep2.routeName,
                arguments: OtherDataArguments(
                  userId: notificationData.chatData?.senderId ?? "",
                  notificationData: notificationData,
                ))
            .then((value) {
          updateTypeWiseNotification(NotificationType.FOLLOW_USER.value,
              notificationData: notificationData);
        });
        break;
      case NotificationType.CANCEL_EVENT:
        context.navigator
            .pushNamed(EventDetailView.routeName,
                arguments: EventArgument(
                  id: notificationData.chatData?.eventId ?? "",
                ))
            .then((value) => updateTypeWiseNotification(
                NotificationType.CANCEL_EVENT.value,
                notificationData: notificationData));
        break;
      case NotificationType.PROXIMITY_ALERT:
        context.navigator
            .pushNamed(TrackHistoryView.routeName,
                arguments: TrackArgument(type: 'track-history'))
            .then((value) => updateTypeWiseNotification(
                NotificationType.PROXIMITY_ALERT.value,
                notificationData: notificationData));
        break;
      case NotificationType.PROXIMITY_ALERT_TRACK_TRACE:
        context.navigator
            .pushNamed(TrackHistoryView.routeName,
                arguments: TrackArgument(type: 'track-history'))
            .then((value) => updateTypeWiseNotification(
                NotificationType.PROXIMITY_ALERT.value,
                notificationData: notificationData));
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

  Future<void> readAllNotification() async {
    processData<dynamic>(_userRepository.readAllNotification(),
        onSuccess: (response) {
      notificationList.where((element) => element.isRead == false);
      for (var element in notificationList) {
        element.isRead = true;
      }
      isUpdate = 'all';
      pref.menuNotificationCount = "[]";
      FlutterAppBadge.count(0);
      notifyListeners();
    });
  }

  Future<bool> onUpdate() async {
    eventBus.fire("notificationCountUpdating");
    Navigator.pop(context, isUpdate);
    return true;
  }

  Future<void> scrollListener() async {
    if ((scrollController.position.pixels ==
        scrollController.position.maxScrollExtent)) {
      if (isReachEnd) return;
      lastId = notificationList.last.notificationId ?? '';
      getNotification(lastId: lastId, showLoading: false);
    }
    notifyListeners();
  }

  Future<void> onRefresh() async {
    lastId = "";
    await getNotification(lastId: lastId);
  }

  void onNotificationClick({required NotificationData data}) {
    //Log.debug("GetNotificationData: ${data.toJson()}");
    readNotification(id: data.notificationId ?? "", notificationData: data);
  }

  void updateTypeWiseNotification(String type,
      {required NotificationData notificationData}) {
    // Log.debug("updateTypeWiseNotification call : ${notificationData.isRead}");
    if (notificationData.chatData?.type != NotificationType.LIKE_POST.value &&
        notificationData.chatData?.type != NotificationType.UPLOAD_POST.value &&
        notificationData.chatData?.type !=
            NotificationType.COMMENT_POST.value &&
        notificationData.chatData?.type != NotificationType.NEW_EVENT.value &&
        notificationData.chatData?.type !=
            NotificationType.EVENT_INVITATION.value &&
        notificationData.chatData?.type !=
            NotificationType.EVENT_APPROVED.value &&
        notificationData.chatData?.type !=
            NotificationType.EVENT_REJECTED.value &&
        notificationData.chatData?.type != NotificationType.EVENT_RSVP.value &&
        notificationData.chatData?.type !=
            NotificationType.EVENT_UPDATE.value &&
        notificationData.chatData?.type !=
            NotificationType.REPLY_TO_USER_REPORT.value &&
        notificationData.chatData?.type !=
            NotificationType.EVENT_INTRESTED.value &&
        notificationData.chatData?.type !=
            NotificationType.CANCEL_EVENT.value &&
        notificationData.chatData?.type != NotificationType.FOLLOW_USER.value &&
        notificationData.chatData?.type !=
            NotificationType.PERSONAL_NOTIFICATION.value &&
        notificationData.chatData?.type !=
            NotificationType.ADMIN_BUSINESS_REQUEST_REJECT.value &&
        notificationData.chatData?.type !=
            NotificationType.PROXIMITY_ALERT.value) {
      for (var element in notificationList) {
        // Log.debug("ListNotificationType: ${element.chatData?.type}, SelectedType: ${notificationData.chatData?.type}");
        if (element.chatData?.type == notificationData.chatData?.type) {
          element.isRead = true;
          notifyListeners();
        }
      }
    }
    if (notificationData.isRead) return;
    //Log.debug("return");
    // notificationList.firstWhere((element) => element.notificationId == (notificationData.notificationId ?? "")).isRead = true;
    var index = notificationList.indexWhere((element) =>
        element.notificationId == (notificationData.notificationId ?? ""));
    notificationList[index].isRead = true;
    notificationCount -= 1;
    isUpdate = "other$notificationCount";
    /*if (notificationData.isRead) {
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == type) {
          notificationCountList.remove(element);
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
      Log.debug("pref.menuNotificationCount : ${pref.menuNotificationCount}");
    }*/
    notifyListeners();
  }

  bool isSystemNotification({required String type}) {
    if (type == NotificationType.OFFLINE_USER_LOCATION_NOTIFICATION.value ||
        type == NotificationType.TRUST_LEVEL_UPDATE.value ||
        type == NotificationType.GLOBAL_NOTIFICATION.value ||
        type == NotificationType.PERSONAL_NOTIFICATION.value ||
        type == NotificationType.ADMIN_BUSINESS_REQUEST_APPROVE.value ||
        type == NotificationType.REPLY_TO_USER_REPORT.value ||
        type == NotificationType.ADMIN_TRACE_REJECT_REQUEST.value ||
        type == NotificationType.BUSINESS_UPDATE_REQUEST.value ||
        type == NotificationType.ADMIN_BUSINESS_REQUEST_REJECT.value) {
      return true;
    } else {
      return false;
    }
  }

  void clearNotification() {
    processData(
      _userRepository.clearNotification(),
      onSuccess: (data) {
        notificationCount = 0;
        isUpdate = 'all';
        notificationList.clear();
        notifyListeners();
      },
    );
  }

  String getImage(NotificationData data) {
    if (data.chatData?.type == NotificationType.NEW_EVENT.value ||
        data.chatData?.type == NotificationType.EVENT_INVITATION.value ||
        /*data.chatData?.type == NotificationType.EVENT_APPROVED.value ||
        data.chatData?.type == NotificationType.EVENT_REJECTED.value ||
        data.chatData?.type == NotificationType.EVENT_RSVP.value ||
        data.chatData?.type == NotificationType.EVENT_INTRESTED.value ||*/
        data.chatData?.type == NotificationType.EVENT_UPDATE.value) {
      if ((data.eventInfo?.video ?? "").isNotEmpty) {
        return "${Singletons.I.environment.config.videoThumbNail}${data.eventInfo?.video}";
      } else {
        return "${Singletons.I.environment.config.imageVideo}${data.eventInfo?.image}";
      }
    } else {
      return "${Singletons.I.environment.config.imageUrl}${!data.senderInfo!.image.isNullOrEmpty ? data.senderInfo!.image : data.businessInfo?.image}";
    }
  }

/*void notificationRead() {
    processData<dynamic>(_userRepository.readAllNotificationByType(NotificationType.PERSONAL_NOTIFICATION.value),
        showLoading: false, onSuccess: (response) async {
          eventBus.fire("notificationCountUpdating");
          List<dynamic> data = jsonDecode(pref.menuNotificationCount);
          List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
          for (var element in notificationCountList) {
            if (element.type == NotificationType.TRUST_LEVEL_UPDATE.value) {
              element.count = 0;
              notificationCountList.remove(element);
              break;
            }
          }
          pref.menuNotificationCount = jsonEncode(notificationCountList);
        });
  }*/
}
