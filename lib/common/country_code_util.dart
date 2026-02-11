
import 'package:country_picker/country_picker.dart';
import 'package:helpers/helpers.dart';

class CountryCodeModel{
  final String phoneNumber;
  final String countryCode;

  const CountryCodeModel({
    required this.phoneNumber,
    required this.countryCode,
  });
}

/*CountryCodeModel? getPhoneAndCode(String phoneNumber){
  if(phoneNumber.isNullOrEmpty || phoneNumber.isEmpty) return null;
  var mob = phoneNumber.replaceAll("+", "");
  var countryData = countryList.firstWhere((element) => mob.startsWith(element.phoneCode));
  var number = mob.replaceAll(countryData.phoneCode, "");
  return CountryCodeModel(phoneNumber: number, countryCode: countryData.phoneCode);
}*/

CountryCodeModel? getPhoneAndCode(String phoneNumber){
  if(phoneNumber.isNullOrEmpty || phoneNumber.isEmpty) return null;
  var mob = phoneNumber.replaceAll("+", "");
  var countryData = countryList.firstWhere((element) => mob.startsWith(element.phoneCode));
  var number = mob.substring(countryData.phoneCode.length);
  return CountryCodeModel(phoneNumber: number, countryCode: countryData.phoneCode);
}