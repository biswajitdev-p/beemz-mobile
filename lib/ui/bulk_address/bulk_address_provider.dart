part of 'bulk_address_view.dart';

class BulkAddressProvider extends BaseProvider {
  GlobalKey<FormState> formKey = GlobalKey();
  Country country;
  List<BulkAddressModel> bulkAddressList = [];
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];
  Addresses? selectedAddress;
  String address = '';
  dynamic latitude;

  dynamic longitude;
  List<AddressDetailsRequest> addressDetailsList = [];
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationNameController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();

  int index = 0;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  BulkAddressProvider(super.context, {required this.country, required this.bulkAddressList}) {
    for (var element in bulkAddressList) {
      businessNameController.text = element.businessNameController.text;
      locationNameController.text = element.businessLocationNameController.text;
      descriptionController.text = element.descriptionController.text;
      emailController.text = element.emailController.text;
      addressController.text = element.physicalAddressController.text;
      var alternativeMobileNumber = getPhoneAndCode(element.mobileController.text);
      mobileController.text = alternativeMobileNumber?.phoneNumber ?? "";
      country = CountryPickerUtils.getCountryByPhoneCode(alternativeMobileNumber?.countryCode ?? "27");
      latitude = element.latitude;
      longitude = element.longitude;
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void openMap(BulkAddressModel bulkAddressModel) {
    if (bulkAddressList.isNullOrEmpty) {
      Navigator.of(context).pushNamed(LocationView.routeName, arguments: AddressArgument(type: 'newAddress')).then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
        //  debugPrint("address is ${addresses.toJson()}");
          latitude = addresses.latitude ?? 0.0;
          longitude = addresses.longitude ?? 0.0;
          getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(bulkLatitude: bulkAddressModel.longitude, bulkLongitude: bulkAddressModel.latitude, type: "updateAddress"))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
       //   debugPrint("address is ${addresses.toJson()}");
          latitude = addresses.latitude ?? 0.0;
          longitude = addresses.longitude ?? 0.0;
          getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses, bulkAddressModel: bulkAddressModel);
        }
      });
    }
  }

  getAddressFromLatLng(double? latitude, double? longitude, Addresses? addresses, {BulkAddressModel? bulkAddressModel}) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
     // Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
     // Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      addressController.text = address;
      bulkAddressModel?.physicalAddressController.text = address;
    //  Log.debug("Address Index ::- ${bulkAddressModel?.physicalAddressController.text}");

     //Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  onTapSaveChanges() async {
    var bulkAddress;
    bulkAddressList.removeWhere((element) => element.mobileController.text.isEmpty);
    for (var element in bulkAddressList) {
      bulkAddress = AddressDetailsRequest(
          businessName: element.businessNameController.text.trim(),
          businessLocationName: element.businessLocationNameController.text.trim(),
          physicalAddress: element.physicalAddressController.text.trim(),
          description: element.descriptionController.text.trim(),
          email: element.emailController.text.trim(),
          mobile: checkMobileNumber(element.mobileController.text.trim()),
          latitude: latitude ?? 0.0,
          longitude: longitude ?? 0.0);
      addressDetailsList.add(bulkAddress);
    }

    await processData(
        _authRepository.bulkAddressRequest(
          bulkAddressRequest: BulkAddressRequest(addressDetails: addressDetailsList),
          id: pref.businessData?.id ?? "",
        ), onSuccess: (data) {
      bulkAddressList.clear();
      addressDetailsList.clear();
      Navigator.of(context).pop(true);
    });
  }
}
