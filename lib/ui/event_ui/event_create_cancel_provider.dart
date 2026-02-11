part of "event_create_cancel_view.dart";

class EventCreateCancelProvider extends BaseProvider {
  EventCreateCancelProvider(super.context, this.successArgument);

  final SuccessArgument successArgument;

  void onTapInvitePeople() {
    //Log.success("Argument are ::- 0${successArgument.eventId}");
  //  Log.success("Argument are ::- 0${successArgument.businessId}");
    Navigator.of(context).pushReplacementNamed(InvitePeopleView.routeName,
        arguments: InvitePeopleModel(eventId: successArgument.eventId, businessId: successArgument.businessId, eventModel: successArgument.eventModel));
  }

  getUpdateEventText() {
    // your event on ${context.watch<EventCreateCancelProvider>().successArgument.date} at ${context.watch<EventCreateCancelProvider>().successArgument.time} on ${DateFormat("dd MMMM").format(DateTime.now())} is updated successfully
    return "your event on ${successArgument.eventModel?.eventDates.first.date} ${(successArgument.eventModel?.eventDates.length ?? 0) > 1 ? successArgument.eventModel?.eventDates.last.date : ""} has been updated successfully";
  }

  getCreateEventText() {
    // your event on ${context.watch<EventCreateCancelProvider>().successArgument.date} at ${context.watch<EventCreateCancelProvider>().successArgument.time} on ${DateFormat("dd MMMM").format(DateTime.now())} is updated successfully
    return "your event on ${successArgument.eventModel?.eventDates.first.date} ${(successArgument.eventModel?.eventDates.length ?? 0) > 1 ? "to ${successArgument.eventModel?.eventDates.last.date}" : ""} has been created successfully";
  }
}

class SuccessArgument {
  final String date;
  final String time;
  final bool isBack;
  final String eventId;
  final int visible;
  final String businessId;
  final bool isUpdated;
  final EventModel? eventModel;

  SuccessArgument({
    required this.date,
    required this.time,
    this.isBack = false,
    this.eventId = "",
    this.visible = 1,
    required this.businessId,
    this.eventModel,
    this.isUpdated = false,
  });
}

class InvitePeopleModel {
  final String eventId;
  final String businessId;
  final EventModel? eventModel;
  final bool isFromCreateUpdate;

  InvitePeopleModel({
    this.eventId = "",
    this.businessId = "",
    this.isFromCreateUpdate = true,
    this.eventModel,
  });
}
