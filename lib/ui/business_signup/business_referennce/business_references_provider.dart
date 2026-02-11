import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/di/dependency.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:flutter/widgets.dart';

class BusinessReferencesProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  GlobalKey<FormState> referenceFromKey = GlobalKey();

  Country firstCountry = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  Country secondCountry = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  Country thirdCountry = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

  TextEditingController firstReferenceNameController = TextEditingController();
  TextEditingController firstReferenceNumberController = TextEditingController();
  TextEditingController firstReferenceEmailController = TextEditingController();

  TextEditingController secondReferenceNameController = TextEditingController();
  TextEditingController secondReferenceNumberController = TextEditingController();
  TextEditingController secondReferenceEmailController = TextEditingController();

  TextEditingController thirdReferenceNameController = TextEditingController();
  TextEditingController thirdReferenceNumberController = TextEditingController();
  TextEditingController thirdReferenceEmailController = TextEditingController();

  final BusinessData? businessId;

  BusinessReferencesProvider(super.context, this.businessId) {
    setData();
  }

  void setData() {
    var index = 1;
    businessId?.reference?.forEach((element) {
    //  debugPrint("element ${element.toJson()}");
      if (index == 1) {
        var referenceOne = getPhoneAndCode(element.mobile ?? "");
        firstCountry = CountryPickerUtils.getCountryByPhoneCode(referenceOne?.countryCode ?? "91");
        firstReferenceNameController.text = element.name ?? "";
        firstReferenceNumberController.text = referenceOne?.phoneNumber ?? "";
        firstReferenceEmailController.text = element.email ?? "";
      }
      if (index == 2) {
        var referenceTwo = getPhoneAndCode(element.mobile ?? "");
        secondCountry = CountryPickerUtils.getCountryByPhoneCode(referenceTwo?.countryCode ?? "91");
        secondReferenceNameController.text = element.name ?? "";
        secondReferenceNumberController.text = referenceTwo?.phoneNumber ?? "";
        secondReferenceEmailController.text = element.email ?? "";
      }
      if (index == 3) {
        var referenceThree = getPhoneAndCode(element.mobile ?? "");
        thirdCountry = CountryPickerUtils.getCountryByPhoneCode(referenceThree?.countryCode ?? "91");
        thirdReferenceNameController.text = element.name ?? "";
        thirdReferenceNumberController.text = referenceThree?.phoneNumber ?? "";
        thirdReferenceEmailController.text = element.email ?? "";
      }
      index++;
    });
    notifyListeners();
  }

  void saveReference() {
    List<ReferenceRequest> referenceList = [
      if (firstReferenceNameController.text.isNotEmpty &&
          firstReferenceNumberController.text.isNotEmpty &&
          firstReferenceEmailController.text.isNotEmpty)
        ReferenceRequest(
            name: firstReferenceNameController.text.trim().toString(),
            mobile: "+${firstCountry.phoneCode}${firstReferenceNumberController.text.trim()}",
            email: firstReferenceEmailController.text.trim().toString()),
      if (secondReferenceNameController.text.isNotEmpty &&
          secondReferenceNumberController.text.isNotEmpty &&
          secondReferenceEmailController.text.isNotEmpty)
        ReferenceRequest(
            name: secondReferenceNameController.text.trim().toString(),
            mobile: "+${secondCountry.phoneCode}${secondReferenceNumberController.text.trim()}",
            email: secondReferenceEmailController.text.trim().toString()),
      if (thirdReferenceNameController.text.isNotEmpty &&
          thirdReferenceNumberController.text.isNotEmpty &&
          thirdReferenceEmailController.text.isNotEmpty)
        ReferenceRequest(
            name: thirdReferenceNameController.text.trim().toString(),
            mobile: "+${thirdCountry.phoneCode}${thirdReferenceNumberController.text.trim()}",
            email: thirdReferenceEmailController.text.trim().toString()),
    ];

    print("reference list --> ${referenceList.map((e) => e.toJson())}");

    processData<dynamic>(
      _authRepository.businessReference(list: referenceList, id: businessId?.id.toString() ?? ""),
      onSuccess: (data) {
        getBusinessProfile();
      },
    );
  }

  BusinessData? businessData;

  getBusinessProfile() {
    processData<BusinessData>(_authRepository.getBusinessProfile(id: businessId?.id.toString() ?? ""), onSuccess: (data) {
      businessData = data;
      Navigator.of(context).pop(businessData!);
    });
  }

  void selectedCountryFroReference(Country value, int count) {
    if (count == 1) {
      firstCountry = value;
    } else if (count == 2) {
      secondCountry = value;
    } else if (count == 3) {
      thirdCountry = value;
    }
    notifyListeners();
  }
}
