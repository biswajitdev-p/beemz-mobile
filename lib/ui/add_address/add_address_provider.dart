import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:excel_dart/excel_dart.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:helpers/helpers.dart';

class AddAddressProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  var excel = Excel.createExcel();
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationNameController = TextEditingController();
  TextEditingController businessNameController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  Country country;

  Addresses? selectedAddress;
  List<AddBusinessAddress> addressList = [];
  String address = '';
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];

  String profileImageServerPath = "";
  String profileImagePath = "";

  final AddressArgument? addressArgument;

  AddAddressProvider(super.context,
      {required this.country, this.addressArgument}) {
    if (addressArgument!.type == "updateAddress") {
     // Log.success("Id Are ::- ${addressArgument?.businessAddress!.toJson()}");
      locationNameController.text =
          addressArgument?.businessAddress?.businessLocationName ?? "";
      businessNameController.text =
          addressArgument?.businessAddress?.businessName ?? "";
      addressController.text =
          addressArgument?.businessAddress?.physicalAddress ?? "";
      emailController.text = addressArgument?.businessAddress?.email ?? "";
      descriptionController.text =
          addressArgument?.businessAddress?.description ?? "";
      profileImageServerPath = addressArgument?.businessAddress?.image ?? "";
      var alternativeMobileNumber =
          getPhoneAndCode(addressArgument?.businessAddress?.mobile ?? "");
      mobileController.text = alternativeMobileNumber?.phoneNumber ?? "";
      country = CountryPickerUtils.getCountryByPhoneCode(
          alternativeMobileNumber?.countryCode ?? "91");
    } else {
      businessNameController.text =
          addressArgument?.businessAddress?.businessName ?? "";
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  void saveAddress() {
    if (formKey.currentState!.validate()) {
      if (addressArgument?.type != "updateAddress") {
        if (selectedAddress == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).pleaseSelectLocationOnMap)),
          );
          return;
        }
        var data = AddBusinessAddress(
          profileImage: profileImageServerPath,
          businessName: businessNameController.text.trim().toString(),
          businessLocationName: locationNameController.text.trim().toString(),
          physicalAddress: addressController.text.trim().toString(),
          longitude: selectedAddress?.longitude.toString(),
          latitude: selectedAddress?.latitude.toString(),
          description: descriptionController.text.trim().toString(),
          email: emailController.text.trim().toString(),
          mobile:
              "+${country.phoneCode}${checkMobileNumber(mobileController.text.trim())}",
        );
        processData<BusinessAddress>(
          _authRepository.addBusinessAddressV2(
              data, addressArgument?.businessData?.id ?? ""),
          onSuccess: (data) {
            handleLoader(false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).businessAddedSuccessfully)),
            );
            Navigator.of(context).pop(true);
          },
          showLoading: profileImagePath.isNullOrEmpty ? true : false,
          onFailure: (exception) {
            handleLoader(false);
          },
        );
      } else {
        processData<dynamic>(
            _authRepository.updateBusinessAddressV2(
                id: addressArgument?.businessData?.id ?? "",
                updateBusinessAddress: UpdateBusinessAddress(
                  profileImage: profileImageServerPath,
                  id: addressArgument?.businessAddress?.id,
                  businessName: businessNameController.text.trim().toString(),
                  businessLocationAddress:
                      locationNameController.text.trim().toString(),
                  physicalAddress: addressController.text.trim().toString(),
                  longitude: selectedAddress != null
                      ? selectedAddress?.longitude
                      : addressArgument
                          ?.businessAddress?.location?.coordinates[0],
                  latitude: selectedAddress != null
                      ? selectedAddress?.latitude
                      : addressArgument
                          ?.businessAddress?.location?.coordinates[1],
                  description: descriptionController.text.trim().toString(),
                  email: emailController.text.trim().toString(),
                  mobile:
                      "+${country.phoneCode}${checkMobileNumber(mobileController.text.trim())}",
                )), onSuccess: (data) {
          if (!addressArgument!.businessAddress!.primaryAddress) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S.of(context).businessUpdateSuccessfully),
              ),
            );
            Navigator.of(context).pop(true);
          } else {
            getBusinessProfile();
          }
        });
      }
    }
  }

  void openMap() {
    if (addressArgument!.type != "updateAddress") {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(type: 'newAddress'))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
         // debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(
              addresses.latitude, addresses.longitude, addresses);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(
                  longitude: addressArgument
                          ?.businessAddress?.location?.coordinates[0] ??
                      0.0,
                  latitude: addressArgument
                          ?.businessAddress?.location?.coordinates[1] ??
                      0.0,
                  type: "updateAddress"))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
        //  debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(
              addresses.latitude, addresses.longitude, addresses);
        }
      });
    }
  }

  getAddressFromLatLng(
      double? latitude, double? longitude, Addresses? addresses) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
    //  Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
   //   Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      addressController.text = address;

    //  Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  void getBusinessProfile() {
    processData<BusinessData>(
        _authRepository.getBusinessProfile(
            id: addressArgument?.businessData?.id ?? ""), onSuccess: (data) {
      pref.businessData = data;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).businessUpdateSuccessfully)),
      );
      Navigator.of(context).pop(true);
    });
  }

  Future<void> getImage() async {
    final pickedFile = await ImagePicker().pickImage(context);
    if (pickedFile != null) {
      profileImagePath = pickedFile.path;
      if (!profileImageServerPath.isNullOrEmpty) {
        profileImageServerPath = "";
      }
      notifyListeners();
    }
  }

  void uploadImage() {
    if(formKey.currentState!.validate())
      {
        handleLoader(true);
        processData<ImageResponse>(
          _authRepository.uploadImageForBusiness(imagePath: profileImagePath),
          onSuccess: (data) {
            profileImageServerPath = data.image;
            notifyListeners();
            saveAddress();
          },
          showLoading: false,
          onFailure: (exception) {
            profileImageServerPath = "";
            profileImagePath = "";
            handleLoader(false);
            /*print('Data => $profileImageServerPath');*/
          },
        );
      }

  }
}

class AddressArgument {
  final BusinessData? businessData;
  final String? type;
  final BusinessAddress? businessAddress;
  final double latitude;
  final double longitude;
  final String? bulkLatitude;
  final String? bulkLongitude;

  AddressArgument(
      {this.businessData,
      this.type,
      this.businessAddress,
      this.latitude = 0.0,
      this.longitude = 0.0,
      this.bulkLatitude,
      this.bulkLongitude});
}
