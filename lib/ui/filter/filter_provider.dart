part of 'filter_view.dart';

class FilterProvider extends BaseProvider {
  double rating = 0.0;
  String selectedPaymentTimeLimit = '1 KM';
  bool isCustomDistance = false;
  bool isFromFeed = false;
  TextEditingController customDistanceController = TextEditingController();
  List<TrustDefinition> trustDefinitionList = [];

  List<TrustRating> ratingList = [];

  bool publicSwitch = true;
  bool privateSwitch = true;

  bool followListCheckBox = false;
  bool linkListCheckBox = false;

  bool withLocation = false;
  bool withoutLocation = false;

  FilterProvider(
    super.context, {
    required distance,
    required this.isCustomDistance,
    required this.ratingList,
    required this.isFromFeed,
    required bool publicPost,
    required bool withoutLocation,
    required bool withLocation,
    required int privatePost,
  }) {
    if (!isCustomDistance) {
      switch (distance.toInt()) {
        case 1:
          selectedPaymentTimeLimit = '1 km';
          break;
        case 3:
          selectedPaymentTimeLimit = '3 km';
          break;
        case 5:
          selectedPaymentTimeLimit = '5 km';
          break;
        case 10:
          selectedPaymentTimeLimit = '10 km';
          break;
        case 20:
          selectedPaymentTimeLimit = '20 km';
          break;
        case 30:
          selectedPaymentTimeLimit = '30 km';
          break;
        case 6500:
          selectedPaymentTimeLimit = '6500 km';
          break;
        default:
          selectedPaymentTimeLimit = 'custom distance';
          break;
      }
    } else {
      selectedPaymentTimeLimit = 'custom distance';
      customDistanceController.text = distance.toString();
    }

    if (isFromFeed) {
      publicSwitch = publicPost;
      this.withoutLocation = withoutLocation;
      this.withLocation = withLocation;
      if (privatePost == 0) {
        privateSwitch = false;
        linkListCheckBox = false;
        followListCheckBox = false;
      } else if (privatePost == 1) {
        privateSwitch = true;
        linkListCheckBox = true;
        followListCheckBox = true;
      } else if (privatePost == 2) {
        privateSwitch = true;
        linkListCheckBox = true;
      } else if (privatePost == 3) {
        privateSwitch = true;
        followListCheckBox = true;
      }
    }

   // Log.error("TRUSSST : $rating $selectedPaymentTimeLimit");

    trustDefinitionList = [
      TrustDefinition(trustName: S.current.notTrusted, trustLevel: 0),
      TrustDefinition(trustName: S.current.notVerified, trustLevel: 1),
      TrustDefinition(trustName: S.current.almostTrust, trustLevel: 2),
      TrustDefinition(trustName: S.current.averageTrust, trustLevel: 3),
      TrustDefinition(trustName: S.current.aboveAverageTrust, trustLevel: 4),
      TrustDefinition(trustName: S.current.superTrusted, trustLevel: 5),
    ];

    notifyListeners();
  }

  void setRating(double ratingStar) {
    rating = ratingStar;
    notifyListeners();
  }

  void setPaymentTimeLimit(String val) {
    selectedPaymentTimeLimit = val;
  //  Log.debug("SelectedDistance: $selectedPaymentTimeLimit");
    notifyListeners();
  }

  void reset() {
    rating = 0.0;
    selectedPaymentTimeLimit = '20 km';
    ratingList = [
      TrustRating(id: 1),
      TrustRating(id: 2),
      TrustRating(id: 3),
      TrustRating(id: 4),
      TrustRating(id: 5),
    ];
    notifyListeners();
  }

  void applyFilter() {
    if (isFromFeed) {
      if (!privateSwitch && !publicSwitch) {
        showErrorMessage("please select at least one from public or private");
        return;
      } else if (!withoutLocation && !withLocation) {
        showErrorMessage("please select at least one location filter");
        return;
      }
    }
    if (selectedPaymentTimeLimit == "custom distance") {
      var distance = customDistanceController.text
          .trim()
          .replaceAll(RegExp("[^0-9.]"), "");
      if (distance.isNotEmpty) {
        if (distance.toInt() > 150) {
          showErrorMessage(S.of(context).pleaseEnterValidCustomDistance);
          return;
        }
        selectedPaymentTimeLimit = distance;
        Navigator.of(context).pop({
          "rating": rating,
          "distance": selectedPaymentTimeLimit,
          "isFilterApply": true,
          "isCustomDistance": true,
          "ratingList": ratingList,
          "publicSwitch": publicSwitch,
          "withoutLocation": withoutLocation,
          "withLocation": withLocation,
          "privateSwitch": privateSwitch,
          "linkListCheckBox": linkListCheckBox,
          "followListCheckBox": followListCheckBox,
        });
      } else {
        showErrorMessage(S.of(context).pleaseEnterValidCustomDistance);
      }
    } else {
      Navigator.of(context).pop({
        "rating": rating,
        "ratingList": ratingList,
        "distance": selectedPaymentTimeLimit,
        "isFilterApply": true,
        "isCustomDistance": false,
        "publicSwitch": publicSwitch,
        "withoutLocation": withoutLocation,
        "withLocation": withLocation,
        "privateSwitch": privateSwitch,
        "linkListCheckBox": linkListCheckBox,
        "followListCheckBox": followListCheckBox,
      });
    }
  }

  void resetFilter() {
    reset();
    Navigator.of(context).pop({
      "rating": rating,
      "ratingList": ratingList,
      "distance": selectedPaymentTimeLimit,
      "isFilterApply": false,
      "isCustomDistance": false,
      "publicSwitch": false,
      "withoutLocation": false,
      "withLocation": false,
      "privateSwitch": false,
      "linkListCheckBox": false,
      "followListCheckBox": false,
    });
  }

  void ratingSelect(int index) {
    /*for (var element in ratingList) {
      element.isSelected = false;
    }*/

    ratingList[index].isSelected = !ratingList[index].isSelected;
    rating = index + 1;
    notifyListeners();
  }

  void onChangeSwitch(String key, bool isSwitch) {
    if (key == "public") {
      publicSwitch = isSwitch;
    } else if (key == "private") {
      privateSwitch = isSwitch;
      if (privateSwitch) {
        followListCheckBox = true;
        linkListCheckBox = true;
      } else {
        followListCheckBox = false;
        linkListCheckBox = false;
      }
    }
    notifyListeners();
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "followList") {
      followListCheckBox = value;
    } else if (key == "linkList") {
      linkListCheckBox = value;
    } else if (key == "withLocation") {
      withLocation = value;
    } else if (key == "withoutLocation") {
      withoutLocation = value;
    }

    if (!followListCheckBox && !linkListCheckBox) {
      privateSwitch = false;
    }
    notifyListeners();
  }
}

/*class VisibilityData{
  int id;
  String name;
  bool isSelect;

  VisibilityData({
    required this.id,
    required this.name,
    required this.isSelect,
  });
}*/
