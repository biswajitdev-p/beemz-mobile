part of 'guest_list_view.dart';

class GuestListProvider extends BaseProvider {
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  TextEditingController searchController = TextEditingController();
  GuestDataArguments guestDataArguments;
  List<EventMemberList> eventMemberList = [];
  List<EventMemberList> eventMemberSearchList = [];
  List<InvitedCategoryData> categoryListData = [];
  InvitedCategoryData? selectedCategory;

  GuestListProvider(super.context, this.guestDataArguments) {
    getEventMemberList();
  }

  String guestStatus(int status) {
    switch (status) {
      case 0:
        return "invited";
      case 1:
        return "accepted";
      // return "rsvp";
      case 2:
        return "declined";
      case 3:
        // return "rsvp";
        return "accepted";
      case 4:
        return "interested";
      default:
        return "";
    }
  }

  void getEventMemberList() async {
    await processData<List<EventMemberList>>(
      _eventListRepository.eventMemberList(eventId: guestDataArguments.id),
      onSuccess: (data) {
        eventMemberList = List<EventMemberList>.from(
            (data).distinctBy((u) => u.invitedUserId).toList());
        eventMemberSearchList = List<EventMemberList>.from(eventMemberList);
        getCategoryList(eventMemberList, isFromApi: true);
        notifyListeners();
      },
    );
  }

  Color guestStatusColor(int status) {
    switch (status) {
      case 1:
        // return AppColor.green;
        return AppColor.blue;
      case 2:
        return AppColor.red;
      case 3:
        return AppColor.blue;
      case 4:
        return AppColor.yellow;
      default:
        return AppColor.black;
    }
  }

  void openOtherUserProfile(EventMemberList memberData) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: memberData.invitedUserId ?? ""));
  }

  Future<void> searchData(String value) async {
    /*if (value.isNullOrEmpty) {
      eventMemberSearchList = List<EventMemberList>.from(eventMemberList);
    } else {
      eventMemberSearchList.clear();
      var list = eventMemberList
          .where((e) => (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()) || (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      eventMemberSearchList = List<EventMemberList>.from(list);
    }*/
    await getSearchList();
    getCategoryList(eventMemberList);
    notifyListeners();
  }

  Future<void> onCategorySelect(int index) async {
    var oldIndex = categoryListData
        .indexWhere((element) => element.id == selectedCategory?.id);
    if (oldIndex == index) {
      return;
    }

    categoryListData[oldIndex].isSelected = false;
    categoryListData[index].isSelected = true;
    selectedCategory = categoryListData[index];

    await getSearchList();
    notifyListeners();
  }

  void getCategoryList(List<EventMemberList> eventMemberSearchList,
      {bool isFromApi = false}) {
    categoryListData = [
      InvitedCategoryData(
        id: 1,
        catName: "all",
        count: eventMemberSearchList
            .where((element) => getNameSearch(element))
            .length,
        isSelected: isFromApi || selectedCategory?.id == 1,
      ),
      InvitedCategoryData(
        id: EventActionStatus.youRsvpMemberForEvent.value,
        // catName: "rsvp",
        catName: "accepted",
        count: eventMemberSearchList
            .where((element) =>
                (element.status ==
                        EventActionStatus.youRsvpMemberForEvent.value ||
                    element.status == EventActionStatus.eventAccepted.value) &&
                getNameSearch(element))
            .length,
        isSelected: selectedCategory?.id ==
                EventActionStatus.youRsvpMemberForEvent.value ||
            selectedCategory?.id ==
                EventActionStatus.youRsvpMemberForEvent.value,
      ),
      InvitedCategoryData(
        id: EventActionStatus.youInterestedForEvent.value,
        catName: "interested",
        count: eventMemberSearchList
            .where((element) =>
                element.status ==
                    EventActionStatus.youInterestedForEvent.value &&
                getNameSearch(element))
            .length,
        isSelected: selectedCategory?.id ==
            EventActionStatus.youInterestedForEvent.value,
      ),
      InvitedCategoryData(
        id: EventActionStatus.eventRejected.value,
        catName: "declined",
        count: eventMemberSearchList
            .where((element) =>
                element.status == EventActionStatus.eventRejected.value &&
                getNameSearch(element))
            .length,
        isSelected:
            selectedCategory?.id == EventActionStatus.eventRejected.value,
      ),
      InvitedCategoryData(
        id: EventActionStatus.eventCheckedIn.value,
        catName: "checked in",
        count: eventMemberSearchList
            .where((element) =>
                (element.checkInTime ?? "").isNotEmpty &&
                getNameSearch(element))
            .length,
        isSelected:
            selectedCategory?.id == EventActionStatus.eventCheckedIn.value,
      ),
    ];

    if (isFromApi) {
      selectedCategory = categoryListData.first;
    }
  }

  Future<void> getSearchList() async {
    if (selectedCategory?.id == 1) {
      // Log.debug("SearchFromAll");
      eventMemberSearchList =
          List.from(eventMemberList.where((element) => getNameSearch(element)));
    } else if (selectedCategory?.id == EventActionStatus.eventAccepted.value ||
        selectedCategory?.id == EventActionStatus.youRsvpMemberForEvent.value) {
      // Log.debug("SearchFromRSVP");
      eventMemberSearchList = List.from(eventMemberList.where((element) =>
          (element.status == EventActionStatus.eventAccepted.value ||
              element.status ==
                  EventActionStatus.youRsvpMemberForEvent.value) &&
          getNameSearch(element)));
    } else if (selectedCategory?.id == EventActionStatus.eventCheckedIn.value) {
      // Log.debug("SearchFromCheckedIn");
      eventMemberSearchList = List.from(eventMemberList.where((element) =>
          (element.checkInTime ?? "").isNotEmpty && getNameSearch(element)));
    } else {
      // Log.debug("SearchFromElse");
      eventMemberSearchList = List.from(eventMemberList.where((element) =>
          element.status == selectedCategory?.id && getNameSearch(element)));
    }
  }

  bool getNameSearch(EventMemberList element) {
    return ((element.fullName ?? "")
            .toLowerCase()
            .contains(searchController.text.trim().toLowerCase()) ||
        (element.userName ?? "")
            .toLowerCase()
            .contains(searchController.text.trim().toLowerCase()));
  }

  void openRejectReason(String rejectReason) {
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
                    "declined reason",
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    rejectReason,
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
}

class GuestDataArguments {
  String id;
  bool isPrivate;
  String userId;

  GuestDataArguments({
    required this.id,
    required this.isPrivate,
    required this.userId,
  });
}

class InvitedCategoryData {
  int id;
  String catName;
  int count;
  bool isSelected;

  InvitedCategoryData({
    required this.id,
    required this.catName,
    required this.count,
    this.isSelected = false,
  });
}
