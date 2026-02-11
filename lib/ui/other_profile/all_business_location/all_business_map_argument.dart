import 'package:data/data.dart';

class AllBusinessMapArgument {
  List<BusinessAddress> businessAddressList;
  List<EventAddress> eventAddressList;
  EventModel? event;

  AllBusinessMapArgument({
    this.businessAddressList = const [],
    this.eventAddressList = const [],
    this.event,
  });
}
