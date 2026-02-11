part of 'personal_profile_complete.dart';

class PersonalProfileCompleteProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();

  int currentStep = 1;
  int totalStep = 2;
  GlobalKey<FormState> formKey = GlobalKey();
  GlobalKey<FormState> secondStepFormKey = GlobalKey();
  GlobalKey<FormState> businessSecondStepFormKey = GlobalKey();
  GlobalKey<FormState> referenceFromKey = GlobalKey();
  TextEditingController userNameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController userStatusController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController homeAddressController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController idNumberController = TextEditingController();
  TextEditingController docsNameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController refereesController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController secondaryMobileController = TextEditingController();
  TextEditingController primaryMobileController = TextEditingController();
  TextEditingController alternativeMobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  TextEditingController idVerificationMobileController =
      TextEditingController();

  //Business
  TextEditingController businessSecondaryMobileController =
      TextEditingController();
  TextEditingController businessAlternativeMobileController =
      TextEditingController();
  TextEditingController businessRegistrationNumberController =
      TextEditingController();
  TextEditingController businessAccountNumberController =
      TextEditingController();
  TextEditingController businessDebitCardNumberController =
      TextEditingController();
  TextEditingController businessCardExpiryDateController =
      TextEditingController();
  TextEditingController businessCardCVVDateController = TextEditingController();
  TextEditingController businessAdvertisementMessageController =
      TextEditingController();

  /*///Change Email or mobile or Full name
  TextEditingController newEmailController = TextEditingController();
  TextEditingController newMobileController = TextEditingController();
  TextEditingController newFullNameController = TextEditingController();
  Country newCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  TextEditingController otpController = TextEditingController();
  bool isGetOtpEnable = false;
  bool isSentOtp = false;
  ChangeData changeData = ChangeData.mobile;
  LoginSignUpVerify loginSignUpVerify = LoginSignUpVerify.mobile;
  bool hasError = true;
  ///------------------*/

  List<AddressControllerModel> addressControllerList = [
    AddressControllerModel(controller: TextEditingController()),
  ];

  Country country;

  Country firstCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  Country secondCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  Country thirdCountry = CountryPickerUtils.getCountryByPhoneCode("27");

  Country personalNumber = CountryPickerUtils.getCountryByPhoneCode("27");
  Country secondaryProfileNumber =
      CountryPickerUtils.getCountryByPhoneCode("27");
  Country alternativeNumber = CountryPickerUtils.getCountryByPhoneCode("27");

  Country idSecondaryNumber = CountryPickerUtils.getCountryByPhoneCode("27");

  // radio group
  late SingingCharacter locationSharing = SingingCharacter.None;
  late SingingCharacter locationSharingWithSystem = SingingCharacter.None;
  late SingingCharacter locationSharingWithSpecificContact =
      SingingCharacter.None;
  late SingingCharacter locationSharingWithPublic = SingingCharacter.None;

  late SingingCharacter pictureVisibility = SingingCharacter.Yes;
  late SingingCharacter statusVisibility = SingingCharacter.Yes;
  late SingingCharacter postVisibility = SingingCharacter.Yes;
  late SingingCharacter designationVisibility = SingingCharacter.Yes;

  late SingingCharacter acceptMessagesFromPublic = SingingCharacter.Yes;
  late SingingCharacter acceptMessagesFromContactList = SingingCharacter.Yes;
  late SingingCharacter acceptMessagesFromAdvertisements = SingingCharacter.Yes;

  String? profileImagePath;
  String? profileImageServerPath;
  String? userImageImagePath;
  String? userImageImageServerPath;
  String? businessProfileImagePath;
  String? businessAdvertisementFilePath;
  String? businessAdvertisementFilePathThumb;
  String? documentPath;
  String? documentNameOrHint = S.current.decUploadIdDocuments;

  String? selfieImagePath;
  String? selfieImageServerPath;

  String? idImagePath;
  String? idImageServerPath;
  bool isUpdateLimitOver = false;

  RegistrationType? registrationType;

  String address = '';
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];

  String profileAddress = '';
  String idAddress = '';

  Addresses? profileAddresses;
  Addresses? idAddresses;

  //references controller
  TextEditingController firstReferenceNameController = TextEditingController();
  TextEditingController firstReferenceNumberController =
      TextEditingController();
  TextEditingController firstReferenceEmailController = TextEditingController();

  //Country firstReferenceCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  int firstEndorsedStatus = 0;

  // CheckBox
  bool isPublicly = true;
  bool isLinkedUser = false;
  bool isWithBeemz = false;
  bool isNotShare = false;

  TextEditingController secondReferenceNameController = TextEditingController();
  TextEditingController secondReferenceNumberController =
      TextEditingController();
  TextEditingController secondReferenceEmailController =
      TextEditingController();

  //Country secondReferenceCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  int secondEndorsedStatus = 0;

  TextEditingController thirdReferenceNameController = TextEditingController();
  TextEditingController thirdReferenceNumberController =
      TextEditingController();
  TextEditingController thirdReferenceEmailController = TextEditingController();

  //Country thirdReferenceCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  int thirdEndorsedStatus = 0;
  ap.AudioSource? audioSource;

  String? audioPath;
  String? profileImage;

  bool? letChangeEmail;
  bool? letChangeMobile;
  bool letChangeFullName = true;

  List<String> userStatusList = [];
  List<String> countryList = [];
  List<String> countryDocList = [];
  List<GenderData> genderDataList = [];
  String selectedDocsCountry = "";
  String selectedDocsName = "";
  String selectedCountryCode = "";
  String selectedDocsType = "";
  GenderData? selectedGender;
  Map<String, dynamic>? countryData;
  DateTime? selectedDate;
  String dateOfBirth = "";
  bool isParentRequired = false;
  bool isApiLoading = true;
  bool isAlreadyAdded = false;
  TextEditingController searchController = TextEditingController();
  var selectedSearchIndex = 0;
  Country parentCountry = CountryPickerUtils.getCountryByPhoneCode("27");
  String searchMode = '';
  List<String> searchString = [];
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];

  // SearchUser? searchUserData;
  DocumentParentData? documentParentData;
  int type = 0;
  double latitude = 0;
  double longitude = 0;

  List<SyncContactDataResponse> beemzUserList = [];
  List<SyncContactDataResponse> beemzSearchList = [];
  AddContactData? addContactData;
  var locationPermission = false;

  List<PhotosVideoData> media = [];

  List<PopupMenuData> popUpImageMenu = [
    PopupMenuData(
      id: 1,
      name: S.current.labelSetAsBanner,
    ),
    PopupMenuData(
      id: 2,
      name: S.current.labelSetAsProfile,
    ),
    PopupMenuData(
      id: 3,
      name: S.current.btnRemove,
    ),
    PopupMenuData(
      id: 4,
      name: S.current.changePermission,
    ),
  ];

  List<PopupMenuData> popUpVideoMenu = [
    PopupMenuData(
      id: 3,
      name: S.current.btnRemove,
    ),
    PopupMenuData(
      id: 4,
      name: S.current.changePermission,
    ),
  ];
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

  PersonalProfileCompleteProvider(super.context,
      {required this.country, int? type}) {
    //Log.debug("GetSelectionType: $type");
    if (type == 1) {
      getGlobalUser();
      getContacts();
      callLinkListAPI(isOpenDialog: false);
      getCountryData();
    }
  }

  @override
  void onCreate() {
    super.onCreate();
    searchString.add(SearchMode.linkList.name);
    searchString.add(SearchMode.contacts.name);
    searchString.add(SearchMode.global.name);
    searchString.add(SearchMode.email.name);
    searchString.add(SearchMode.mobile.name);
    searchMode = searchString.first;
    updateProfile();
    updateReferences();
    updatePermission();
    updateIdDocument();
  }

  getUserProfile({bool isPop = true}) {
    processData<UserData>(
      _authRepository.getUserProfile(),
      onSuccess: (data) {
        pref.userData = data;
        if (isPop) {
          eventBus.fire(AppConstants.updateMyProfile);
          Navigator.of(context).pop(true);
          notifyListeners();
        }
        /*if (!isPop) {
        getCountryData();
      } else {
        Navigator.of(context).pop(true);
      }*/
      },
      //   showErrorMsg: true,
      //   onFailure: (exception) {
      //  print("${exception}exception-------------------------------");

      //      //if (exception is UnauthorizedException) {
      //         Navigator.of(context).pushReplacementNamed(LoginView.routeName);
      //    // onUnauthorized();
      //    // return;
      //   //}
      //    notifyListeners();

      //   },
    );
  }

  void updateReferences() {
    var index = 1;
    pref.userData?.reference?.forEach((element) {
      //   debugPrint("element ${element.toJson()}");
      if (index == 1) {
        var referenceOne = getPhoneAndCode(element.mobile ?? "");
        // firstReferenceCountry = CountryPickerUtils.getCountryByPhoneCode(referenceOne?.countryCode ?? "91");
        firstCountry = CountryPickerUtils.getCountryByPhoneCode(
            referenceOne?.countryCode ?? "91");
        firstReferenceNameController.text = element.name ?? "";
        firstReferenceNumberController.text = referenceOne?.phoneNumber ?? "";
        firstReferenceEmailController.text = element.email ?? "";
        firstEndorsedStatus = element.isEndorsed;
      }
      if (index == 2) {
        var referenceTwo = getPhoneAndCode(element.mobile ?? "");
        // secondReferenceCountry = CountryPickerUtils.getCountryByPhoneCode(referenceTwo?.countryCode ?? "91");
        secondCountry = CountryPickerUtils.getCountryByPhoneCode(
            referenceTwo?.countryCode ?? "91");
        secondReferenceNameController.text = element.name ?? "";
        secondReferenceNumberController.text = referenceTwo?.phoneNumber ?? "";
        secondReferenceEmailController.text = element.email ?? "";
        secondEndorsedStatus = element.isEndorsed;
      }
      if (index == 3) {
        var referenceThree = getPhoneAndCode(element.mobile ?? "");
        // thirdReferenceCountry = CountryPickerUtils.getCountryByPhoneCode(referenceThree?.countryCode ?? "91");
        thirdCountry = CountryPickerUtils.getCountryByPhoneCode(
            referenceThree?.countryCode ?? "91");
        thirdReferenceNameController.text = element.name ?? "";
        thirdReferenceNumberController.text = referenceThree?.phoneNumber ?? "";
        thirdReferenceEmailController.text = element.email ?? "";
        thirdEndorsedStatus = element.isEndorsed;
      }
      index++;
    });
    notifyListeners();
  }

  void updateIdDocument() {
    //Log.debug("DocumentData: ${pref.userData?.document?.toJson()}");
    homeAddressController.text =
        pref.userData?.document?.homeAddress?.physicalAddress ?? "";
    docsNameController.text = pref.userData?.document?.docName ?? "";
    idNumberController.text = pref.userData?.document?.idNumber ?? "";
    selfieImageServerPath = (pref.userData?.document?.idVerifySelfie ?? "")
            .isNotEmpty
        ? "${Singletons.I.environment.config.userDocUrl}${pref.userData?.document?.idVerifySelfie}"
        : "";
    idImageServerPath = (pref.userData?.document?.image ?? "").isNotEmpty
        ? "${Singletons.I.environment.config.userDocUrl}${pref.userData?.document?.image}"
        : "";
    idImagePath = "${pref.userData?.document?.image}";
    selectedDocsType = "${pref.userData?.document?.docType}";
    selectedCountryCode = "${pref.userData?.document?.country}";
    idImagePath = "${pref.userData?.document?.image}";
    //Log.debug(
    // "ChekcUpdateLimitOver: ${((pref.userData?.documentUpdateCount ?? 0) >= 3 && pref.userData?.trustDetails?.id == 2)}");
    isUpdateLimitOver = ((pref.userData?.documentUpdateCount ?? 0) >= 3 &&
        pref.userData?.trustDetails?.id == 2 &&
        (pref.userData?.parent?.id ?? "").isEmpty);
    //Log.debug("IdImagePath: ${pref.userData?.document?.image}");
    //Log.debug("IdImagePath: $idImageServerPath");
    notifyListeners();
  }

  void updateProfile() {
    userNameController.text = pref.userData?.userName ?? "";
    fullNameController.text = pref.userData?.fullName ?? "";
    emailController.text = pref.userData?.email ?? "";
    letChangeEmail = emailController.text.isNotEmpty;
    userImageImagePath = pref.userData?.bannerImage;
    media = pref.userData?.photos ?? [];

    // profileImageServerPath = pref.userData?.profilePic?.replaceAll("localhost:7009", "eade-136-232-118-126.in.ngrok.io");
    // profileImageServerPath = pref.userData?.profilePic;
    //Log.debug("ProfileImagePath: $profileImageServerPath");
    //Log.debug("ProfileImagePath: ${pref.userData?.photos}");
    bioController.text = pref.userData?.bio ?? "";
    addressController.text = pref.userData?.address?.physicalAddress ?? "";
    profileImagePath = pref.userData?.profilePic;
    profileImageServerPath = pref.userData?.profilePic;
    userStatusController.text = pref.userData?.userStatus ?? "";
    //Log.debug('data is ${pref.userData?.toJson()}');
    //Log.debug('data is ${media}');
    //Log.debug('data is ${pref.userData?.photos}');

    if ((pref.userData!.optionalMobile?.alternative ?? "").isNotEmpty) {
      var alternativeMobileNumber =
          getPhoneAndCode(pref.userData!.optionalMobile!.alternative!);
      alternativeMobileController.text =
          alternativeMobileNumber?.phoneNumber ?? "";
      alternativeNumber = CountryPickerUtils.getCountryByPhoneCode(
          alternativeMobileNumber?.countryCode ?? "91");
    }

    if ((pref.userData!.optionalMobile?.secondary ?? "").isNotEmpty) {
      var secondaryNumber =
          getPhoneAndCode(pref.userData!.optionalMobile!.secondary.toString());
      secondaryMobileController.text = secondaryNumber?.phoneNumber ?? "";
      secondaryProfileNumber = CountryPickerUtils.getCountryByPhoneCode(
          secondaryNumber?.countryCode ?? "91");
    }

    if ((pref.userData!.mobile ?? "").isNotEmpty) {
      var primaryNumber = getPhoneAndCode(pref.userData!.mobile.toString());
      primaryMobileController.text = primaryNumber?.phoneNumber ?? "";
      personalNumber = CountryPickerUtils.getCountryByPhoneCode(
          primaryNumber?.countryCode ?? "91");
    }

    letChangeMobile = primaryMobileController.text.isNotEmpty;
    notifyListeners();
  }

  void updatePermission() {
    isPublicly = pref.userData?.permissions?.location.withPublic ?? true;
    isLinkedUser =
        pref.userData?.permissions?.location.withLinkedContact ?? false;
    isWithBeemz = pref.userData?.permissions?.location.whileUsingApp ?? false;
    isNotShare = pref.userData?.permissions?.location.notShared ?? false;

    pictureVisibility = pref.userData?.permissions?.visibility.picture ?? true
        ? SingingCharacter.Yes
        : SingingCharacter.No;
    statusVisibility = pref.userData?.permissions?.visibility.status ?? true
        ? SingingCharacter.Yes
        : SingingCharacter.No;
    postVisibility = pref.userData?.permissions?.visibility.post ?? true
        ? SingingCharacter.Yes
        : SingingCharacter.No;
    designationVisibility =
        pref.userData?.permissions?.visibility.designation ?? true
            ? SingingCharacter.Yes
            : SingingCharacter.No;

    acceptMessagesFromPublic =
        pref.userData?.permissions?.acceptMessage.public ?? true
            ? SingingCharacter.Yes
            : SingingCharacter.No;
    acceptMessagesFromContactList =
        pref.userData?.permissions?.acceptMessage.contact ?? true
            ? SingingCharacter.Yes
            : SingingCharacter.No;
    acceptMessagesFromAdvertisements =
        pref.userData?.permissions?.acceptMessage.marketing ?? true
            ? SingingCharacter.Yes
            : SingingCharacter.No;

    notifyListeners();
  }

  void selectedCountry(Country value, MobileNumberType mobileNumberType) {
    if (mobileNumberType.name == MobileNumberType.Personal.name) {
      personalNumber = value;
    } else if (mobileNumberType.name == MobileNumberType.Secondary.name) {
      secondaryProfileNumber = value;
    } else if (mobileNumberType.name == MobileNumberType.Alternative.name) {
      alternativeNumber = value;
    } else if (mobileNumberType.name == MobileNumberType.IdSecondary.name) {
      idSecondaryNumber = value;
    }
    notifyListeners();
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

  void uploadFile(String path, ImagePickerSelection imagePickerSelection) {
    processData<FileResponse>(
      _authRepository.fileUpload(imagePath: path),
      onSuccess: (data) {
        if (imagePickerSelection.name == ImagePickerSelection.Selfie.name) {
          selfieImagePath = data.file;
          selfieImageServerPath =
              "${Singletons.I.environment.config.userDocUrl}${data.file}";
          notifyListeners();
        } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
          idImageServerPath =
              "${Singletons.I.environment.config.userDocUrl}${data.file}";
          idImagePath = data.file;
          notifyListeners();
        }
      },
      onFailure: (exception) {
        if (imagePickerSelection.name == ImagePickerSelection.Selfie.name) {
          selfieImageServerPath = null;
          selfieImagePath = null;
          notifyListeners();
        } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
          idImageServerPath = null;
          idImagePath = null;
          notifyListeners();
        }
      },
    );
  }

  void uploadImage(
      {required String selectImagePath,
      required ImagePickerSelection imagePickerSelection,
      VideoResponse? videoData,
      int photosPermission = -2,
      required int isImage}) {
    //Log.debug("CoverImage 2:: ${imagePickerSelection.name}  $selectImagePath");
    //Log.debug("CoverImage 2:: ${imagePickerSelection.name == ImagePickerSelection.CoverImage.name ? 3 : 4}  ");

    commonSnackBar("uploading…please wait");

    processData<PhotosVideoData>(
      _authRepository.uploadCoverImage(
          imagePath: selectImagePath,
          type:
              imagePickerSelection.name == ImagePickerSelection.CoverImage.name
                  ? 3
                  : 4,
          photosPermission: photosPermission,
          isImage: isImage),
      onSuccess: (imageVideoData) {
        if (imagePickerSelection.name == ImagePickerSelection.CoverImage.name) {
          userImageImagePath = imageVideoData.image;
          pref.userData =
              pref.userData?.copyWith(bannerImage: imageVideoData.image);
          notifyListeners();
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.MultipleImage.name) {
          if (isImage == 1) {
            media.add(PhotosVideoData(
                image: imageVideoData.image ?? "",
                permission: photosPermission));
          } else {
            media.add(PhotosVideoData(
                video: imageVideoData.videoData?.video ?? "",
                thumb: imageVideoData.videoData?.thumbnail ?? "",
                permission: photosPermission));
          }
          pref.userData = pref.userData?.copyWith(photos: media);
          notifyListeners();
        }
        commonSnackBar("upload complete");

        eventBus.fire(AppConstants.updateMyProfile);
        notifyListeners();
      },
    );
  }

  void onChange(String key, SingingCharacter? p1) {
    if (key == "location") {
      locationSharing = p1!;
    } else if (key == "locationWithSystem") {
      locationSharingWithSystem = p1!;
    } else if (key == "locationWithContact") {
      locationSharingWithSpecificContact = p1!;
    } else if (key == "locationWithPublic") {
      locationSharingWithPublic = p1!;
    } else if (key == "pictureVisibility") {
      pictureVisibility = p1!;
    } else if (key == "statusVisibility") {
      statusVisibility = p1!;
    } else if (key == "postVisibility") {
      postVisibility = p1!;
    } else if (key == "messageFromPublic") {
      acceptMessagesFromPublic = p1!;
    } else if (key == "messageFromContact") {
      acceptMessagesFromContactList = p1!;
    } else if (key == "messageFromThirdParty") {
      acceptMessagesFromAdvertisements = p1!;
    } else if (key == "showEmployeeDesignation") {
      designationVisibility = p1!;
    }
    notifyListeners();
  }

  void toSecondStep() {
    Navigator.of(context).pushNamed(RegisterStepTwoView.routeName);
    //print("currentStep is $currentStep");
  }

  void openMap(ImagePickerSelection imagePickerSelection) {
    Navigator.of(context)
        .pushNamed(LocationView.routeName,
            arguments: AddressArgument(type: 'newAddress'))
        .then((addresses) async {
      if (addresses != null && addresses is Addresses) {
        //   debugPrint("address is ${addresses.toJson()}");
        if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
          profileAddresses = addresses;
        } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
          idAddresses = addresses;
        }
        getAddressFromLatLng(addresses.latitude, addresses.longitude, addresses,
            imagePickerSelection);
      }
    });
  }

  getAddressFromLatLng(double? latitude, double? longitude,
      Addresses? addresses, ImagePickerSelection imagePickerSelection) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      //Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
        addressController.text = address;
      } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
        homeAddressController.text = address;
      }

      //Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      //Log.debug('E : $e');
    }
  }

  // void saveProfile() {
  //   if (secondStepFormKey.currentState!.validate()) {
  //     /*if (addressController.text.trim().toString() != pref.userData?.address?.name.toString()) {
  //       if (profileAddresses == null) {
  //         ScaffoldMessenger?.of(context).showSnackBar(
  //           const SnackBar(content: Text("Please select location on map")),
  //         );
  //         return;
  //       }
  //     }*/
  //     var data = CompleteProfileRequest(
  //       email: letChangeEmail == true || emailController.text.trim().isEmpty
  //           ? null
  //           : emailController.text.trim().toString(),

  //       fullName: fullNameController.text.trim().toString(),
  //       userName: userNameController.text.trim().toString(),

  //       mobile: letChangeMobile == true ||
  //               primaryMobileController.text.trim().isEmpty
  //           ? null
  //           : "+${personalNumber.phoneCode}${checkMobileNumber(primaryMobileController.text.trim())}",
  //       /*address: Address(
  //         name: addressController.text.trim().toString(),
  //         latitude: profileAddresses?.latitude ?? pref.userData?.address?.location?.coordinates[1] ?? 0.0,
  //         longitude: profileAddresses?.longitude ?? pref.userData?.address?.location?.coordinates[0] ?? 0.0,
  //       ),*/
  //       bio: bioController.text.trim().toString(),
  //       optionalMobile: OptionalMobileNumber(
  //           secondary:
  //               "+${secondaryProfileNumber.phoneCode}${checkMobileNumber(secondaryMobileController.text.trim())}",
  //           alternative:
  //               "+${alternativeNumber.phoneCode}${checkMobileNumber(alternativeMobileController.text.trim())}"),
  //       userStatus: userStatusController.text.trim().toString(),

  //     );notifyListeners();

  //     processData<dynamic>(
  //       _authRepository.completeProfile(profileRequest: data),
  //       onSuccess: (data) {
  //         getUserProfile();
  //         notifyListeners();
  //       },
  //     );
  //   }
  // }

  void saveProfile() async {
    if (secondStepFormKey.currentState!.validate()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var data = CompleteProfileRequest(
        email: letChangeEmail == true || emailController.text.trim().isEmpty
            ? null
            : emailController.text.trim().toString(),
        fullName: fullNameController.text.trim().toString(),
        userName: userNameController.text.trim().toString(),
        mobile: letChangeMobile == true ||
                primaryMobileController.text.trim().isEmpty
            ? null
            : "+${personalNumber.phoneCode}${checkMobileNumber(primaryMobileController.text.trim())}",
        bio: bioController.text.trim().toString(),
        optionalMobile: OptionalMobileNumber(
            secondary:
                "+${secondaryProfileNumber.phoneCode}${checkMobileNumber(secondaryMobileController.text.trim())}",
            alternative:
                "+${alternativeNumber.phoneCode}${checkMobileNumber(alternativeMobileController.text.trim())}"),
        userStatus: userStatusController.text.trim().toString(),
      );
      notifyListeners();

      // Save data to SharedPreferences
      await prefs.setString('email', data.email ?? '');
      await prefs.setString('fullName', data.fullName!.trim().toString());
      await prefs.setString('userName', data.userName!.trim().toString());
      await prefs.setString('mobile', data.mobile ?? '');
      await prefs.setString('bio', data.bio);
      await prefs.setString(
          'secondaryMobile', data.optionalMobile.secondary ?? '');
      await prefs.setString(
          'alternativeMobile', data.optionalMobile.alternative ?? '');
      await prefs.setString('userStatus', data.userStatus);

      notifyListeners();

      processData<dynamic>(
        _authRepository.completeProfile(profileRequest: data),
        onSuccess: (data) {
          getUserProfile();
          notifyListeners();
        },
      );
    }
  }

  void toThirdStep() {
    Navigator.of(context).pushNamed(RegisterStepThreeView.routeName);
    //  print("currentStep is $currentStep");
  }

  void saveReference() {
    //  print("currentStep is $currentStep");

    List<ReferenceRequest> referenceList = [
      if (firstReferenceNameController.text.isNotEmpty &&
          (firstReferenceNumberController.text.isNotEmpty ||
              firstReferenceEmailController.text.isNotEmpty))
        ReferenceRequest(
            name: firstReferenceNameController.text.trim().toString(),
            mobile: firstReferenceNumberController.text.isNotEmpty
                ? "+${firstCountry.phoneCode}${firstReferenceNumberController.text.trim()}"
                : "",
            email: firstReferenceEmailController.text.trim().toString()),
      if (secondReferenceNameController.text.isNotEmpty &&
          (secondReferenceNumberController.text.isNotEmpty ||
              secondReferenceEmailController.text.isNotEmpty))
        ReferenceRequest(
            name: secondReferenceNameController.text.trim().toString(),
            mobile: secondReferenceNumberController.text.isNotEmpty
                ? "+${secondCountry.phoneCode}${secondReferenceNumberController.text.trim()}"
                : "",
            email: secondReferenceEmailController.text.trim().toString()),
      if (thirdReferenceNameController.text.isNotEmpty &&
          (thirdReferenceNumberController.text.isNotEmpty ||
              thirdReferenceEmailController.text.isNotEmpty))
        ReferenceRequest(
            name: thirdReferenceNameController.text.trim().toString(),
            mobile: thirdReferenceNumberController.text.isNotEmpty
                ? "+${thirdCountry.phoneCode}${thirdReferenceNumberController.text.trim()}"
                : "",
            email: thirdReferenceEmailController.text.trim().toString()),
    ];

    //print("reference list --> ${referenceList.map((e) => e.toJson())}");

    /*processData<MessageResponse>(
      _authRepository.profileReference(profileSettingRequest: referenceList),
      onSuccess: (data) {
        print("profile setting data is ${data.message}");
        getUserProfile();
      },
    );*/
  }

  void completeProfile() {
    var req = Permissions(
        location: LocationPermissionRequest(
            notShared: isNotShare,
            withPublic: isPublicly,
            withLinkedContact: isLinkedUser,
            whileUsingApp: isWithBeemz),
        visibility: VisibilityReq(
          picture: pictureVisibility.name == SingingCharacter.Yes.name,
          status: statusVisibility.name == SingingCharacter.Yes.name,
          post: postVisibility.name == SingingCharacter.Yes.name,
          designation: designationVisibility.name == SingingCharacter.Yes.name,
        ),
        acceptMessage: AcceptMessage(
          public: acceptMessagesFromPublic.name == SingingCharacter.Yes.name,
          contact:
              acceptMessagesFromContactList.name == SingingCharacter.Yes.name,
          marketing: acceptMessagesFromAdvertisements.name ==
              SingingCharacter.Yes.name,
        ));

    // print("req is ${req.toJson()}");
    profileSetting(req);
  }

  void profileSetting(Permissions permissions) {
    processData<dynamic>(
      _authRepository.profileSetting(profileSettingRequest: permissions),
      onSuccess: (data) {
        if (!permissions.location.notShared) {
          getLocation(permissions);
        } else {
          pref.removeGeoTag = true;
        }
        getUserProfile();
      },
    );
  }

  void getLocation(Permissions permissions) async {
    var isPermissionGranted =
        await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context)
                .checkPermission(showDeniedDialog: true);
            //Log.debug("PermissionGranted $locationPermission");
          }
          setLatLong(permissions);
        });
      } else {
        locationPermission = await PermissionHelper.location(context)
            .checkPermission(showDeniedDialog: true);
        setLatLong(permissions);
      }
    } else {
      locationPermission = true;
      setLatLong(permissions);
    }
  }

  void setLatLong(Permissions permissions) async {
    /*var locationPermission = await PermissionHelper.location(context).checkPermission();
    //Log.debug("PermissionGranted $locationPermission");*/

    if (locationPermission) {
      if (!pref.isLocationTimerStart) {
        eventBus.fire(AppConstants.locationPermissionGranted);
      }
      //Log.debug("PermissionGranted");
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;
      saveGeoTag(permissions);
    }
  }

  Future<void> saveGeoTag(Permissions permissions) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latitude, longitude);
    if (!placemarks.isEmptyOrNull) {
      pref.geoTag = GeoTag(
          location:
              LocationData(type: "Point", coordinates: [longitude, latitude]),
          name:
              "${placemarks.first.locality}, ${placemarks.first.administrativeArea}, ${placemarks.first.country}");
    }
  }

  void verifyId() {
    //Log.debug("DocsImage: $idImageServerPath");
    if (isParentRequired) {
      if (selectedGender?.id == 0) {
        commonSnackBar(S.of(context).pleaseSelectGender);
      } else if ((dateOfBirth).isEmpty) {
        commonSnackBar(S.of(context).pleaseSelectDateOfBirth);
      } else {
        sendParentIdData();
      }
    } else {
      if (selectedDocsType == AppConstants.otherCountryDocsType &&
          docsNameController.text.trim().isEmpty) {
        commonSnackBar(S.of(context).pleaseEnterDocumentName);
      } else if (idNumberController.text.trim().isEmpty) {
        commonSnackBar(S.of(context).pleaseEnterDocumentsIdNumber);
      } else if ((idImageServerPath ?? "").isEmpty) {
        commonSnackBar(S.of(context).pleaseSelectDocumentsPicture);
      } else if (selectedGender?.id == 0) {
        commonSnackBar(S.of(context).pleaseSelectGender);
      } else if ((dateOfBirth).isEmpty) {
        commonSnackBar(S.of(context).pleaseSelectDateOfBirth);
      } else {
        callVerifyIdAPI();
      }
    }
  }

  void callVerifyIdAPI() {
    var docsName = selectedDocsType == AppConstants.otherCountryDocsType
        ? docsNameController.text.trim()
        : selectedDocsName;
    var data = Document(
        idNumber: idNumberController.text.trim().toString(),
        image: idImagePath ?? pref.userData?.document?.image,
        countryCode: selectedCountryCode,
        documentType: selectedDocsType,
        gender: selectedGender?.id ?? 0,
        dateOfBirth: dateOfBirth,
        documentName: docsName);

    processData<MessageResponse>(
      _authRepository.profileDocument(documentRequest: data),
      onSuccess: (data) {
        //    debugPrint("profile setting data is ${data.toJson()}");
        getUserProfile();
      },
    );
  }

  void sendParentIdData() {
    var data = ParentIdDataRequest(
      // parentUserId: searchUserData?.sId ?? "",
      parentUserId: documentParentData?.id ?? "",
      gender: selectedGender?.id ?? 0,
      dateOfBirth: dateOfBirth,
    );

    processData<dynamic>(
      _authRepository.sendParentIdData(parentIdDataRequest: data),
      onSuccess: (data) {
        // debugPrint("profile setting data is $data");
        getUserProfile();
        //showMobileEmailVerificationDialog();
      },
    );
  }

  void removeAdvertisementMedia() {
    businessAdvertisementFilePath = null;
    businessAdvertisementFilePathThumb = null;
    notifyListeners();
  }

  void addAddress() {
    if (addressControllerList.last.controller.text.isNotEmpty) {
      addressControllerList
          .add(AddressControllerModel(controller: TextEditingController()));
      notifyListeners();
    }
  }

  Future<void> getCameraImage({required prefix.ImageSource imageSource}) async {
    image_picker.XFile? pickFile =
        await prefix.ImagePicker().pickImage(source: imageSource);
    var file = File(pickFile!.path);
    var selectImagePath = file.path;
    //Log.debug("selectImagePath => $selectImagePath");
    uploadFile(file.path, ImagePickerSelection.Selfie);
  }

  Future<void> getImage(ImagePickerSelection imagePickerSelection) async {
    if (imagePickerSelection.name == ImagePickerSelection.MultipleImage.name) {
      pickImageVideo();
    } else {
      final pickedFile =
          // imagePickerSelection.name == ImagePickerSelection.CoverImage.name ?
          await common.ImagePicker().pickImage(context);
      // : await prefix.ImagePicker().pickMultiImage();

      //Log.debug("CoverImage 3:: $pickedFile");
      if (pickedFile != null) {
        if (imagePickerSelection.name == ImagePickerSelection.CoverImage.name) {
          //     print("path ${pickedFile.path}");
          userImageImagePath = pickedFile.path;
          if (userImageImagePath != null) {
            uploadImage(
                selectImagePath: userImageImagePath!,
                imagePickerSelection: imagePickerSelection,
                isImage: 1);
          }
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.MultipleImage.name) {
          //     print("path ${pickedFile.path}");
          userImageImageServerPath = pickedFile.path;
          if (userImageImageServerPath != null) {
            getPhotosPermission(
                selectedPhoto: userImageImageServerPath ?? "",
                imagePickerSelection: imagePickerSelection,
                isImage: 1,
                type: 2);
            // uploadImage(userImageImageServerPath!, imagePickerSelection);
          }
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.Profile.name) {
          uploadProfileImage(pickedFile.path, imagePickerSelection);
        }
        notifyListeners();
      }
    }
  }

  Future<void> removeImage(String selectImagePath,
      {required int isImage}) async {
    //Log.debug("SelectedPhotos: $selectImagePath");
    processData<dynamic>(
        _authRepository.deletePostImage(
            imageName: selectImagePath, isImage: isImage), onSuccess: (data) {
      eventBus.fire(AppConstants.updateMyProfile);
      if (isImage == 1) {
        var index =
            media.indexWhere((element) => element.image == selectImagePath);
        if (index != -1) {
          media.removeAt(index);
        }
      } else {
        var index =
            media.indexWhere((element) => element.video == selectImagePath);
        if (index != -1) {
          media.removeAt(index);
        }
      }
      pref.userData = pref.userData?.copyWith(photos: media);
      //Log.debug('data is ${pref.userData?.photos}');
      //Log.debug('data is ${media}');
      notifyListeners();
    });
  }

  Future<void> pickMedia(
      {bool hasRemoveOption = false, VoidCallback? onRemove}) async {
    var mediaType = await _MediaOptionChooser.show(
      context: context,
      hasRemoveOption: hasRemoveOption,
      onRemove: onRemove,
    );

    // print(mediaType);

    if (mediaType == null) return;
    if (mediaType == MediaType.Image) {
      getImage(ImagePickerSelection.CoverImage);
    } else {
      getVideo();
    }
  }

  Future<void> getVideo() async {
    final pickedFile = await common.ImagePicker().pickVideo(context);
    businessAdvertisementFilePath = pickedFile?.path;
    // print("path ${pickedFile?.path}");

    businessAdvertisementFilePathThumb = await VideoThumbnail.thumbnailFile(
      video: pickedFile!.path,
      thumbnailPath: await tempDirectory(),
      imageFormat: ImageFormat.WEBP,
      maxHeight: 96,
      // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
      quality: 75,
    );

    notifyListeners();
  }

  void onChangeCheckBox(bool value, int type) {
    switch (type) {
      case 1:
        isPublicly = true;
        isLinkedUser = false;
        isWithBeemz = false;
        isNotShare = false;
        break;
      case 2:
        isLinkedUser = true;
        isPublicly = false;
        isWithBeemz = false;
        isNotShare = false;
        break;
      case 3:
        isLinkedUser = false;
        isPublicly = false;
        isWithBeemz = true;
        isNotShare = false;
        break;
      case 4:
        isLinkedUser = false;
        isPublicly = false;
        isWithBeemz = false;
        isNotShare = true;
        break;
    }
    notifyListeners();
  }

  Future<void> onRecordAudio() async {
    var result = await Navigator.of(context).pushNamed(RecordAudio.routeName);
    if (result != null) {
      audioSource = ap.AudioSource.uri(Uri.parse(result.toString()));
      audioPath = result.toString();
      notifyListeners();
      // print("result :: ${result.toString()}");
    }
  }

  void onPlayTap() {
    showDialog(
      context: context,
      builder: (_) {
        return Center(
          child: SizedBox(
            height: 205,
            child: Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              backgroundColor: context.colorScheme.onPrimary,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  audioSource != null
                      ? AudioPlayer(
                          source: audioSource!,
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> pickPdf() async {
    FilePickerResult? resultPdf = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);

    if (resultPdf != null) {
      documentPath = File(resultPdf.files.single.path!).path;

      documentNameOrHint = documentPath?.split("/").last.toString();

      notifyListeners();

      //   debugPrint("doc name is $documentNameOrHint");
    }
  }

  String getEndorsedStatus(int endorsedStatus) {
    switch (endorsedStatus) {
      case 1:
        return "Pending";
      case 2:
        return "Endorsed";
      case 3:
        return "Not Endorsed";
      default:
        return "";
    }
  }

  getEndorsedStatusColor(int endorsedStatus) {
    switch (endorsedStatus) {
      case 1:
        return AppColor.lightYellow;
      case 2:
        return AppColor.colorGreen;
      case 3:
        return AppColor.error;
    }
  }

  void getCountryData() {
    selectedDate = (pref.userData?.document?.dateOfBirth ?? "").isEmpty
        ? DateTime.now()
        : DateTime.parse(pref.userData?.document?.dateOfBirth ?? "");
    dateOfBirth = (pref.userData?.document?.dateOfBirth ?? "").isEmpty
        ? ""
        : selectedDate!.toLocalString("yyyy-MM-dd");

    genderDataList = const [
      GenderData(id: 0, genderName: "select gender"),
      GenderData(id: 1, genderName: "male"),
      GenderData(id: 2, genderName: "female"),
      GenderData(id: 3, genderName: "trans gender"),
      GenderData(id: 4, genderName: "non-binary"),
      GenderData(id: 5, genderName: "other"),
    ];

    selectedGender = pref.userData?.document?.gender == 0
        ? genderDataList[0]
        : genderDataList[pref.userData?.document?.gender ?? 0];
    documentParentData = pref.userData?.parent;
    // if ((pref.userData?.document?.parentId ?? "").isNotEmpty && pref.userData?.parent != null) {
    if ((documentParentData?.mobile ?? "").isNotEmpty ||
        (documentParentData?.email ?? "").isNotEmpty) {
      documentParentData = pref.userData?.parent;
      documentParentData?.isProfileComplete = 1;
      isAlreadyAdded = true;
      isApiLoading = false;

      if ((documentParentData?.mobile ?? "").isNotEmpty &&
          (documentParentData?.email ?? "").isEmpty) {
        var parentMobileNumber =
            getPhoneAndCode(documentParentData?.mobile ?? "");
        parentCountry = CountryPickerUtils.getCountryByPhoneCode(
            parentMobileNumber?.countryCode ?? "27");
        searchController.text = parentMobileNumber?.phoneNumber ?? "";
      } else {
        searchController.text = pref.userData?.parent?.email ?? "";
      }
      getYearsFromSelectedDate(selectedDate ?? DateTime.now());
      processData<Map<String, dynamic>>(_authRepository.getCountryDataList(),
          onSuccess: (data) {
        var country = data.values.toList().map((e) => e["title"]).toList();
        countryData = data;
        countryList = List.from(country);
        countryList.sort((a, b) {
          return a.compareTo(b);
        });
        isApiLoading = false;
        selectedDocsCountry = countryList.first;
        notifyListeners();
        setNewDocsData();
      });
    } else {
      processData<Map<String, dynamic>>(
        _authRepository.getCountryDataList(),
        onSuccess: (data) {
          var country = data.values.toList().map((e) => e["title"]).toList();
          countryData = data;
          countryList = List.from(country);
          isApiLoading = false;
          //Log.debug("SelectedDocsType: $selectedDocsType, SelectedCountryCode: $selectedCountryCode");
          // if (selectedDocsType.isNullOrEmpty || selectedCountryCode.isNullOrEmpty) {
          if (pref.userData?.document?.docType == -1) {
            //Log.debug("GetCountryData: ${countryList.first}");
            selectedDocsCountry = countryList.first;
            setNewDocsData();
          } else {
            setOldDocsData();
          }

          if (pref.userData?.trustDetails?.id == 2) {
            getYearsFromSelectedDate(selectedDate ?? DateTime.now());
          }
        },
      );
    }
  }

  void setOldDocsData() {
    selectedDocsCountry = countryData?.values
        .toList()
        .where((element) => element["code"] == selectedCountryCode)
        .first["title"];
    var types = (countryData?.values
        .toList()
        .where((element) => element["title"] == selectedDocsCountry)
        .first["types"]);
    var docs = types.values.toList();
    countryDocList = List.from(docs);
    //Log.debug("CheckCountryDocsList: ${countryDocList.length}");
    if (countryDocList.isEmpty) {
      countryDocList.add("other");
      selectedDocsName = countryDocList.first;
      selectedDocsType = AppConstants.otherCountryDocsType;
    } else {
      var docsData =
          types.entries.where((element) => element.key == selectedDocsType);
      selectedDocsName = docsData.first.value;
    }
    notifyListeners();
  }

  void setNewDocsData() {
    var types = (countryData?.values
        .toList()
        .where((element) => element["title"] == selectedDocsCountry)
        .first["types"]);
    var docs = types.values.toList();
    countryDocList.clear();
    countryDocList = List.from(docs);
    if (countryDocList.isEmpty) {
      countryDocList.add("other");
      selectedDocsName = countryDocList.first;
      selectedDocsType = AppConstants.otherCountryDocsType;
    } else {
      selectedDocsName = countryDocList.first;
      selectedDocsType = types.entries
          .where((element) => element.value == selectedDocsName)
          .first
          .key;
    }
    selectedCountryCode = countryData?.values
        .toList()
        .where((element) => element["title"] == selectedDocsCountry)
        .first["code"];

    notifyListeners();
  }

  void setSelectedCountry(String countryName) {
    selectedDocsCountry = countryName;
    setNewDocsData();
  }

  void setSelectedDocs(String docsName) {
    selectedDocsName = docsName;
    var types = (countryData?.values
        .toList()
        .where((element) => element["title"] == selectedDocsCountry)
        .first["types"]);
    selectedDocsType = types.entries
        .where((element) => element.value == selectedDocsName)
        .first
        .key;
    notifyListeners();
  }

  void openDatePicker() async {
    context.hideKeyboard();
    var pickedDate = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendar,
      context: context,
      initialDate: selectedDate!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
      firstDate: DateTime(1950),
      lastDate: DateTime.now().subtract(Duration()),
    );

    //Log.debug("SelectedDate: $pickedDate");

    if (pickedDate != null) {
      dateOfBirth = pickedDate.toLocalString("yyyy-MM-dd");
      selectedDate = pickedDate;
      getYearsFromSelectedDate(pickedDate);
      notifyListeners();
    }
  }

  void getYearsFromSelectedDate(DateTime pickedDate) {
    final date2 = DateTime.now();
    final years = date2.difference(pickedDate).inDays ~/ 365;
    //Log.debug("GetYearBetween: $years, DOB: $dateOfBirth");
    isParentRequired = years < 18;
    //Log.debug("GetYearBetweenAfter: $isParentRequired");
    notifyListeners();
  }

  void setSelectGender(GenderData? genderData) {
    selectedGender = genderData;
    notifyListeners();
  }

  showStatusDialog() {
    userStatusList = [
      S.of(context).txtAvailable,
      S.of(context).txtBusy,
      S.of(context).txtAtSchool,
      S.of(context).txtAtTheMovies,
      S.of(context).txtAtWork,
      S.of(context).txtBatteryAboutToDie,
      S.of(context).txtCantTalkBeemzOnly,
      S.of(context).txtInAMeeting,
      S.of(context).txtAtTheGym,
      S.of(context).txtSleeping,
      S.of(context).txtUrgentCallsOnly,
    ];
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).titleSelectStatus,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                    const Gap(8),
                    ListView.separated(
                      itemCount: userStatusList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            userStatusController.text = userStatusList[index];
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 12, right: 12, bottom: 12),
                            child: Text(
                              userStatusList[index],
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(6),
                    ),
                  ],
                )),
          );
        });
  }

  void openChangeMobileEmail({
    required ChangeData change,
    String? verifyEmail,
    String? verifyMobile,
  }) {
    var mobile = verifyMobile ??
        (primaryMobileController.text.trim().isNotEmpty
            ? "+${personalNumber.phoneCode} ${checkMobileNumber(primaryMobileController.text.trim())}"
            : "");

    Navigator.of(context)
        .pushNamed(ChangeMobileEmailView.routeName,
            arguments: ChangeMobileEmailData(
              changeData: change,
              email: verifyEmail ?? emailController.text.trim(),
              mobile: mobile,
            ))
        .then((value) {
      if (value != null) {
        if (value != true) {
          ChangeMobileEmailData changeMobileEmailData =
              value as ChangeMobileEmailData;

          if (changeMobileEmailData.changeData == ChangeData.mobile) {
            primaryMobileController.text =
                (changeMobileEmailData.mobile ?? "").trim();
            personalNumber = changeMobileEmailData.country ??
                CountryPickerUtils.getCountryByPhoneCode("27");
            pref.userData = pref.userData?.copyWith(
                mobile:
                    "+${personalNumber.phoneCode}${checkMobileNumber(primaryMobileController.text)}");
            notifyListeners();
          } else if (changeMobileEmailData.changeData ==
              ChangeData.alternativeMobile) {
            alternativeMobileController.text =
                (changeMobileEmailData.mobile ?? "").trim();
            alternativeNumber = changeMobileEmailData.country ??
                CountryPickerUtils.getCountryByPhoneCode("27");
            var optionalMobile = OptionalMobileNumber(
                secondary:
                    "+${personalNumber.phoneCode}${checkMobileNumber(alternativeMobileController.text)}");
            pref.userData =
                pref.userData?.copyWith(optionalMobile: optionalMobile);
            notifyListeners();
          } else if (changeMobileEmailData.changeData ==
              ChangeData.secondaryMobile) {
            secondaryMobileController.text =
                (changeMobileEmailData.mobile ?? "").trim();
            secondaryProfileNumber = changeMobileEmailData.country ??
                CountryPickerUtils.getCountryByPhoneCode("27");
            var optionalMobile = OptionalMobileNumber(
                secondary:
                    "+${personalNumber.phoneCode}${checkMobileNumber(secondaryMobileController.text)}");
            pref.userData =
                pref.userData?.copyWith(optionalMobile: optionalMobile);
            notifyListeners();
          } else if (changeMobileEmailData.changeData == ChangeData.email) {
            emailController.text = (changeMobileEmailData.email ?? "").trim();
            pref.userData =
                pref.userData?.copyWith(email: emailController.text);
          } else if (changeMobileEmailData.changeData == ChangeData.fullName) {
            fullNameController.text = (changeMobileEmailData.name ?? "").trim();
            pref.userData =
                pref.userData?.copyWith(fullName: fullNameController.text);
          } else {
            getUserProfile(isPop: false);
          }
          getUserProfile(isPop: false);
        }
      }
    });
  }

  void selectedParentCountry(Country value) {
    parentCountry = value;
    notifyListeners();
  }

  void changeSearchMode() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: ListView.separated(
                itemCount: searchString.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      if (selectedSearchIndex != index) {
                        searchMode = searchString[index];
                        searchController.text = "";
                        documentParentData = null;
                        selectedSearchIndex = index;
                        //Log.debug("GetSelectedSearchIndex: $selectedSearchIndex");
                        if (selectedSearchIndex == SearchMode.linkList.index) {
                          callLinkListAPI();
                          notifyListeners();
                          Navigator.of(context).pop();
                        } else if (selectedSearchIndex ==
                            SearchMode.contacts.index) {
                          notifyListeners();
                          Navigator.of(context).pop();
                          showContactListDialog(beemzSearchList);
                        } else {
                          notifyListeners();
                          Navigator.of(context).pop();
                        }
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColor.lightGrey,
                      ),
                      child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            searchString[index],
                            style: context.textTheme.headlineLarge?.copyWith(
                                color: context.colorScheme.onSecondary),
                          )),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Gap(20),
              ),
            ),
          );
        });
  }

  void searchUser(String value) {
    if (selectedSearchIndex == SearchMode.email.index ||
        selectedSearchIndex == SearchMode.mobile.index) {
      var isVerify = 0;
      if (selectedSearchIndex == SearchMode.email.index) {
        isVerify = validateEmail(value) == null ? 1 : 0;
      } else if (selectedSearchIndex == SearchMode.mobile.index) {
        isVerify = validateMobileNumber(value) == null ? 1 : 0;
      }

      if (isVerify == 1) {
        var searchText = "";
        if (selectedSearchIndex == SearchMode.email.index) {
          searchText = value.trim();
        } else {
          searchText = "${parentCountry.phoneCode}${value.trim()}";
        }

        processData<List<SearchUser>>(
          _userRepository.searchUser(
              search: searchText, skipIds: pref.userData!.id!),
          onSuccess: (data) {
            //Log.debug("GetSearchData: $data");
            if (data.isNotEmpty) {
              //searchUserData = data.first;
              documentParentData = DocumentParentData(
                  id: data.first.sId ?? "",
                  permissions: data.first.permissions,
                  profilePic: data.first.image?.profilePic ?? "",
                  fullName: data.first.fullName ?? data.first.userName ?? "",
                  userName: data.first.userName ?? data.first.fullName ?? "",
                  email: data.first.email ?? "",
                  mobile: data.first.mobile ?? "",
                  isProfileComplete: data.first.isProfileComplete ?? 0);

              notifyListeners();
            }
          },
        );
      } else {
        if (selectedSearchIndex == SearchMode.email.index) {
          commonSnackBar(S.current.errorEmailInvalid);
        } else if (selectedSearchIndex == SearchMode.mobile.index) {
          commonSnackBar(S.current.errorMobileNumberInvalid);
        }
      }
    } else if (selectedSearchIndex == SearchMode.linkList.index) {
      //Log.debug("ShowLinkList");
      var list = linkedListData
          .where((e) =>
              (e.name ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.userName ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.email ?? "")
                  .toLowerCase()
                  .equalsIgnoreCase(value.toLowerCase()) ||
              (e.mobile ?? "")
                  .toLowerCase()
                  .equalsIgnoreCase(value.toLowerCase()))
          .toList();
      showLinkListDialog(list);
    } else if (selectedSearchIndex == SearchMode.contacts.index) {
      //Log.debug("ShowContacts");
      searchPhoneContact(value);
    } else if (selectedSearchIndex == SearchMode.global.index) {
      //Log.debug("ShowGlobalSearch");
      var searchText = searchController.text.trim();
      searchGlobalUser(searchText);
    }
  }

  void callLinkListAPI({bool isOpenDialog = true}) {
    var id =
        "/${pref.userData?.businessId ?? "0"}/${AppConstants.myLinkedListType}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        linkedListData = List<LinkedListResponse>.from(data
            .where((element) =>
                element.friendStatus != 1 &&
                element.friendStatus != 2 &&
                (element.businessName ?? "").isEmpty)
            .toList());
        // linkedListData = List<LinkedListResponse>.from(data);
        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
        notifyListeners();
        if (isOpenDialog) {
          showLinkListDialog(linkedListSearchData);
        }
      },
    );
  }

  void showLinkListDialog(List<LinkedListResponse> linkedListSearchData) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).tabLinkList,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                    const Gap(12),
                    /* TextFormField(
                      controller: searchController,
                      textInputAction: TextInputAction.search,
                      keyboardType: TextInputType.text,
                      onChanged: searchData,
                      decoration: InputDecoration(
                        hintText: MaterialLocalizations.of(context).searchFieldLabel,
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: context.colorScheme.surfaceVariant,
                        ),
                        prefixIcon: IconButton(
                          splashRadius: 24,
                          onPressed: () {},
                          icon: const Icon(Icons.search),
                        ),
                      ),
                    ),
                    const Gap(12),*/
                    Expanded(
                      child: linkedListSearchData.isNotEmpty
                          ? ListView.separated(
                              shrinkWrap: true,
                              separatorBuilder: (context, index) =>
                                  const Gap(0.2),
                              itemCount: linkedListSearchData.length,
                              itemBuilder: (context, index) {
                                var data = linkedListSearchData[index];
                                return Row(
                                  children: [
                                    Expanded(
                                      child: ListTile(
                                        onTap: () {
                                          selectLinkListUser(data);
                                          Navigator.of(context).pop();
                                        },
                                        horizontalTitleGap: 12,
                                        leading: AppImage.circleNetwork(
                                          data.permissions?.visibility
                                                      .picture ??
                                                  true
                                              ? Singletons.I.environment.config
                                                      .imageUrl +
                                                  (data.image ?? "")
                                              : "",
                                          size: 40,
                                          placeHolder:
                                              AppImages.userProfilePlaceHolder,
                                        ),
                                        title: Text(
                                          data.name ?? "${data.userName}",
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14),
                                        ),
                                        subtitle: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "@${data.userName ?? data.name}",
                                                style: context
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color: context.colorScheme
                                                      .surfaceVariant,
                                                ),
                                              ),
                                            ),
                                            const Gap(2),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            )
                          : Center(
                              child: Text(
                                "no ${S.of(context).tabLinkList} found",
                                style: context.textTheme.displayLarge?.copyWith(
                                    color: context.colorScheme.primary),
                              ),
                            ),
                    ),
                  ],
                )),
          );
        });
  }

  void selectLinkListUser(LinkedListResponse data) {
    documentParentData = DocumentParentData(
      email: data.email ?? "",
      permissions: Permissions(
        visibility: VisibilityReq(
          picture: data.permissions?.visibility.picture ?? true,
          status: data.permissions?.visibility.status ?? true,
          post: data.permissions?.visibility.post ?? true,
          designation: data.permissions?.visibility.designation ?? true,
        ),
        location: LocationPermissionRequest(
          notShared: data.permissions?.location.notShared ?? true,
          whileUsingApp: data.permissions?.location.whileUsingApp ?? true,
          withLinkedContact:
              data.permissions?.location.withLinkedContact ?? true,
          withPublic: data.permissions?.location.withPublic ?? true,
        ),
        acceptMessage: AcceptMessage(
          marketing: data.permissions?.acceptMessage.marketing ?? true,
          contact: data.permissions?.acceptMessage.contact ?? true,
          public: data.permissions?.acceptMessage.public ?? true,
        ),
      ),
      id: data.id,
      fullName: data.name,
      mobile: data.mobile,
      isProfileComplete: data.isProfileComplete,
      profilePic: data.image,
      userName: data.userName,
    );
    notifyListeners();
  }

  void searchData(String value) {
    if (value.isNullOrEmpty) {
      linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
    } else {
      linkedListSearchData.clear();
      var list = linkedListData
          .where((e) =>
              (e.name ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      linkedListSearchData = list;
    }
    notifyListeners();
  }

  Future<void> getGlobalUser() async {
    Position position = await Geolocator.getCurrentPosition();
    latitude = position.latitude;
    longitude = position.longitude;
    notifyListeners();
  }

  Future<void> searchGlobalUser(String name) async {
    if (searchController.text.isNotEmpty) {
      return await processData<List<GlobalUser>>(
          _userRepository.searchGlobalUser(
              skipId: pref.userData?.id ?? "",
              name: name,
              lat: latitude,
              long: longitude), onSuccess: (data) {
        documentParentData = DocumentParentData(
          id: data.first.userId ?? "",
          permissions: Permissions(
            acceptMessage: AcceptMessage(
              public: data.first.chatPermission?.public ?? true,
              contact: data.first.chatPermission?.contact ?? true,
              marketing: data.first.chatPermission?.marketing ?? true,
            ),
            location: LocationPermissionRequest(
              notShared: data.first.locationPermission?.notShared ?? true,
              withPublic: data.first.locationPermission?.withPublic ?? true,
              withLinkedContact:
                  data.first.locationPermission?.withLinkedContact ?? true,
              whileUsingApp:
                  data.first.locationPermission?.whileUsingApp ?? true,
            ),
            visibility: VisibilityReq(
              picture: data.first.visibility?.picture ?? true,
              status: data.first.visibility?.status ?? true,
              post: data.first.visibility?.post ?? true,
              designation: data.first.visibility?.designation ?? true,
            ),
          ),
          profilePic: data.first.profilePic ?? "",
          fullName: data.first.fullName ?? "",
          userName: data.first.userName ?? "",
          isProfileComplete: data.first.isProfileComplete,
          email: data.first.email ?? "",
          mobile: data.first.mobile ?? "",
        );
        notifyListeners();
      });
    }
  }

  void changeSearch(String value) {
    if (value.isEmpty) {
      // searchUserData = null;
      documentParentData = null;
      if ((selectedSearchIndex == SearchMode.linkList.index &&
              linkedListSearchData.isNotEmpty) ||
          (selectedSearchIndex == SearchMode.contacts.index &&
              beemzSearchList.isNotEmpty)) {
        searchUser("");
      }

      notifyListeners();
    }
  }

  void showMobileEmailVerificationDialog() {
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
                    S.of(context).titleVerifyParentEmailOrMobile,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).descParentGuadianIdentity,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  if ((documentParentData?.email ?? "").isNotEmpty) ...[
                    const Gap(16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        getOtpForIdVerification(
                            change: ChangeData.parentEmailVerify);
                      },
                      child: Text(S.of(context).btnVerifyEmail),
                    ),
                  ],
                  if ((documentParentData?.mobile ?? "").isNotEmpty) ...[
                    const Gap(12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        getOtpForIdVerification(
                            change: ChangeData.parentMobileVerify);
                        //openChangeMobileEmail(change: ChangeData.verifyMobile, businessId: pref.businessData?.id);
                      },
                      child: Text(S.of(context).btnVerifyMobile),
                    ),
                  ],
                ],
              ),
            ),
          );
        });
  }

  void getOtpForIdVerification({required ChangeData change}) {
    var getIdOtpRequest = GetIdOtpRequest(username: getUserName(change));
    processData(
      _authRepository.getOtpForIdVerification(
        getIdOtpRequest: getIdOtpRequest,
      ),
      onSuccess: (data) {
        openChangeMobileEmail(
          change: change,
          verifyEmail: documentParentData?.email ?? "",
          verifyMobile: documentParentData?.mobile ?? "",
        );
      },
    );
  }

  Map<dynamic, dynamic> getUserName(ChangeData change) {
    if (change == ChangeData.parentMobileVerify) {
      return {
        UserNameType.mobile.index.toString(): documentParentData?.mobile ?? "",
      };
    } else {
      return {
        UserNameType.email.index.toString(): documentParentData?.email,
      };
    }
  }

  ///Phone Contacts

  Future getContacts() async {
    if ((pref.phoneContactData?.apiContactList ?? []).isNotEmpty &&
        (pref.phoneContactData?.phoneContactList ?? []).isNotEmpty) {
      successSyncContact(
        apiContactList: pref.phoneContactData?.apiContactList ?? [],
        phoneContactList: pref.phoneContactData?.phoneContactList
                .distinctBy((u) => u.mobile)
                .toList() ??
            [],
        emailList: pref.phoneContactData?.emailList
                .distinctBy((u) => u.email)
                .toList() ??
            [],
        duplicateContactList: getDuplicateContactList(
            pref.phoneContactData?.phoneContactList ?? []),
        duplicateEmailList:
            getDuplicateEmailList(pref.phoneContactData?.emailList ?? []),
      );
    } else {
      showSyncContactDialog();
    }
  }

  void getContactAndCallApi({bool showLoading = false}) async {
    //Log.debug("PhoneContactListLengthFromContact: ${pref.phoneContactData?.apiContactList.length}");
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];
    var checkPermission =
        await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      var contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: true, withThumbnail: true);

      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
        String? email;
        if (element.emails.isNotEmpty) {
          //Log.debug("GetEmail: ${element.emails.first.address}");
          email = element.emails.first.address;
          // , email: (email ?? "").isEmpty ? null : email)
          if (!(email.isNullOrEmpty)) {
            emailList.add(PostContact(
                name: element.displayName.isNullOrEmpty
                    ? email
                    : element.displayName,
                email: (email ?? "").isEmpty ? null : email));
          }
        }

        if (element.phones.isNotEmpty) {
          if (element.phones.first.number.isNotEmpty) {
            var number = element.phones.first.number;
            //Log.debug("CheckNumberInIos: ${element.displayName} $number");

            number = number.replaceAll(RegExp('[^0-9+]'), '');
            number = checkMobileNumber(number);

            //Log.debug("CheckNumberInIos: $number");

            if (!number.startsWith("+")) {
              number = "${details.dialCode ?? "+27"}$number";
            }

            //Log.debug("CheckNumberInIos: $number");

            // contactList.add(PostContact(mobile: number.replaceAll(" ", ""), name: element.displayName, email: (email ?? "").isEmpty ? null : email));
            contactList.add(PostContact(
                mobile: number.replaceAll(" ", ""),
                name: element.displayName.isNullOrEmpty
                    ? number.replaceAll(" ", "")
                    : element.displayName));
          }
        }
      }
      //Log.debug("EmailListLength: ${emailList.length}");
      //Log.debug("ContactListLength: ${contactList.length}");
      callSyncContactAPI(
          contactList: contactList,
          emailList: emailList,
          showLoading: showLoading);
      notifyListeners();
    }
  }

  void callSyncContactAPI(
      {required List<PostContact> contactList,
      required List<PostContact> emailList,
      bool showLoading = false}) {
    processData<List<SyncContactDataResponse>>(
        _linkListRepository.syncContacts(
          contactList: contactList.distinctBy((u) => u.mobile).toList(),
          emailList: emailList.distinctBy((u) => u.email).toList(),
        ),
        showLoading: showLoading, onSuccess: (data) {
      // pref.phoneContactData = PhoneContactData(apiContactList: data, phoneContactList: contactList.distinctBy((u) => u.mobile).toList());
      pref.phoneContactData = PhoneContactData(
          apiContactList: data,
          phoneContactList: contactList,
          emailList: emailList);
      successSyncContact(
        apiContactList: data.distinctBy((u) => u.userId).toList(),
        phoneContactList: contactList.distinctBy((u) => u.mobile).toList(),
        emailList: emailList.distinctBy((u) => u.email).toList(),
        duplicateContactList:
            getDuplicateContactList(List<PostContact>.from(contactList)),
        duplicateEmailList:
            getDuplicateEmailList(List<PostContact>.from(emailList)),
      );
    }, onFailure: (message) {
      notifyListeners();
    });
  }

  List<PostContact> getDuplicateContactList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    //Log.debug("DuplicateListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.mobile).toList().forEach((element) {
      duplicateList.remove(element);
    });

    //Log.debug("DuplicateListLength: ${duplicateList.length}");
    return duplicateList;
  }

  List<PostContact> getDuplicateEmailList(List<PostContact> list) {
    List<PostContact> duplicateList = List<PostContact>.from(list);

    //Log.debug("DuplicateEmailListLengthBefore: ${duplicateList.length}");
    duplicateList.distinctBy((u) => u.email).toList().forEach((element) {
      duplicateList.remove(element);
    });

    //Log.debug("DuplicateEmailListLength: ${duplicateList.length}");
    return duplicateList;
  }

  void successSyncContact({
    required List<SyncContactDataResponse> apiContactList,
    required List<PostContact> phoneContactList,
    required List<PostContact> emailList,
    required List<PostContact> duplicateContactList,
    required List<PostContact> duplicateEmailList,
  }) {
    beemzUserList.clear();

    //Log.debug("GetMobileSyncListLengthFromSuccess: ${apiContactList.length}");

    for (var element in phoneContactList) {
      var apiList = apiContactList
          .where((apiElement) => apiElement.mobile == element.mobile)
          .toList();
      if (apiList.isEmpty) {
        beemzUserList.add(SyncContactDataResponse(
            mobile: element.mobile ?? "",
            name: element.name ?? "",
            isInviteUser: true));
      } else {
        beemzUserList.add(apiList.first);
      }
    }

    for (var element in emailList) {
      var apiList = apiContactList
          .where((apiElement) => (apiElement.email == element.email))
          .toList();
      if (apiList.isEmpty) {
        var inviteIndex = beemzUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(SyncContactDataResponse(
              mobile: element.mobile ?? "",
              name: element.name ?? "",
              email: element.email ?? "",
              isInviteUser: true));
        }
      } else {
        var inviteIndex = beemzUserList
            .indexWhere((inviteElement) => inviteElement.name == element.name);
        if (inviteIndex != -1) {
          beemzUserList[inviteIndex].email = element.email ?? "";
        } else {
          beemzUserList.add(apiList.first);
        }
      }
    }

    beemzUserList = beemzUserList.distinctBy((u) => u.name).toList();

    List<SyncContactDataResponse> newBeemzUserList = [];

    if (duplicateContactList.isNotEmpty) {
      for (var duplicateElement in duplicateContactList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.mobile == beemzUserElement.mobile &&
              duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: duplicateElement.mobile ?? "",
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: beemzUserElement.email,
              permissions: beemzUserElement.permissions,
              isProfileComplete: beemzUserElement.isProfileComplete,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }

    if (duplicateEmailList.isNotEmpty) {
      for (var duplicateElement in duplicateEmailList) {
        for (var beemzUserElement in beemzUserList) {
          if ((duplicateElement.email == beemzUserElement.email &&
              duplicateElement.name != beemzUserElement.name)) {
            newBeemzUserList.add(SyncContactDataResponse(
              name: duplicateElement.name ?? "",
              mobile: beemzUserElement.mobile ?? "",
              userId: beemzUserElement.userId,
              image: beemzUserElement.image,
              isLinked: beemzUserElement.isLinked,
              isRegister: beemzUserElement.isRegister,
              isEmployee: beemzUserElement.isEmployee,
              email: duplicateElement.email ?? "",
              permissions: beemzUserElement.permissions,
              isProfileComplete: beemzUserElement.isProfileComplete,
              isInviteUser: beemzUserElement.isInviteUser,
            ));
          }
        }
      }
    }

    newBeemzUserList = newBeemzUserList.distinctBy((u) => u.name).toList();

    beemzUserList = List<SyncContactDataResponse>.from(beemzUserList)
      ..addAll(newBeemzUserList);

    beemzUserList
        .removeWhere((element) => element.mobile == pref.userData?.mobile);

    //Log.debug("BeemzUserList : ${beemzUserList.length}");

    beemzUserList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });

    beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    notifyListeners();

    if (addContactData != null) {
      //Log.debug("GetAddContactData: ${addContactData?.name}, ${addContactData?.mobile}");
      SyncContactDataResponse? getAddedContact;

      if (beemzUserList.isNotEmpty) {
        getAddedContact = beemzUserList.firstWhere((element) =>
            element.mobile == addContactData?.mobile &&
            element.name == addContactData?.name);
      }

      if (getAddedContact != null) {
        var index = beemzUserList
            .indexWhere((element) => getAddedContact?.userId == element.userId);
        if (index != -1) {
          selectedSearchIndex = SearchMode.contacts.index;
          searchMode = SearchMode.contacts.name;
          notifyListeners();
          setSelectedContactsData(beemzUserList[index]);
        }
      }

      //Log.debug("GetAddedContactData: ${getAddedContact?.toJson()}");
    }
  }

  showSyncContactDialog() {
    commonSnackBar(S.of(context).descLoadingContacts);
    getContactAndCallApi();

    notifyListeners();
  }

  void showContactListDialog(List<SyncContactDataResponse> beemzSearchList) {
    beemzSearchList.sort((a, b) {
      if (a.isInviteUser) {
        return 1;
      }
      return -1;
    });
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 26, horizontal: 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).tabPhoneContacts,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                    const Gap(12),
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (BuildContext context, int index) {
                          var contactUserData = beemzSearchList[index];
                          return ListTile(
                            horizontalTitleGap: 12,
                            onTap: () {
                              setSelectedContactsData(contactUserData);
                              Navigator.of(context).pop();
                            },
                            leading: AppImage.circleNetwork(
                              contactUserData.permissions?.visibility.picture ??
                                      true
                                  ? Singletons.I.environment.config.imageUrl +
                                      (contactUserData.image ?? "")
                                  : "",
                              size: 46,
                              fit: BoxFit.fill,
                              placeHolder: AppImages.userProfilePlaceHolder,
                            ),
                            title: Text(
                              contactUserData.name,
                              style: context.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  overflow: TextOverflow.ellipsis),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!(contactUserData.mobile)
                                    .isNullOrEmpty) ...[
                                  Text(
                                    contactUserData.mobile,
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: context
                                                .colorScheme.surfaceVariant,
                                            overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(2),
                                  Text(
                                    contactUserData.email,
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: context
                                                .colorScheme.surfaceVariant,
                                            overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.mobile).isNullOrEmpty &&
                                    !(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(12),
                                ],
                              ],
                            ),
                            trailing: contactUserData.isInviteUser
                                ? Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if ((contactUserData.email).isNotEmpty &&
                                          (contactUserData.mobile)
                                              .isNotEmpty) ...[
                                        InkWell(
                                          onTap: () {
                                            sendEmail(
                                                contactUserData.email ?? "",
                                                Singletons.I.pref.userData
                                                        ?.fullName ??
                                                    Singletons.I.pref.userData
                                                        ?.userName ??
                                                    "");
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                                color:
                                                    context.colorScheme.primary,
                                                border: Border.all(
                                                    color: context
                                                        .colorScheme.primary),
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Text(
                                              S.of(context).btnEmail,
                                              style: context
                                                  .textTheme.displayMedium
                                                  ?.copyWith(
                                                      color: context.colorScheme
                                                          .background,
                                                      fontSize: 12),
                                            ),
                                          ),
                                        ),
                                        const Gap(8),
                                        InkWell(
                                          onTap: () {
                                            sendSms(
                                                contactUserData.mobile,
                                                Singletons.I.pref.userData
                                                        ?.fullName ??
                                                    Singletons.I.pref.userData
                                                        ?.userName ??
                                                    "");
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                                color:
                                                    context.colorScheme.primary,
                                                border: Border.all(
                                                    color: context
                                                        .colorScheme.primary),
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Text(
                                              S.of(context).btnSms,
                                              style: context
                                                  .textTheme.displayMedium
                                                  ?.copyWith(
                                                      color: context.colorScheme
                                                          .background,
                                                      fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ] else ...[
                                        if ((contactUserData.email)
                                            .isNotEmpty) ...[
                                          InkWell(
                                            onTap: () {
                                              sendEmail(
                                                  contactUserData.email ?? "",
                                                  Singletons.I.pref.userData
                                                          ?.fullName ??
                                                      Singletons.I.pref.userData
                                                          ?.userName ??
                                                      "");
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4,
                                                      horizontal: 8),
                                              decoration: BoxDecoration(
                                                  color: context
                                                      .colorScheme.primary,
                                                  border: Border.all(
                                                      color: context
                                                          .colorScheme.primary),
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: Text(
                                                S.of(context).btnEmail,
                                                style: context
                                                    .textTheme.displayMedium
                                                    ?.copyWith(
                                                        color: context
                                                            .colorScheme
                                                            .background,
                                                        fontSize: 12),
                                              ),
                                            ),
                                          ),
                                        ] else if ((contactUserData.mobile)
                                            .isNotEmpty) ...[
                                          InkWell(
                                            onTap: () {
                                              sendSms(
                                                  contactUserData.mobile,
                                                  Singletons.I.pref.userData
                                                          ?.fullName ??
                                                      Singletons.I.pref.userData
                                                          ?.userName ??
                                                      "");
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4,
                                                      horizontal: 8),
                                              decoration: BoxDecoration(
                                                  color: context
                                                      .colorScheme.primary,
                                                  border: Border.all(
                                                      color: context
                                                          .colorScheme.primary),
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: Text(
                                                S.of(context).btnSms,
                                                style: context
                                                    .textTheme.displayMedium
                                                    ?.copyWith(
                                                        color: context
                                                            .colorScheme
                                                            .background,
                                                        fontSize: 12),
                                              ),
                                            ),
                                          ),
                                        ],
                                        const Gap(8),
                                        InkWell(
                                          onTap: () {
                                            inviteUser(Singletons.I.pref
                                                    .userData?.fullName ??
                                                Singletons.I.pref.userData
                                                    ?.userName ??
                                                "");
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                                color:
                                                    context.colorScheme.primary,
                                                border: Border.all(
                                                    color: context
                                                        .colorScheme.primary),
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Text(
                                              S.of(context).btnInvite,
                                              style: context
                                                  .textTheme.displayMedium
                                                  ?.copyWith(
                                                      color: context.colorScheme
                                                          .background,
                                                      fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(0),
                        itemCount: beemzSearchList.length,
                      ),
                    ),
                  ],
                )),
          );
        });
  }

  void searchPhoneContact(String value) {
    if (value.isNullOrEmpty) {
      beemzSearchList = List<SyncContactDataResponse>.from(beemzUserList);
    } else {
      beemzSearchList.clear();
      var list = beemzUserList
          .where((e) =>
              e.name.toLowerCase().contains(value.toLowerCase()) ||
              e.mobile.contains(value) ||
              e.email.contains(value))
          .toList();
      beemzSearchList = list;
    }
    notifyListeners();
    showContactListDialog(beemzSearchList);
  }

  void setSelectedContactsData(SyncContactDataResponse contactUserData) {
    documentParentData = DocumentParentData(
      userName: contactUserData.name,
      profilePic: contactUserData.image,
      isProfileComplete: contactUserData.isProfileComplete,
      mobile: contactUserData.mobile,
      fullName: contactUserData.name,
      id: contactUserData.userId,
    );
    notifyListeners();
  }

  void selectedAddContactCountry(Country value) {
    country = value;
    notifyListeners();
  }

  Future<void> addContact() async {
    var permission = await PermissionHelper.contact(context).checkPermission();
    if (permission) {
      if (formKey.currentState!.validate()) {
        var name = nameController.text.trim();
        var mobileNumber = "";
        if (mobileController.text.trim().isNotEmpty) {
          mobileNumber =
              "+${country.phoneCode}${checkMobileNumber(mobileController.text)}";
        }
        addContactData = AddContactData(
            name: name,
            mobile: mobileNumber,
            email: contactEmailController.text.trim().toString());
        await FlutterContacts.insertContact(
          Contact(
            displayName: name,
            name: Name(first: name),
            emails: [
              Email(contactEmailController.text.trim().toString()),
            ],
            phones: [
              Phone(
                mobileNumber,
              ),
            ],
          ),
        ).then((value) {
          //Log.debug("CheckAddedContact: ${value.toJson()}");
          getContactAndCallApi(showLoading: true);
          notifyListeners();
        });
      }
    }
  }

  void openContactUs() {
    Navigator.of(context).pushNamed(ContactUsView.routeName);
  }

  void uploadProfileImage(
      String selectImagePath, ImagePickerSelection imagePickerSelection) {
    commonSnackBar("uploading…please wait");

    processData<UploadFileResponse>(
      _authRepository.imageUpload(
          imagePath: selectImagePath,
          type: imagePickerSelection.name == ImagePickerSelection.Profile.name
              ? 2
              : 1),
      onSuccess: (data) {
        if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
          profileImageServerPath = data.imageName ?? "";
          pref.userData = pref.userData?.copyWith(profilePic: data.imageName);
          //  print('Data => $profileImageServerPath');
          notifyListeners();
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.User.name) {
          userImageImageServerPath = data.imageName ?? "";
          //      print('Data => $userImageImageServerPath');
        }
        eventBus.fire(AppConstants.updateMyProfile);

        commonSnackBar("upload complete");
      },
      onFailure: (exception) {
        if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
          profileImageServerPath = null;
          profileImagePath = null;
          //   print('Data => $profileImageServerPath');
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.User.name) {
          userImageImagePath = null;
          userImageImageServerPath = null;
          //     print('Data => $userImageImageServerPath');
        }
      },
    );
  }

  void setProfileAndBanner(
      {required int popupId, required PhotosVideoData photosVideoData}) {
    if (popupId == 1 || popupId == 2) {
      SetBannerAndProfileRequest setBannerAndProfileData =
          SetBannerAndProfileRequest(
              type: popupId == 1 ? 2 : 1,
              imageName: photosVideoData.image ?? "");
      processData(
          _userRepository.setBannerAndProfile(
              setBannerAndProfileRequest: setBannerAndProfileData),
          onSuccess: (data) {
        eventBus.fire(AppConstants.updateMyProfile);
        if (popupId == 2) {
          profileImageServerPath = photosVideoData.image ?? "";
          pref.userData =
              pref.userData?.copyWith(profilePic: photosVideoData.image ?? "");
        } else {
          userImageImagePath = photosVideoData.image ?? "";
          pref.userData =
              pref.userData?.copyWith(bannerImage: photosVideoData.image ?? "");
        }
        notifyListeners();
      });
    } else if (popupId == 3) {
      if ((photosVideoData.image ?? "").isNotEmpty) {
        removeImage(photosVideoData.image ?? "", isImage: 1);
      } else {
        removeImage(photosVideoData.video ?? "", isImage: 2);
      }
    } else if (popupId == 4) {
      if ((photosVideoData.image ?? "").isNotEmpty) {
        getPhotosPermission(
          selectedPhoto: photosVideoData.image ?? "",
          imagePickerSelection: ImagePickerSelection.MultipleImage,
          isFromEdit: true,
          isImage: 1,
          type: 2,
          photosVideoData: photosVideoData,
        );
      } else {
        getPhotosPermission(
          selectedPhoto: photosVideoData.video ?? "",
          imagePickerSelection: ImagePickerSelection.MultipleImage,
          videoData: VideoResponse(
              video: photosVideoData.video ?? "",
              thumbnail: photosVideoData.thumb ?? ""),
          isFromEdit: true,
          isImage: 2,
          type: 2,
          photosVideoData: photosVideoData,
        );
      }
    }
  }

  void getPhotosPermission({
    String selectedPhoto = "",
    VideoResponse? videoData,
    PhotosVideoData? photosVideoData,
    required ImagePickerSelection imagePickerSelection,
    bool isFromEdit = false,
    required int isImage,
    required int type,
  }) {
    Navigator.of(context)
        .pushNamed(PhotosPermissionView.routeName,
            arguments: PhotosArguments(
              filePath: isFromEdit ? "" : selectedPhoto,
              photosVideoData: photosVideoData,
              videoData: isImage == 2 ? videoData : null,
            ))
        .then((value) {
      //Log.debug("SelectedValue: $value");
      if (value != null) {
        if (value != true) {
          var selectedPermissionData = value as PhotoPermissionData;
          if (isFromEdit) {
            updateImage(selectedPhoto,
                photosPermission: selectedPermissionData.id, isImage: isImage);
          } else {
            if (isImage == 1) {
              uploadImage(
                  selectImagePath: selectedPhoto,
                  imagePickerSelection: imagePickerSelection,
                  photosPermission: selectedPermissionData.id,
                  isImage: isImage);
            } else {
              uploadImage(
                selectImagePath: videoData?.video ?? "",
                imagePickerSelection: imagePickerSelection,
                photosPermission: selectedPermissionData.id,
                isImage: isImage,
                videoData: videoData,
              );
            }
          }
        }
      }
    });
  }

  void updateImage(String selectImagePath,
      {int photosPermission = -2, required int isImage}) {
    processData<dynamic>(
      _authRepository.updateUserPhotos(
          photosPermission: photosPermission,
          imagePath: selectImagePath,
          isImage: isImage),
      onSuccess: (data) {
        if (isImage == 1) {
          var index =
              media.indexWhere((element) => element.image == selectImagePath);
          if (index != -1) {
            media[index].permission = photosPermission;
          }
        } else {
          var index =
              media.indexWhere((element) => element.video == selectImagePath);
          if (index != -1) {
            media[index].permission = photosPermission;
          }
        }
        pref.userData = pref.userData?.copyWith(photos: media);
        eventBus.fire(AppConstants.updateMyProfile);
        notifyListeners();
      },
    );
  }

  Future pickImageVideo() async {
    image_picker.ImageSource? result =
        await ImagePickerDialog.show(context: context, forMedia: true);

    if (result != null) {
      if (result == image_picker.ImageSource.camera) {
        CameraSource? source = await openMediaDialog();
        if (source != null) {
          File? result;
          switch (source) {
            case CameraSource.photo:
              result = await ImagePicker(
                      imageSource: image_picker.ImageSource.camera)
                  .pickImage(context, isShowDialog: true);
              break;
            case CameraSource.video:
              result = await ImagePicker(
                      imageSource: image_picker.ImageSource.camera)
                  .pickVideo(context, isShowDialog: true);
              break;
          }

          if (result != null) {
            handleLoader(true);
            commonSnackBar("uploading…please wait");
            setMedia(FilePickerResult([
              PlatformFile(
                  path: result.path,
                  name: path.basename(result.path),
                  size: File(result.path).readAsBytesSync().lengthInBytes)
            ])).then((value) {
              handleLoader(false);
              commonSnackBar("upload complete");
              media = value;
              notifyListeners();
            });
          }
        }
      } else {
        handleLoader(true);
        FilePickerResult? result =
            await ImagePicker(imageSource: image_picker.ImageSource.gallery)
                .pickImageVideo(context, isShowDialog: false);
        handleLoader(false);
        //Log.debug("GetSelectedResult: ${result?.paths}");
        if (result != null) {
          handleLoader(true);
          setMedia(result).then((value) {
            handleLoader(false);
            media = value;
            notifyListeners();
          });
        }
      }
    }
  }

  Future<List<PhotosVideoData>> setMedia(FilePickerResult result) async {
    List<PhotosVideoData> mediaClass = media;
    var path = result.paths.first ?? "";
    var extensionName = path.split(".").last.toLowerCase();
    //Log.debug("path = $path");
    if (extensionName == "png" ||
        extensionName == "jpeg" ||
        extensionName == "jpg") {
      /// Get photos permission
      getPhotosPermission(
          selectedPhoto: path,
          imagePickerSelection: ImagePickerSelection.MultipleImage,
          type: 2,
          isImage: 1);
    } else if (extensionName == "mpg" ||
        extensionName == "m4v" ||
        extensionName == "mkv" ||
        extensionName == "webm" ||
        extensionName == "mov" ||
        extensionName == "avi" ||
        extensionName == "mp4") {
      if (isFileLarge(path ?? "",
          maxMb: (pref.limitationData?.event?.video ?? "5").toInt())) {
        commonSnackBar(
            "event video size should be up to ${pref.limitationData?.event?.video} mb");
      } else {
        commonSnackBar("please wait...compressing video");

        handleLoader(true);
        MediaInfo? mediaInfo = await VideoCompressV2.compressVideo(
          path,
          quality: VideoQuality.Res1280x720Quality,
          deleteOrigin: false,
          includeAudio: true,
        );
        //Log.debug("GetVideoMediaInfo: ${mediaInfo?.file}");

        final fileName = await VideoThumbnail.thumbnailFile(
          video: mediaInfo!.path!,
          thumbnailPath: Platform.isIOS
              ? (await path_provider.getApplicationDocumentsDirectory()).path
              : (await path_provider.getExternalStorageDirectory())!.path,
          imageFormat: ImageFormat.JPEG,
          maxHeight: 64,
          quality: 100,
        );
        commonSnackBar("compress completed");

        /// Get photos permission
        getPhotosPermission(
            videoData: VideoResponse(
                video: mediaInfo.file?.path ?? "", thumbnail: fileName ?? ""),
            imagePickerSelection: ImagePickerSelection.MultipleImage,
            type: 2,
            isImage: 2);
        // }
      }
    }

    return mediaClass;
  }

  Future<CameraSource?> openMediaDialog() async {
    final theme = Theme.of(context);
    final dialogTheme = theme.dialogTheme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return showDialog<CameraSource>(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.hardEdge,
          backgroundColor: AppColor.white,
          elevation: 8,
          insetPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 8),
            constraints:
                const BoxConstraints(maxHeight: AdaptiveBreakpoints.small),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(S.current.labelSelectCameraSource,
                    style: dialogTheme.titleTextStyle,
                    textAlign: TextAlign.center),
                const Gap(16),
                ListTile(
                  onTap: () => Navigator.of(context).pop(CameraSource.video),
                  title: Text(S.current.video),
                  leading:
                      Icon(Icons.videocam, color: colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                ListTile(
                  onTap: () => Navigator.of(context).pop(CameraSource.photo),
                  title: Text(S.current.photo),
                  leading: Icon(Icons.photo, color: colorScheme.onBackground),
                  horizontalTitleGap: 0,
                ),
                InkWell(
                  onTap: Navigator.of(context).pop,
                  splashColor: context.colorScheme.error.withOpacity(0.1),
                  highlightColor: context.colorScheme.error.withOpacity(0.05),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      S.of(context).btnCancel,
                      style: textTheme.labelLarge
                          ?.copyWith(color: colorScheme.error),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AddressControllerModel {
  final TextEditingController controller;

  const AddressControllerModel({
    required this.controller,
  });
}

class _MediaOptionChooser extends StatelessWidget {
  final bool hasRemoveOption;
  final VoidCallback? onRemove;

  const _MediaOptionChooser(
      {Key? key, this.hasRemoveOption = false, this.onRemove})
      : super(key: key);

  static Future<MediaType?> show({
    required BuildContext context,
    bool hasRemoveOption = false,
    VoidCallback? onRemove,
  }) {
    return showDialog<MediaType>(
      context: context,
      builder: (context) => _MediaOptionChooser(
          hasRemoveOption: hasRemoveOption, onRemove: onRemove),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dialogTheme = theme.dialogTheme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Dialog(
      clipBehavior: Clip.hardEdge,
      backgroundColor: AppColor.white,
      elevation: 8,
      insetPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 8),
        constraints: const BoxConstraints(maxHeight: AdaptiveBreakpoints.small),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(S.of(context).titileSelectMediaType,
                style: dialogTheme.titleTextStyle, textAlign: TextAlign.center),
            const Gap(16),
            ListTile(
              onTap: () => Navigator.of(context).pop(MediaType.Image),
              title: Text(S.current.image),
              horizontalTitleGap: 0,
            ),
            ListTile(
              onTap: () => Navigator.of(context).pop(MediaType.Video),
              title: Text(S.current.video),
              horizontalTitleGap: 0,
            ),
            InkWell(
              onTap: Navigator.of(context).pop,
              splashColor: context.colorScheme.error.withOpacity(0.1),
              highlightColor: context.colorScheme.error.withOpacity(0.05),
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  S.of(context).btnCancel,
                  style: textTheme.labelLarge?.copyWith(color: colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
