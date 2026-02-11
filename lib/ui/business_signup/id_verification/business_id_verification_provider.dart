import 'dart:io';

import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:helpers/helpers.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart' as mime;
import 'package:provider/provider.dart';

import 'business_id_verification_view.dart';

class BusinessIdVerificationProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  GlobalKey<FormState> idVerificationKey = GlobalKey();

  List<String> countryList = [];
  File? files;

  Addresses? idAddresses;
  String selectedDocsCountry = "";
  TextEditingController idNumberController = TextEditingController();
  TextEditingController homeAddressController = TextEditingController();
  TextEditingController idVerificationMobileController = TextEditingController();
  List<String> countryDocList = [];
  Map<String, dynamic>? countryData;
  String? documentPath;
  PlatformFile? file;
  String? idImagePath;
  String? idImageServerPath;
  bool isImageEmpty = false;
  String selectedDocsName = "";
  String selectedCountryCode = "";
  String selectedDocsType = "";

  String address = '';
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];

  Country idSecondaryNumber = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

  final BusinessData? businessId;

  BusinessIdVerificationProvider(super.context, this.businessId) {
    setData();
    // updateIdDocument();
  }

  void setData() {
   // Log.debug("GetBusinessIdVerificationData: ${businessId?.toJson()}");
    homeAddressController.text = businessId?.document?.address?.name.toString() ?? "";
    if (businessId?.document?.secondaryNumber.isNullOrEmpty == false) {
      var secondary = getPhoneAndCode(businessId?.document?.secondaryNumber.toString() ?? "");
      if (secondary != null) {
        idSecondaryNumber = CountryPickerUtils.getCountryByPhoneCode(secondary.countryCode);
        idVerificationMobileController.text = secondary.phoneNumber;
      }
    }
    if (businessId?.document?.image?.isNullOrEmpty == false) {
      idImageServerPath = "${Singletons.I.environment.config.imageUrl}${businessId?.document!.image!.toString()}";
    }
   // Log.success("Image User");
    idNumberController.text = businessId?.document?.registrationNumber ?? "";
    idImageServerPath = (businessId?.document?.image ?? "").isNotEmpty ? "${Singletons.I.environment.config.userDocUrl}${businessId?.document?.image}" : "";
    idImagePath = "${businessId?.document?.image}";
    // selectedDocsType = "${businessId?.document?.docType}";
    selectedDocsType = (businessId?.document?.registrationNumber ?? "").isNotEmpty ? "0" : "-1";
    selectedCountryCode = "${businessId?.document?.country}";
    idImagePath = "${businessId?.document?.image}";
    //Log.debug("IdImagePath: ${businessId?.document?.image}");
   // Log.debug("IdImagePath: $idImageServerPath");
    notifyListeners();
  }

  /*void uploadImage(String selectImagePath) {
    var mimeType = mime.lookupMimeType(selectImagePath);
    print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    processData<FileResponse>(
      _authRepository.fileUpload(imagePath: selectImagePath),
      onSuccess: (data) {
        idImagePath = data.file;
        idImageServerPath = Singletons.I.environment.config.imageUrl + data.file;
        isImageEmpty = false;
        notifyListeners();
      },
      onFailure: (exception) {
        idImagePath = null;
        idImageServerPath = null;
        print('Data => ${exception.toString()}');
      },
    );
  }*/

  Future<void> uploadMultipleFile(List<PlatformFile> files) async {
    //Log.debug("files :::${files.toSet()}");
    if (files.isNotEmpty) {
      var onlyFiles = List<PlatformFile>.from(files);
      //onlyFiles.removeAt(0);
      final listFiles = await Future.wait(onlyFiles.map((e) {
        String? minType;
        minType = mime.lookupMimeType(e.path ?? "");
        // }
        return MultipartFile.fromFile(
          e.path ?? "",
          filename: e.path?.split("/").last,
          contentType: minType == null ? null : MediaType.parse(minType),
        );
      }));

     // Log.debug("ListFiles: ${listFiles.length}");

      await processData<dynamic>(
        _authRepository.uploadMultipleFile(file: listFiles),
        onSuccess: (data) {
          //Log.success("Document Path are ::- ${data[0]}");
          idImagePath = data[0];
        //  Log.success("Image Path are ::- ${data[0]}");
          idImageServerPath = Singletons.I.environment.config.userDocUrl + data[0];
        //  Log.success("Image Server Path are ::- ${data[0]}");
          isImageEmpty = false;
          notifyListeners();
        },
        onFailure: (exception) {
          idImagePath = null;
          idImageServerPath = null;
          print('Data => ${exception.toString()}');
        },
      );
    }
  }

  void getCountryData() {
    processData<Map<String, dynamic>>(
      _authRepository.getCountryDataList(),
      onSuccess: (data) {
        var country = data.values.toList().map((e) => e["title"]).toList();
        countryData = data;
        countryList = List.from(country);
      //  Log.debug("SelectedDocsType: $selectedDocsType, SelectedCountryCode: $selectedCountryCode");
        // if (selectedDocsType.isNullOrEmpty || selectedCountryCode.isNullOrEmpty) {
        if (selectedDocsType == "-1") {
        //  Log.debug("GetCountryData: ${countryList.first}");
          selectedDocsCountry = countryList.first;
          setNewDocsData();
        } else {
          setOldDocsData();
        }
      },
    );
  }

  void setOldDocsData() {
    selectedDocsCountry = countryData?.values.toList().where((element) => element["code"] == selectedCountryCode).first["title"];
    var types = (countryData?.values.toList().where((element) => element["title"] == selectedDocsCountry).first["types"]);
    /*var docs = types.values.toList();
    countryDocList = List.from(docs);
    var docsData = types.entries.where((element) => element.key == selectedDocsType);
    selectedDocsName = docsData.first.value;*/
    notifyListeners();
  }

  void setSelectedCountry(String countryName) {
    selectedDocsCountry = countryName;
    setNewDocsData();
  }

  void setNewDocsData() {
    var types = (countryData?.values.toList().where((element) => element["title"] == selectedDocsCountry).first["types"]);
    var docs = types.values.toList();
    countryDocList = List.from(docs);
    if (countryDocList.isEmpty) {
      countryDocList.add("other");
      selectedDocsName = countryDocList.first;
      selectedDocsType = AppConstants.otherCountryDocsType;
    } else {
      selectedDocsName = countryDocList.first;
      selectedDocsType = types.entries.where((element) => element.value == selectedDocsName).first.key;
    }
    selectedCountryCode = countryData?.values.toList().where((element) => element["title"] == selectedDocsCountry).first["code"];

    notifyListeners();
  }

  void setSelectedDocs(String docsName) {
    selectedDocsName = docsName;
    notifyListeners();
  }

  void verifyId() {
    if ((idImagePath ?? "").isEmpty) {
      isImageEmpty = true;
      notifyListeners();
    }
    if (idVerificationKey.currentState!.validate()) {
      /*if (homeAddressController.text.trim().toString() != businessId?.document?.address?.physicalAddress.toString()) {
        if (idAddresses == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please select location on map")),
          );
          return;
        }
      }*/
      if (!idImageServerPath.isNullOrEmpty) {
        var data = Document(
          /*address: DocumentAddress(
            name: homeAddressController.text.trim().toString(),
            latitude: idAddresses?.latitude ?? businessId?.document?.address?.location?.coordinates[1] ?? 0.0,
            longitude: idAddresses?.longitude ?? businessId?.document?.address?.location?.coordinates[0] ?? 0.0,
          ),
          secondaryNumber: idVerificationMobileController.text.trim().isEmpty ? "" : "+${idSecondaryNumber.phoneCode}${checkMobileNumber(idVerificationMobileController.text.trim())}",*/
          registrationNumber: idNumberController.text.trim().toString(),
          image: idImagePath ?? pref.userData?.document?.image,
          countryCode: selectedCountryCode,
          // documentType: selectedDocsType,
        );

        // print(data.toJson());

        processData<dynamic>(
          _authRepository.businessDocument(documentRequest: data, id: businessId?.id.toString() ?? ""),
          onSuccess: (data) {
          //  debugPrint("profile setting data is ${data.toString()}");
            getBusinessProfile();
          },
        );
      } else {
         commonSnackBar(S.of(context).pleaseUploadBusinessDocuments);
    
      }
    }
  }
   commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  void updateIdDocument() {
   // Log.debug("DocumentData: ${businessId?.document?.toJson()}");
    /*var idMobileNumber = getPhoneAndCode(pref.userData!.document.secondaryNumber.toString());
    debugPrint("primaryNumber ${idMobileNumber?.phoneNumber} ${idMobileNumber?.countryCode}");
    idSecondaryNumber = CountryPickerUtils.getCountryByPhoneCode(idMobileNumber?.countryCode ?? "27");
    idVerificationMobileController.text = idMobileNumber?.phoneNumber ?? "";*/
    homeAddressController.text = businessId?.document?.address?.physicalAddress ?? "";
    idNumberController.text = businessId?.document?.idNumber ?? "";
    idImageServerPath = (businessId?.document?.image ?? "").isNotEmpty ? "${Singletons.I.environment.config.userDocUrl}${businessId?.document?.image}" : "";
    idImagePath = "${businessId?.document?.image}";
    selectedDocsType = "${businessId?.document?.docType}";
    selectedCountryCode = "${businessId?.document?.country}";
    idImagePath = "${businessId?.document?.image}";
  //  Log.debug("IdImagePath: ${businessId?.document?.image}");
//Log.debug("IdImagePath: $idImageServerPath");
    notifyListeners();
  }

  BusinessData? businessData;

  getBusinessProfile() {
    processData<BusinessData>(_authRepository.getBusinessProfile(id: businessId?.id.toString() ?? ""), onSuccess: (data) {
      businessData = data;
      pref.businessData = data;
      commonSnackBar("the documents have been successfully submitted, pending admin verification");
      Navigator.of(context).pop(businessData!);
    });
  }

  void openMap() {
    if (homeAddressController.text.isNotEmpty) {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(
                  type: 'updateAddress',
                  latitude: businessId!.document!.address!.location!.coordinates[1],
                  longitude: businessId!.document!.address!.location!.coordinates[0]))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          idAddresses = addresses;
       //   debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses);
        }
      });
    } else {
      Navigator.of(context).pushNamed(LocationView.routeName, arguments: AddressArgument(type: 'newAddress')).then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          idAddresses = addresses;
        //  debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(
            addresses.latitude,
            addresses.longitude,
            addresses,
          );
        }
      });

      /*Navigator.of(context)
          .pushNamed(
        LocationView.routeName,
      )
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          idAddresses = addresses;
          debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses);
        }
      });*/
    }
  }

  getAddressFromLatLng(double? latitude, double? longitude, Addresses? addresses) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
    //  Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
     // Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      homeAddressController.text = address;

     // Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  Future<void> openDocumentSheet() async {
    var result = await showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) => Container(
        padding: MediaQuery.of(context).viewPadding,
        child: ChangeNotifierProvider.value(
          value: this,
          child: IdDocumentPicker(),
        ),
      ),
    );
  }

  Future<void> pickFile() async {
    final pickFile = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (pickFile != null) {
      file = pickFile.files.first;
      /*Navigator.of(context).pop(pickFile.files);
      notifyListeners();*/
      if (file != null) {
        uploadMultipleFile([file!]);
      }
    } /*else {
      Navigator.of(context).pop();
    }*/
  }

  Future<void> getImage() async {
    final pickFile = await FilePicker.platform.pickFiles(allowMultiple: false, type: FileType.image);
    if (pickFile != null) {
      file = pickFile.files.first;
      // Navigator.of(context).pop(pickFile.files);
     // Log.success("Result are ::- $file");
      if (file != null) {
        uploadMultipleFile([file!]);
      }
    } /*else {
      Navigator.of(context).pop();
    }*/
  }

  bool isAbleToUpload() {
    return (Singletons.I.pref.businessData?.docsUploadStatus == BusinessDocsUploadStatus.none.value ||
        Singletons.I.pref.businessData?.docsUploadStatus == BusinessDocsUploadStatus.reject.value);
  }
}
