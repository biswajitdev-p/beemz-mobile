part of 'post_filter.dart';

class PostFilterProvider extends BaseProvider {
  String selectedKm = "1 km";
  SelectionEvent event = SelectionEvent.public;
  TextEditingController customDistanceController = TextEditingController();

  PostFilterProvider(BuildContext context) : super(context);

  List<String> filterRange = ["1 km", "3 km", "5 km", "10 km", "15 km", "20 km", '30 km', "50 km", "100 km", "custom distance"];

  void setPaymentTimeLimit(String val) {
    selectedKm = val;
    notifyListeners();
  }

  void onTapSelectedEvent(String key, SelectionEvent value) {
    if (key == "public") {
      event = value;
    } else {
      event = value;
    }
    notifyListeners();
  }

  void applyFilter() {
    notifyListeners();

    Navigator.pop(context, {"km": selectedKm == "custom distance" ? customDistanceController.text : selectedKm, "visibility": event.index});
  }
}

enum SelectionEvent { public, private }
