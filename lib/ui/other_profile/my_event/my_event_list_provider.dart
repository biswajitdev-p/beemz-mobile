part of 'my_event_list_view.dart';

class MyEventListProvider extends BaseProvider {
  List<EventModel> eventList = [];
  EventDataArguments eventDataArguments;
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  TextEditingController reasonController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  final List<StreamSubscription> listStreamSubscription = [];

  MyEventListProvider(super.context, {required this.eventDataArguments}) {
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
    getMyEventList();
  }

  void _onBusEvent(BusEvent event) {
    switch (event.tag) {
      case AppConstants.updateEvent:
        getMyEventList();
        break;
    }
  }

  getMyEventList() async {
    try {
      // return await processData<List<EventModel>>(_userRepository.getEventList(id: eventDataArguments.userId), onSuccess: (data) {
      return await processData<List<EventModel>>(
          _userRepository.getUserBusinessEventList(
            userId:
                eventDataArguments.isBusiness ? "" : eventDataArguments.userId,
            businessId:
                eventDataArguments.isBusiness ? eventDataArguments.userId : "",
          ), onSuccess: (data) {
        //Log.debug("data Are ::- ${jsonEncode(data)}");
        eventList.addAll(data);
        notifyListeners();
      });
    } catch (e) {
   //   Log.error("Error Are ::- ${e.toString()}");
    }
  }

  void interestedOrRsvpEvent(String eventId,
      {required int status, required String isFrom}) {
    Map<String, dynamic> map = {};
    map["eventId"] = eventId;
    map["status"] = status;

    processData(
      _eventListRepository.eventJoin(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventId, status: status);
        /*var allIndex = eventList.indexWhere((element) => element.eId == eventId);
        if (allIndex != -1) {
          eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
          if (status == EventActionStatus.youRsvpMemberForEvent.value) {
            eventList[allIndex] = eventList[allIndex].copyWith(rsvpUserCount: eventList[allIndex].rsvpUserCount + 1);
          } else if (status == EventActionStatus.youInterestedForEvent.value) {
            eventList[allIndex] = eventList[allIndex].copyWith(interestedUserCount: eventList[allIndex].interestedUserCount + 1);
          }
        }
        notifyListeners();*/
      },
    );
  }

  void interestedToRsvp(
    String eventId, {
    required int status,
    required String isFrom,
    required String rsvpDate,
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
    eventBus.fire(AppConstants.updateEvent);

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
    eventBus.fire(AppConstants.updateEvent);
    var allIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (allIndex != -1) {
      eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[allIndex] = eventList[allIndex]
            .copyWith(rsvpUserCount: eventList[allIndex].rsvpUserCount + 1);
      }
    }

    var upcomingIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (upcomingIndex != -1) {
      eventList[upcomingIndex].invitedStatus = status;
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[upcomingIndex].rsvpUserCount =
            eventList[upcomingIndex].rsvpUserCount + 1;
      }
    }
    notifyListeners();
  }

  void acceptEventRequest(String invitedUserId,
      {required String eventId,
      required int status,
      required String isFrom,
      String rsvpDate = ""}) {
    //Log.debug("acceptEventRequest :${isRsvpDateCheck(rsvpDate: rsvpDate)}");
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
      //Log.debug("accept : $data");
      joinGrpChat(eventId);
      manageAcceptRejectStatus(invitedUserId, status);
    });
  }

  void onEdit({required EventModel eventDetail}) {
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

class EventDataArguments {
  String userName;
  String userId;
  bool isBusiness;

  EventDataArguments({
    required this.userName,
    required this.userId,
    required this.isBusiness,
  });
}
