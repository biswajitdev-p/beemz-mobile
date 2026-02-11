part of 'event_request_view.dart';

class EventRequestProvider extends BaseProvider {
  TextEditingController searchController = TextEditingController();
  final EventListRepository _eventListRepository = Singletons.I<EventListRepository>();
  List<EventInvitedUser> eventUserRequestData = [];
  List<EventInvitedUser> eventUserRequestSearchData = [];
  TextEditingController reasonController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  EventRequestProvider(super.context) {
    getEventRequest();
  }

  void getEventRequest() {
    processData<List<EventInvitedUser>>(_eventListRepository.getEventRequestList(), onSuccess: (data) {
      var eventRequestList = data.where((element) => element.status == 0).toList();
      eventUserRequestSearchData.addAll(eventRequestList);
      eventUserRequestData.addAll(eventRequestList);
      // Log.debug("eventUserRequestSearchData = $eventUserRequestSearchData");
      notifyListeners();
    });
  }

  void acceptEventRequest({required String id}) {
    processData<MessageResponse>(_eventListRepository.acceptAndRejectEventRequest(id: id, acceptAndRejectRequest: AcceptAndRejectRequest(status: 1)),
        onSuccess: (data) {
      // Log.debug("accept : $data");
      eventUserRequestSearchData.removeWhere((element) => element.id == id);
      eventUserRequestData.removeWhere((element) => element.id == id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data.message)),
      );
      notifyListeners();
    });
  }

  void rejectEventDialog({required String id}) {
    showDialog(context: context, builder: (context) => rejectDialog(id));
  }

  void rejectEvent({required String id}) {
    if (formKey.currentState!.validate()) {
      processData<MessageResponse>(
          _eventListRepository.acceptAndRejectEventRequest(
              id: id, acceptAndRejectRequest: AcceptAndRejectRequest(status: 2, rejectReason: reasonController.text)), onSuccess: (data) {
        // Log.debug("accept : $data");
        eventUserRequestSearchData.removeWhere((element) => element.id == id);
        eventUserRequestData.removeWhere((element) => element.id == id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data.message)),
        );
        notifyListeners();
      }).then((value) {
        Navigator.pop(context, true);
      });
    }
    reasonController.clear();
  }

  void searchData(String value) {
    if (value.isNullOrEmpty) {
      eventUserRequestSearchData = List<EventInvitedUser>.from(eventUserRequestData);
    } else {
      eventUserRequestSearchData.clear();
      var searchList = eventUserRequestData
          .where((element) =>
              (element.eventTitle ?? "").toLowerCase().contains(value) ||
              (element.userName ?? "").toLowerCase().contains(value) ||
              (element.fullName ?? "").toLowerCase().contains(value))
          .toList();
      // Log.debug("searchList  = $searchList");
      eventUserRequestSearchData = searchList;
    }
    notifyListeners();
  }

  void onEventDetail({required String eventId}) {
    Navigator.of(context).pushNamed(EventDetailView.routeName, arguments: EventArgument(id: eventId));
  }

  rejectDialog(String id) {
    return Dialog(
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
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "reason you decline",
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
                          "decline",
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
}
