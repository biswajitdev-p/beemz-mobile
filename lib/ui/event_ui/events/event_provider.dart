part of 'event_view.dart';

class EventProvider extends BaseProvider {
  TextEditingController searchController = TextEditingController();
  List<Event> eventList = [];
  bool isFilterApply = false;
  var date;
  final EventListRepository _eventListRepository = Singletons.I<EventListRepository>();

  EventProvider(super.context) {
    getEventList();
  }

  void onTapFilter() {
    Navigator.of(context).pushNamed(EventFilterView.routeName);
  }

  getEventList() async {
    /*Position position = await Geolocator.getCurrentPosition();
    Log.success("Position ::- ${position.latitude} - ${position.longitude}");
    await processData<List<Event>>(
        _eventListRepository.getEventList(
            latitude: position.latitude,
            longitude: position.longitude), onSuccess: (data) {
      eventList.addAll(data);
      for (var element in eventList) {
        DateTime parseDate = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            .parse(element.startDate!);
        var inputDate = DateTime.parse(parseDate.toString());
        var outputFormat = DateFormat('dd MMM yyyy');
        date = outputFormat.format(inputDate);
      }
      notifyListeners();
    });*/
  }

  void openProfile() {
    if (pref.isLogin) {
      // pref.isBusinessSelect = false;
      Navigator.of(context).pushNamed(ProfileView.routeName);
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }
}
