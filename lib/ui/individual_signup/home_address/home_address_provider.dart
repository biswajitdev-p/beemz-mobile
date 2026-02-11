part of 'home_address_view.dart';

class HomeAddressProvider extends BaseProvider {
  Addresses? idAddresses;

  String address = '';
  double lat = 0;
  double long = 0;
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController homeAddressController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  late GoogleMapController mapController;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  Set<Marker> markers = {};
  String apiKey = AppConstants.googleApiKey;
  bool isButtonDisplay = false;
  bool isHomeAddressReadyToUpdate = false;
  String homeRemainingDays = "";

  bool isTempAddressReadyToUpdate = false;
  String tempRemainingHours = "";
  DateTime currentServerDate = DateTime.now();

  TextEditingController tempAddressController = TextEditingController();
  String tempAddress = '';
  double tempLat = 0;
  double tempLong = 0;

  HomeAddressProvider(super.context) {
    address = pref.userData?.address?.name ?? "";
    homeAddressController.text = address.trim();
    lat = pref.userData?.address?.location?.coordinates[1] ?? 0;
    long = pref.userData?.address?.location?.coordinates[0] ?? 0;

    tempAddress = pref.userData?.tempAddress?.name ?? "";
    tempAddressController.text = tempAddress.trim();
    tempLat = pref.userData?.tempAddress?.location?.coordinates[1] ?? 0;
    tempLong = pref.userData?.tempAddress?.location?.coordinates[0] ?? 0;

    checkButtonDisplay();
    getTrustDetails();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    notifyListeners();
  }

  setMarkers() async {
    if (lat != 0 && long != 0) {
      markers.add(
        Marker(
            markerId: const MarkerId("1"),
            position: LatLng(lat, long),
            flat: false,
            consumeTapEvents: true,
            draggable: true,
            visible: true,
            icon: await getMarkerIcon(AppImages.backArrow)),
      );
    }

    notifyListeners();
  }

  Future<BitmapDescriptor> getMarkerIcon(String image) async {
    return BitmapDescriptor.defaultMarker;
  }

  void openMap(ImagePickerSelection imagePickerSelection,
      {bool isFromTemp = false}) {
    if ((homeAddressController.text.trim().isEmpty || lat == 0 || long == 0) ||
        (tempAddressController.text.trim().isEmpty ||
            tempLat == 0 ||
            tempLong == 0)) {
      Navigator.of(context)
          .pushNamed(
        LocationView.routeName,
        arguments: AddressArgument(type: 'newAddress'),
      )
          .then((addresses) async {
        if (addresses != null) {
          if (addresses is Addresses) {
       //     debugPrint("address is ${addresses.toJson()}");
            idAddresses = addresses;
            if (isFromTemp) {
              getTempAddressFromLatLng(addresses.latitude, addresses.longitude,
                  addresses, imagePickerSelection);
            } else {
              getAddressFromLatLng(addresses.latitude, addresses.longitude,
                  addresses, imagePickerSelection);
            }
          }
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(
        LocationView.routeName,
        arguments: AddressArgument(
            type: 'updateAddress',
            longitude: isFromTemp ? tempLong : long,
            latitude: isFromTemp ? tempLat : lat),
      )
          .then((addresses) async {
        if (addresses != null) {
          if (addresses is Addresses) {
        //    debugPrint("address is ${addresses.toJson()}");
            idAddresses = addresses;
            if (isFromTemp) {
              getTempAddressFromLatLng(addresses.latitude, addresses.longitude,
                  addresses, imagePickerSelection);
            } else {
              getAddressFromLatLng(addresses.latitude, addresses.longitude,
                  addresses, imagePickerSelection);
            }
          }
        }
      });
    }
  }

  getAddressFromLatLng(double? latitude, double? longitude,
      Addresses? addresses, ImagePickerSelection imagePickerSelection) async {
    try {
      if (latitude == null && longitude == null) return;
      lat = latitude ?? 0;
      long = longitude ?? 0;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      //Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      homeAddressController.text = address;

      //Log.debug("address ::: $address");
      setMarkers();
      checkButtonDisplay();
      notifyListeners();
    } catch (e) {
      //Log.debug('E : $e');
    }
  }

  getTempAddressFromLatLng(double? latitude, double? longitude,
      Addresses? addresses, ImagePickerSelection imagePickerSelection) async {
    try {
      if (latitude == null && longitude == null) return;
      tempLat = latitude ?? 0;
      tempLong = longitude ?? 0;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      //Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //Log.debug("placeAddress --> $placeAddress");
      tempAddress =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      tempAddressController.text = tempAddress;

      //Log.debug("address ::: $tempAddress");
      setMarkers();
      checkButtonDisplay();
      notifyListeners();
    } catch (e) {
      //Log.debug('E : $e');
    }
  }

  void submitHomeAddress() {
    if (formKey.currentState!.validate()) {
      HomeAddressRequest homeAddressRequest;
      if (tempAddressController.text.trim().isEmpty) {
        homeAddressRequest = HomeAddressRequest(
          address: HomeAddressData(
            name: homeAddressController.text.trim(),
            latitude: lat,
            longitude: long,
          ),
          temporaryAddress: null,
        );
      } else {
        homeAddressRequest = HomeAddressRequest(
          address: HomeAddressData(
            name: homeAddressController.text.trim(),
            latitude: lat,
            longitude: long,
          ),
          temporaryAddress: HomeAddressData(
            name: tempAddressController.text.trim(),
            latitude: tempLat,
            longitude: tempLong,
          ),
        );
      }
      processData<HomeAddressResponse>(
          _authRepository.submitHomeAddress(homeAddressRequest),
          onSuccess: (data) {
            //Log.debug("GetMessage: ${data.message}");
            if(data.message.isNotEmpty){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(data.message),
                    padding: const EdgeInsetsDirectional.all(8),
                  ),
              );
            }
        /*if ((data.homeAddress && data.temporaryAddress)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).homeAndTemporaryAddressUpdated),
              padding: const EdgeInsetsDirectional.all(8),
            ),
          );
        } else if ((!data.homeAddress && data.temporaryAddress)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).temporaryAddressUpdated),
              padding: const EdgeInsetsDirectional.all(8),
            ),
          );
        } else if ((data.homeAddress && !data.temporaryAddress)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).homeAddressUpdated),
              padding: const EdgeInsetsDirectional.all(8),
            ),
          );
        } else if (!(data.homeAddress && data.temporaryAddress)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).homeAndTempValidation),
              padding: const EdgeInsetsDirectional.all(8),
            ),
          );
        }*/
       getUserProfile();
      });
    }
  }

  getUserProfile() {

     print("i am in home address-----------------------------------------");
      onUnauthorized();
    processData<UserData>(_authRepository.getUserProfile(), onSuccess: (data) {
      pref.userData = data;
      Navigator.of(context).pop();
    },
  //   showErrorMsg: true,
  //   onFailure: (exception) {
       
  //    //   if (exception is UnauthorizedException) {
  //           Navigator.of(context).pushReplacementNamed(LoginView.routeName);
  //            notifyListeners();
  //     //    print("${exception}exception-------------------------------");
  //   //   onUnauthorized();
  //   //   return;
  //  // } 
       
  //   },
    );
  }

  void onPlaceSelect(Prediction? prediction) {
    context.hideKeyboard();
    //Log.debug(
       // "GetSearchLatLong: Lat: ${prediction?.lat}, Long: ${prediction?.lng}");
    searchController.text = prediction?.description ?? "";
    homeAddressController.text = prediction?.description ?? "";

    lat = prediction?.lat.toDouble() ?? 0;
    long = prediction?.lng.toDouble() ?? 0;

    searchController.selection = TextSelection.fromPosition(
        TextPosition(offset: (prediction?.description ?? "").length));

    notifyListeners();
  }

  void checkButtonDisplay() {
    if (lat == 0 && long == 0) {
      isButtonDisplay = false;
    } else {
      isButtonDisplay = true;
    }
  }

  void getHomeAddressUpdateTime() {
    // DateTime currentTime = DateTime.now();
    ///Home address check
    if((pref.userData?.homeAddressDate ?? "").isNotEmpty){
      var lastLocalTime = (pref.userData?.homeAddressDate ?? "").toDateTime();
      //Log.debug("GetHomeAddressDate: ${pref.userData?.homeAddressDate}");
      final difference = currentServerDate.difference(lastLocalTime ?? DateTime.now());
      //Log.debug("GetHomeAddressDifference: ${difference.inDays}");
      if (difference.inDays >= 30) {
        isHomeAddressReadyToUpdate = true;
        homeRemainingDays = "";
      } else {
        isHomeAddressReadyToUpdate = false;
        homeRemainingDays= getRemainDays(difference);
      }
    } else {
      isHomeAddressReadyToUpdate = true;
      homeRemainingDays = "";
    }

    ///Temp address check
    if((pref.userData?.tempAddressDate ?? "").isNotEmpty){
      var lastLocalTime = (pref.userData?.tempAddressDate ?? "").toDateTime();
      //Log.debug("GetTempAddressDate: ${pref.userData?.tempAddressDate}");
      final difference = currentServerDate.difference(lastLocalTime ?? DateTime.now());
      //Log.debug("GetTempAddressDifference: ${difference.inDays}");
      if (difference.inHours >= 24) {
        isTempAddressReadyToUpdate = true;
        tempRemainingHours = "";
      } else {
        isTempAddressReadyToUpdate = false;
        tempRemainingHours= getRemainHours(difference);
      }
    } else {
      isTempAddressReadyToUpdate = true;
      tempRemainingHours = "";
    }
    notifyListeners();
  }

  getTrustDetails({bool showLoader = false}) {
    processData<GetTrustData>(_userRepository.getTrustList(),
        showLoading: showLoader, onSuccess: (data) {
          pref.userData = pref.userData?.copyWith(trustDetails: data.trustDetails);
          currentServerDate = (data.currentDate ?? "").toDateTime() ?? DateTime.now();
          getHomeAddressUpdateTime();
          notifyListeners();
        });
  }

  void showUpdateDialog({required String title, required String desc, }) {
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
                    title,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    desc,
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
