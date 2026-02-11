import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/individual_signup/change_mobile_email/change_mobile_email_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/individual_signup/personal_profile_complete/photos_permission_view.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:resources/resources.dart';
import 'package:video_compress_v2/video_compress_v2.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../event_ui/create_event/create_event_view.dart';

class BusinessProfileProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  String? profileImagePath;
  String? profileImageServerPath;
  String? coverImageServerPath;

  bool letChangeName = false;
  bool letChangeEmail = false;
  bool letChangeMobile = false;
  bool isTempClose = false;
  bool isSchedule24Hours = false;
  String selectedSchedule = "";

  Addresses? selectedAddress;
  TextEditingController businessNameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController primaryMobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController openTimeController = TextEditingController();
  TextEditingController closeTimeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController businessLocationName = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController secondaryMobileController = TextEditingController();
  TextEditingController alternativeMobileController = TextEditingController();

  final GlobalKey<FormState> businessProfile = GlobalKey();

  Country personalNumber =
      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  Country secondaryProfileNumber =
      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
  Country alternativeNumber =
      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

  String address = '';
  Placemark placeAddress = Placemark();
  List<Placemark> placeMarksAddress = [];
  List<BusinessAddress> addressList = [];
  BusinessAddress? primaryAddress;

  BusinessData? selectBusinessData;
  CategoryName? selectedCategory;

  List<MainCategory> addMoreList = [];
  List<StatusData> statusList = [];
  bool changeCategory = true;

  // String selectedStatusData = "";
  String newBusinessId = "";
  List<String> userStatusList = [];
  List<BusinessWorkingHours> businessHoursList = [];

  TimeOfDay? startTime;
  TimeOfDay? endTime;
  TimeOfDay? openTime;
  TimeOfDay? closeTime;
  String startUtcTimeText = '';
  String endUtcTimeText = '';
  String openUtcTimeText = '';
  String closeUtcTimeText = '';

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

  BusinessProfileProvider(super.context, this.selectBusinessData) {
    /*statusList = const [
      StatusData(id: 1, statusName: "open"),
      StatusData(id: 2, statusName: "close"),
      StatusData(id: 3, statusName: "custom"),
    ];*/

    //Log.debug("selectBusinessData ::${jsonEncode(selectBusinessData?.workHours)}");
    // Log.debug("selectBusinessData ::${jsonEncode(selectBusinessData?.openCloseBusiness)}");

    startTime = TimeOfDay.now();
    endTime = TimeOfDay.now();
    openTime = TimeOfDay.now();
    closeTime = TimeOfDay.now();
    if (selectBusinessData == null) {
      if ((pref.businessListData?.businessListModel.length ?? 0) > 1) {
        getBusinessProfile(
            businessId: pref.businessListData?.businessListModel[1].id ?? "");
      }
      // print("make new business");
    } else {
      setProfileData();
      getBusinessAddress();
    }
  }

  void getAllCategoryList() {
    // if (changeCategory) {
    if (addMoreList.isNotEmpty) {
      print("i am in get all category list if condition ");
      openCategory();
    } else {
      print(
          "i am in get all category listelseeee ee  e ejbhjdbehjbdfehjb condition ");
      processData<List<MainCategory>>(
        _authRepository.getAllCategoryList(),
        onSuccess: (data) {
          //  inspect("categoryyyyyyyyyyyyyy: ${data}");
          addMoreList = data;
          openCategory();
        },
      );
    }
    // }
  }

  void setProfileData() {
    changeCategory = false;
    selectedCategory = selectBusinessData?.businessCategory;
    profileImageServerPath = selectBusinessData?.image.toString();
    businessNameController.text = selectBusinessData?.name.toString() ?? "";
    designationController.text =
        selectBusinessData?.designation.toString() ?? "";
    coverImageServerPath = selectBusinessData?.bannerImage;
    isTempClose = selectBusinessData?.isTempClose == 1;
    media = selectBusinessData?.photos ?? [];
    businessHoursList = List<BusinessWorkingHours>.from(
        selectBusinessData?.workingBusinessDays ?? []);
    if (businessHoursList.isNotEmpty) {
      var alwaysIndex = businessHoursList.indexWhere((element) =>
          element.isAlwaysOpen == 1 && (element.openUtcTime ?? "").isEmpty);
      setAlwaysOpenData(isAlways: alwaysIndex != -1);
    }

    //Log.debug("CheckBusinessInfo: ${selectBusinessData?.toJson()}");
    if (selectBusinessData?.address?.mobile != null) {
      var personal =
          getPhoneAndCode(selectBusinessData?.address?.mobile.toString() ?? "");
      if (personal != null) {
        personalNumber =
            CountryPickerUtils.getCountryByPhoneCode(personal.countryCode);
        primaryMobileController.text = personal.phoneNumber;
      }
    }
    var secondary = getPhoneAndCode(
        selectBusinessData?.optionalMobile?.secondary.toString() ?? "");
    if (secondary != null) {
      secondaryProfileNumber =
          CountryPickerUtils.getCountryByPhoneCode(secondary.countryCode);
      secondaryMobileController.text = secondary.phoneNumber;
    }
    var alternative = getPhoneAndCode(
        selectBusinessData?.optionalMobile?.alternative.toString() ?? "");
    if (alternative != null) {
      alternativeNumber =
          CountryPickerUtils.getCountryByPhoneCode(alternative.countryCode);
      alternativeMobileController.text = alternative.phoneNumber;
    }
    profileImagePath = selectBusinessData?.image;
    addressController.text = selectBusinessData?.address?.physicalAddress ?? "";
    businessLocationName.text =
        selectBusinessData?.address?.businessLocationName ?? "";
    if (selectBusinessData?.address?.email != null) {
      emailController.text =
          selectBusinessData?.address?.email.toString() ?? "";
    }
    bioController.text = selectBusinessData?.bio.toString() ?? "";

    /*if ((selectBusinessData?.businessStatus.toString() ?? "") != "open" && (selectBusinessData?.businessStatus.toString() ?? "") != "close") {
      selectedStatusData = "custom";
      statusController.text = selectBusinessData?.businessStatus.toString() ?? "";
    } else {
      selectedStatusData = (selectBusinessData?.businessStatus.toString() ?? "");
    }*/

    statusController.text = selectBusinessData?.businessStatus.toString() ?? "";

    letChangeName = businessNameController.text.trim().isNotEmpty;
    letChangeEmail = emailController.text.trim().isNotEmpty &&
        pref.businessData?.isEmailVerified == 1;
    letChangeMobile = primaryMobileController.text.trim().isNotEmpty &&
        pref.businessData?.isMobileVerified == 1;

    if (selectBusinessData?.workHours != null) {
      if (selectBusinessData?.workHours?.startTime != null &&
          selectBusinessData?.workHours?.endTime != null) {
        startTime = TimeOfDay(
            hour: DateTime.parse(selectBusinessData?.workHours?.startTime ?? "")
                .toLocal()
                .hour,
            minute:
                DateTime.parse(selectBusinessData?.workHours?.startTime ?? "")
                    .minute);

        endTime = TimeOfDay(
            hour: DateTime.parse(selectBusinessData?.workHours?.endTime ?? "")
                .toLocal()
                .hour,
            minute: DateTime.parse(selectBusinessData?.workHours?.endTime ?? "")
                .minute);

        DateTime startDate =
            DateTime.parse(selectBusinessData?.workHours?.startTime ?? "")
                .toLocal();

        var startFormat =
            DateFormat("hh:mm a"); // you can change the format here
        // Log.debug("start Time ${startFormat.format(startDate)}");
        startTimeController.text = startFormat.format(startDate);
        // startUtcTimeText = startFormat.format(startUtcDate);
        startUtcTimeText = selectBusinessData?.workHours?.startTime ?? "";

        DateTime endDate =
            DateTime.parse(selectBusinessData?.workHours?.endTime ?? "")
                .toLocal();
        var endFormat = DateFormat("hh:mm a"); // you can change the format here
        //  Log.debug("end Time ${endFormat.format(endDate)}");
        endTimeController.text = endFormat.format(endDate);
        // endUtcTimeText = startFormat.format(endUtcDate);
        endUtcTimeText = selectBusinessData?.workHours?.endTime ?? "";
      }
    }

    //open close business hours

    if (selectBusinessData?.openCloseBusiness != null) {
      if (selectBusinessData?.openCloseBusiness?.openTime != null &&
          selectBusinessData?.openCloseBusiness?.closeTime != null) {
        openTime = TimeOfDay(
            hour: DateTime.parse(
                    selectBusinessData?.openCloseBusiness?.openTime ?? "")
                .toLocal()
                .hour,
            minute: DateTime.parse(
                    selectBusinessData?.openCloseBusiness?.openTime ?? "")
                .minute);

        closeTime = TimeOfDay(
            hour: DateTime.parse(
                    selectBusinessData?.openCloseBusiness?.closeTime ?? "")
                .toLocal()
                .hour,
            minute: DateTime.parse(
                    selectBusinessData?.openCloseBusiness?.closeTime ?? "")
                .minute);

        DateTime startDate = DateTime.parse(
                selectBusinessData?.openCloseBusiness?.openTime ?? "")
            .toLocal();
        var startFormat =
            DateFormat("hh:mm a"); // you can change the format here
        //  Log.debug("start Time ${startFormat.format(startDate)}");
        openTimeController.text = startFormat.format(startDate);
        // startUtcTimeText = startFormat.format(startUtcDate);
        openUtcTimeText = selectBusinessData?.openCloseBusiness?.openTime ?? "";

        DateTime endDate = DateTime.parse(
                selectBusinessData?.openCloseBusiness?.closeTime ?? "")
            .toLocal();
        var endFormat = DateFormat("hh:mm a"); // you can change the format here
        //   Log.debug("end Time ${endFormat.format(endDate)}");
        closeTimeController.text = endFormat.format(endDate);
        // endUtcTimeText = startFormat.format(endUtcDate);
        closeUtcTimeText =
            selectBusinessData?.openCloseBusiness?.closeTime ?? "";
      }
    }

    notifyListeners();
  }

  Future<void> getImage(ImagePickerSelection imagePickerSelection) async {
    if (imagePickerSelection.name == ImagePickerSelection.MultipleImage.name) {
      pickImageVideo();
    } else {
      final pickedFile = await ImagePicker().pickImage(context);
      if (pickedFile != null) {
        if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
          if (selectBusinessData == null) {
            uploadImage(pickedFile.path);
          } else {
            //    Log.success("info :::");
            uploadImageForProfileOrPhotos(
                selectImagePath: pickedFile.path, type: 1);
          }
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.CoverImage.name) {
          uploadImageForProfileOrPhotos(
              selectImagePath: pickedFile.path, type: 3);
        } else if (imagePickerSelection.name ==
            ImagePickerSelection.MultipleImage.name) {
          // uploadImageForProfileOrPhotos(pickedFile.path, 2);
          getPhotosPermission(
              selectedPhoto: pickedFile.path, type: 2, isImage: 1);
        }
        notifyListeners();
      }
    }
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
              /*if (result != null) {
                handleLoader(true);
                setMedia(result).then((value) {
                  handleLoader(false);
                  media = value;
                  notifyListeners();
                });
              }*/
              break;
            case CameraSource.video:
              result = await ImagePicker(
                      imageSource: image_picker.ImageSource.camera)
                  .pickVideo(context);
              /*if (result != null) {
                handleLoader(true);
                setMedia(result).then((value) {
                  handleLoader(false);
                  media = value;
                  notifyListeners();
                });
              }*/
              break;
          }
        }
      } else {
        handleLoader(true);
        FilePickerResult? result =
            await ImagePicker(imageSource: image_picker.ImageSource.gallery)
                .pickImageVideo(context, isShowDialog: false);
        handleLoader(false);
        //  Log.debug("GetSelectedResult: ${result?.paths}");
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
    var extensionName = path.split(".").last;
    //Log.debug("path = $path");
    if (extensionName == "png" ||
        extensionName == "jpeg" ||
        extensionName == "jpg") {
      /// Get photos permission
      getPhotosPermission(selectedPhoto: path, type: 2, isImage: 1);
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
        // Log.debug("GetVideoMediaInfo: ${mediaInfo?.file}");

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

  void getPhotosPermission({
    String selectedPhoto = "",
    VideoResponse? videoData,
    PhotosVideoData? photosVideoData,
    required int type,
    required int isImage,
    bool isFromEdit = false,
  }) {
    Navigator.of(context)
        .pushNamed(PhotosPermissionView.routeName,
            arguments: PhotosArguments(
              filePath: isFromEdit ? "" : selectedPhoto,
              photosVideoData: photosVideoData,
              videoData: isImage == 2 ? videoData : null,
              isBusiness: true,
            ))
        .then((value) {
      //  Log.debug("SelectedValue: $value");
      if (value != null) {
        if (value != true) {
          var selectedPermissionData = value as PhotoPermissionData;
          if (isFromEdit) {
            updateBusinessImagePermission(
              selectedPhoto,
              photosPermission: selectedPermissionData.id,
              isImage: isImage,
            );
          } else {
            if (isImage == 1) {
              uploadImageForProfileOrPhotos(
                selectImagePath: selectedPhoto,
                type: type,
                photosPermission: selectedPermissionData.id,
                isImage: isImage,
              );
            } else {
              uploadImageForProfileOrPhotos(
                selectImagePath: videoData?.video ?? "",
                videoData: videoData,
                type: type,
                photosPermission: selectedPermissionData.id,
                isImage: isImage,
              );
            }
          }
        }
      }
    });
  }

  void updateBusinessImagePermission(String selectedPhoto,
      {required int photosPermission, required int isImage}) {
    commonSnackBar("uploading…please wait");
    processData<dynamic>(
      _authRepository.updateBusinessPhotos(
          photosPermission: photosPermission,
          imagePath: selectedPhoto,
          isImage: isImage),
      onSuccess: (data) {
        if (isImage == 1) {
          var index =
              media.indexWhere((element) => element.image == selectedPhoto);
          if (index != -1) {
            media[index].permission = photosPermission;
          }
        } else {
          var index =
              media.indexWhere((element) => element.video == selectedPhoto);
          if (index != -1) {
            media[index].permission = photosPermission;
          }
        }
        pref.businessData = pref.businessData?.copyWith(photos: media);
        eventBus.fire(AppConstants.updateMyBusinessProfile,
            selectBusinessData!.id.toString());
        notifyListeners();
        commonSnackBar("upload complete");
      },
    );
  }

  void openCategory() {
    print("i am in open category function");
    Navigator.of(context)
        .push(
      MaterialPageRoute(
        builder: (context) => AddMore.builder(
            context,
            addMoreList
                .where((element) => element.child?.isNotEmpty == true)
                .toList(),
            selectedCategory),
        fullscreenDialog: true,
      ),
    )
        .then((value) {
      debugPrint('value----------------->>>> ${value}');
      if (value != null && value is CategoryName) {
        debugPrint('value--------1111--------->>>> ${value.name}');

        selectedCategory = value;
        debugPrint(
            'selectedCategory----------------->>>> ${selectedCategory!.name}');
        notifyListeners();
      }
    });
  }

  void uploadImage(String selectImagePath) {
    commonSnackBar("uploading…please wait");

    processData<ImageResponse>(
      _authRepository.uploadImageForBusiness(imagePath: selectImagePath),
      onSuccess: (data) {
        // Log.debug("uploadImageForBusiness :::${data.image}");

        profileImagePath = data.image;
        profileImageServerPath = data.image;
        notifyListeners();
        commonSnackBar("upload complete");
      },
      onFailure: (exception) {
        profileImageServerPath = null;
        profileImagePath = null;
        notifyListeners();
      },
    );
  }

  void uploadImageForProfileOrPhotos({
    required String selectImagePath,
    VideoResponse? videoData,
    required int type,
    int photosPermission = -2,
    int isImage = 0,
  }) {
    /// TYPE: 1 - Profile, 2 - Photos, 3 - Banner Image
    commonSnackBar("uploading…please wait");

    processData<PhotosVideoData>(
      _authRepository.uploadProfileOrPhotosForBusiness(
        imagePath: selectImagePath,
        businessId: pref.userData?.businessId ?? "",
        type: type,
        photosPermission: photosPermission,
        isImage: isImage,
      ),
      onSuccess: (data) {
        // Log.debug("Business Profile upload :${data.image}");
        eventBus.fire(AppConstants.updateMyBusinessProfile,
            selectBusinessData!.id.toString());
        if (type == 3) {
          coverImageServerPath = data.image ?? "";
          pref.businessData =
              pref.businessData?.copyWith(bannerImage: data.image);
          notifyListeners();
        } else if (type == 2) {
          if (isImage == 1) {
            media.add(PhotosVideoData(
                image: data.image ?? "", permission: photosPermission));
          } else {
            media.add(PhotosVideoData(
                video: data.videoData?.video ?? "",
                thumb: data.videoData?.thumbnail ?? "",
                permission: photosPermission));
          }
          pref.businessData = pref.businessData?.copyWith(photos: media);
        } else if (type == 1) {
          profileImageServerPath = data.image;
          profileImagePath = data.image;
          pref.businessData =
              pref.businessData?.copyWith(profilePic: profileImageServerPath);
        }
        notifyListeners();
        commonSnackBar("upload complete");
      },
    );
  }

  void setProfileAndBanner({
    required int popupId,
    required PhotosVideoData photosVideoData,
  }) {
    if (popupId == 1 || popupId == 2) {
      SetBannerAndProfileRequest setBannerAndProfileData =
          SetBannerAndProfileRequest(
              type: popupId == 1 ? 2 : 1,
              imageName: photosVideoData.image ?? "");

      /// Set as TYPE: 1 - Profile Pic, 2 - cover Pic
      processData(
          _authRepository.setBannerAndProfileForBusiness(
              setBannerAndProfileRequest: setBannerAndProfileData),
          onSuccess: (data) {
        eventBus.fire(AppConstants.updateMyBusinessProfile,
            selectBusinessData!.id.toString());
        if (popupId == 2) {
          profileImageServerPath = photosVideoData.image ?? "";
          pref.businessData =
              pref.businessData?.copyWith(profilePic: profileImageServerPath);
        } else {
          coverImageServerPath = photosVideoData.image ?? "";
          pref.businessData = pref.businessData
              ?.copyWith(bannerImage: photosVideoData.image ?? "");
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
          type: 2,
          isFromEdit: true,
          isImage: 1,
          photosVideoData: photosVideoData,
        );
      } else {
        getPhotosPermission(
          selectedPhoto: photosVideoData.video ?? "",
          videoData: VideoResponse(
              video: photosVideoData.video ?? "",
              thumbnail: photosVideoData.thumb ?? ""),
          type: 2,
          isFromEdit: true,
          isImage: 2,
          photosVideoData: photosVideoData,
        );
      }
    }
  }

  Future<void> removeImage(String selectImagePath,
      {required int isImage}) async {
    processData<dynamic>(
        _authRepository.removeBusinessPhotos(
            imageName: selectImagePath, isImage: isImage), onSuccess: (data) {
      eventBus.fire(AppConstants.updateMyBusinessProfile,
          selectBusinessData!.id.toString());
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
      pref.businessData = pref.businessData?.copyWith(photos: media);
      //   Log.debug('data is ${pref.userData?.photos}');
      //  Log.debug('data is ${media}');
      notifyListeners();
    });
  }

  void saveData() {
    var primaryMobile = checkMobileNumber(primaryMobileController.text.trim());
    var alternativeMobile =
        checkMobileNumber(alternativeMobileController.text.trim());
    var secondaryMobile =
        checkMobileNumber(secondaryMobileController.text.trim());

    //Log.debug("BusinessMobile: ${selectBusinessData?.address?.mobile}");

    /*final RegExp regexp = RegExp(r'^0+(?=.)');

    if (primaryMobile.startsWith("0")) {
      primaryMobile = primaryMobile.replaceAll(regexp, '');
    }

    if (alternativeMobile.startsWith("0")) {
      alternativeMobile = alternativeMobile.replaceAll(regexp, '');
    }

    if (secondaryMobile.startsWith("0")) {
      secondaryMobile = secondaryMobile.replaceAll(regexp, '');
    }*/

    if (selectBusinessData == null) {
      if (businessProfile.currentState?.validate() == true) {
        if (selectedCategory == null) {
          commonSnackBar(S.of(context).pleaseSelectCategory);

          return;
        } else if (selectedAddress == null) {
          commonSnackBar(S.of(context).pleaseSelectLocationOnMap);

          return;
        } else if (primaryMobileController.text.trim().isEmpty &&
            emailController.text.trim().isEmpty) {
          commonSnackBar(S.of(context).pleaseEnterMobileNumberOrEmailAddress);

          return;
        }
        newCreateBusiness(primaryMobile, alternativeMobile, secondaryMobile);
      }
    } else {
      if (businessProfile.currentState?.validate() == true) {
        //    print(
        //      "${addressController.text.trim().toString()} --> ${selectBusinessData?.address?.physicalAddress.toString()}");
        if (addressController.text.trim().toString() !=
            selectBusinessData?.address?.physicalAddress.toString()) {
          if (selectedAddress == null) {
            commonSnackBar(S.of(context).pleaseSelectLocationOnMap);

            return;
          }
        }

        updateBusiness(primaryMobile, alternativeMobile, secondaryMobile);
      }
    }
  }

  showCompleteProfileDialog() {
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
                    S.of(context).titleTrustLevel,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(18),
                  Text(
                    S.of(context).requiredMinimum4TrustLevelForCreateBusiness,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(18),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(S.of(context).btnOkay),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }

  void updateBusiness(
      String primaryMobile, String alternativeMobile, String secondaryMobile) {
    var data = SaveOrCreateBusiness(
      name: businessNameController.text.trim().toString(),
      bio: bioController.text.trim().toString(),
      designation: designationController.text.trim().toString(),
      workHours: WorkHour(
        startTime: startUtcTimeText.isNotEmpty
            ? startUtcTimeText
            : startTimeController.text.trim(),
        endTime: endUtcTimeText.isNotEmpty
            ? endUtcTimeText
            : endTimeController.text.trim(),
      ),
      address: Address(
        physicalAddress: addressController.text.trim().toString(),
        businessLocationName: businessLocationName.text.trim().toString(),
        latitude: selectedAddress?.latitude ??
            selectBusinessData?.address?.location?.coordinates[1] ??
            0.0,
        longitude: selectedAddress?.longitude ??
            selectBusinessData?.address?.location?.coordinates[0] ??
            0.0,
      ),
      /*email: emailController.text.trim().isEmpty
          ? null
          : selectBusinessData?.address?.email == null
              ? emailController.text.trim().toString()
              : null,*/
      email: emailController.text.trim().isEmpty
          ? null
          : emailController.text.trim().toString(),
      /*mobile: primaryMobile.isEmpty
          ? null
          : selectBusinessData?.address?.mobile == null
              ? "+${personalNumber.phoneCode}$primaryMobile"
              : null,*/
      mobile: primaryMobile.isEmpty
          ? null
          : "+${personalNumber.phoneCode}$primaryMobile",
      image: profileImagePath,
      isTempClose: isTempClose ? 1 : 0,
      businessStatus: statusController.text.trim().toString(),
      alternative: alternativeMobileController.text.trim().isNullOrEmpty
          ? null
          : "+${alternativeNumber.phoneCode}$alternativeMobile",
      secondary: secondaryMobileController.text.trim().isNullOrEmpty
          ? null
          : "+${secondaryProfileNumber.phoneCode}$secondaryMobile",
      categoryId: selectedCategory?.id,
      workingBusinessDays: businessHoursList,
      // /*openCloseBusiness: OpenCloseBusiness(
      //     openTime: openUtcTimeText.isNotEmpty ? openUtcTimeText : openTimeController.text,
      //     closeTime: closeUtcTimeText.isNotEmpty ? closeUtcTimeText : closeTimeController.text),*/
    );
    // Log.debug("data ::>${jsonEncode(data)}");
    processData<dynamic>(
        _authRepository.updateBusiness(data, selectBusinessData!.id.toString()),
        onSuccess: (successData) {
      commonSnackBar(selectBusinessData == null
          ? S.of(context).businessCreatedSuccessfully
          : S.of(context).businessUpdatedSuccessfully);

      List<BusinessListModel> businessList = [];
      businessList.addAll(pref.businessListData?.businessListModel ?? []);

      var businessData = businessList
          .firstWhere((element) => element.id == selectBusinessData!.id);
      var updateIndex = businessList
          .indexWhere((element) => element.id == selectBusinessData!.id);

      businessData.name = data.name ?? "";
      businessData.image = profileImagePath ?? "";

      businessList[updateIndex] = businessData;
      var businessListData = BusinessListData(businessListModel: businessList);
      pref.businessListData = businessListData;
      eventBus.fire(AppConstants.updateMyBusinessProfile,
          selectBusinessData!.id.toString());
      Navigator.of(context).pop(selectBusinessData!.id.toString());
    });
  }

  newCreateBusiness(
      String primaryMobile, String alternativeMobile, String secondaryMobile) {
    var data = SaveOrCreateBusiness(
      categoryId: selectedCategory?.id,
      name: businessNameController.text.trim().toString(),
      bio: bioController.text.trim().toString(),
      address: Address(
        physicalAddress: addressController.text.trim().toString(),
        businessLocationName: businessLocationName.text.trim().toString(),
        latitude: selectedAddress?.latitude ?? 0.0,
        longitude: selectedAddress?.longitude ?? 0.0,
      ),
      workingBusinessDays: businessHoursList,
      designation: designationController.text.trim().toString(),
      workHours: WorkHour(
        startTime: startUtcTimeText.isNotEmpty
            ? startUtcTimeText
            : startTimeController.text.trim(),
        endTime: endUtcTimeText.isNotEmpty
            ? endUtcTimeText
            : endTimeController.text.trim(),
      ),
      email: emailController.text.trim().isEmpty
          ? null
          : emailController.text.trim().toString(),
      // mobile: primaryMobile.isEmpty
      //     ? null
      //     :
      //     "+${personalNumber.phoneCode}$primaryMobile",
      image: profileImagePath,
      businessStatus: statusController.text.trim().toString(),
      alternative: alternativeMobileController.text.isNullOrEmpty
          ? null
          : "+${alternativeNumber.phoneCode}$alternativeMobile",
      secondary: secondaryMobileController.text.isNullOrEmpty
          ? null
          : "+${secondaryProfileNumber.phoneCode}$secondaryMobile",
      openCloseBusiness: OpenCloseBusiness(
        openTime: openUtcTimeText.isNotEmpty
            ? openUtcTimeText
            : openTimeController.text,
        closeTime: closeUtcTimeText.isNotEmpty
            ? closeUtcTimeText
            : closeTimeController.text,
      ),
    );

    processData<dynamic>(_authRepository.saveOrCreateBusiness(data),
        onSuccess: (successData) {
      commonSnackBar(S.of(context).businessCreatedSuccessfully);

      List<BusinessListModel> businessList = [];
      businessList.addAll(pref.businessListData?.businessListModel ?? []);
      businessList.add(BusinessListModel(
          name: data.name ?? "",
          image: profileImagePath ?? "",
          id: successData["_id"]));

      var businessListData = BusinessListData(businessListModel: businessList);
      pref.businessListData = businessListData;
      eventBus.fire(
          AppConstants.businessCreatedId, successData["_id"].toString());
      // getUserProfile();
      getBusinessProfile(
          isFromNewCreate: true, businessId: successData["_id"].toString());
      // Navigator.of(context).pop(successData["_id"].toString());
    });
  }

  getBusinessProfile(
      {required String businessId, bool isFromNewCreate = false}) {
    processData<BusinessData>(
        _authRepository.getBusinessProfile(id: businessId ?? ""),
        onSuccess: (data) {
      selectBusinessData = data;
      pref.businessData = data;
      if (isFromNewCreate) {
        if (emailController.text.trim().isNotEmpty &&
            primaryMobileController.text.trim().isNotEmpty) {
          showMobileEmailVerificationDialog(change: ChangeData.createBusiness);
        } else if (emailController.text.trim().isNotEmpty) {
          showMobileEmailVerificationDialog(change: ChangeData.verifyEmail);
        } else if (primaryMobileController.text.trim().isNotEmpty) {
          showMobileEmailVerificationDialog(change: ChangeData.verifyMobile);
        }
      }
      eventBus.fire(AppConstants.businessVerifyOrChange, true);
      setProfileData();
    });
  }

  void selectedCountry(Country value, MobileNumberType mobileNumberType) {
    if (mobileNumberType.name == MobileNumberType.Personal.name) {
      personalNumber = value;
    } else if (mobileNumberType.name == MobileNumberType.Secondary.name) {
      secondaryProfileNumber = value;
    } else if (mobileNumberType.name == MobileNumberType.Alternative.name) {
      alternativeNumber = value;
    }
    notifyListeners();
  }

  void openMap(ImagePickerSelection imagePickerSelection) {
    if (addressController.text.isEmpty) {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(type: 'newAddress'))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
          //  debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude,
              addresses, imagePickerSelection);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(
        LocationView.routeName,
        arguments: AddressArgument(
            type: 'updateAddress',
            latitude:
                selectBusinessData?.address?.location?.coordinates[1] ?? 0.0,
            longitude:
                selectBusinessData?.address?.location?.coordinates[0] ?? 0.0),
      )
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
          //  debugPrint("address is ${addresses.toJson()}");
          // Log.debug("Latitude and Longitude ::- ${addresses.latitude} && ${addresses.longitude}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude,
              addresses, imagePickerSelection);
        }
      });
    }
  }

  getAddressFromLatLng(double? latitude, double? longitude,
      Addresses? addresses, ImagePickerSelection imagePickerSelection) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      //   Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //   Log.debug("placeAddress --> $placeAddress");
      address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      if (imagePickerSelection.name == ImagePickerSelection.Profile.name) {
        addressController.text = address;
      } else if (imagePickerSelection.name == ImagePickerSelection.Id.name) {
        addressController.text = address;
      }

      //  Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  void openChangeMobileEmail({required ChangeData change, String? businessId}) {
    if (change == ChangeData.verifyMobile || change == ChangeData.verifyEmail) {
      print("i am incvbcvbcvbcvbvcbv ");
      getMobileEmailOtp(
          changeData: change, businessId: businessId ?? pref.businessData?.id);
    } else {
      openChangeScreen(
          change: change, businessId: businessId ?? pref.businessData?.id);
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

  void getMobileEmailOtp({required ChangeData changeData, String? businessId}) {
    if (changeData == ChangeData.verifyMobile) {
      handleLoader(true);
      var mobile =
          "+${personalNumber.phoneCode} ${checkMobileNumber(primaryMobileController.text.trim())}";
      sendVerificationCode(
        mobileNumber: mobile,
        onCodeSent: (verificationID) {
          handleLoader(false);
          // Log.debug("GetVerificationId: $verificationID");
          openChangeScreen(
              change: changeData,
              businessId: businessId,
              verificationId: verificationID);
        },
        onError: (exception) {
          handleLoader(false);
          // Log.debug("SendVerificationCodeException: ${exception.code}");
          // Log.debug("SendVerificationCodeException: $exception");
        },
      );
    } else {
      var verifyBusinessRequest = VerifyBusinessRequest(
        //otp: changeData == ChangeData.mobile ? "+${personalNumber.phoneCode} ${primaryMobileController.text.trim()}" : emailController.text.trim(),
        businessId: businessId ?? "",
        device: Platform.isAndroid ? 1 : 2,
        //choice: changeData == ChangeData.mobile ? 2 : 1,
        userName: getUserName(changeData: changeData),
      );

      processData(
        _authRepository.getBusinessOtp(
            verifyBusinessRequest: verifyBusinessRequest),
        onSuccess: (data) {
          openChangeScreen(change: changeData, businessId: businessId);
        },
      );
    }
  }

  Map<dynamic, dynamic> getUserName({required ChangeData changeData}) {
    if (changeData == ChangeData.mobile ||
        changeData == ChangeData.verifyMobile) {
      return {
        UserNameType.mobile.index.toString():
            "+${personalNumber.phoneCode} ${checkMobileNumber(primaryMobileController.text.trim())}",
      };
    } else if (changeData == ChangeData.email ||
        changeData == ChangeData.verifyEmail) {
      return {
        UserNameType.email.index.toString(): emailController.text.trim(),
      };
    } else {
      return <dynamic, dynamic>{};
    }
  }

  void openChangeScreen(
      {required ChangeData change,
      String? businessId,
      String? verificationId}) {
    Navigator.of(context)
        .pushNamed(ChangeMobileEmailView.routeName,
            arguments: ChangeMobileEmailData(
                businessId: businessId ?? pref.businessData?.id,
                changeData: change,
                email: emailController.text.trim(),
                mobile:
                    "+${personalNumber.phoneCode} ${checkMobileNumber(primaryMobileController.text.trim())}",
                verificationId: verificationId,
                isBusiness: true))
        .then((value) {
      if (value != null) {
        //  Log.debug("CheckBusinessChangeData: $value");
        getBusinessProfile(
            businessId: businessId ?? pref.businessData?.id ?? "");
        /*if (value is ChangeMobileEmailData) {
          ChangeMobileEmailData changeMobileEmailData = value;

          if (changeMobileEmailData.changeData == ChangeData.alternativeMobile) {
            alternativeMobileController.text = (changeMobileEmailData.mobile ?? "").trim();
            alternativeNumber = changeMobileEmailData.country ?? CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
            notifyListeners();
          } else if (changeMobileEmailData.changeData == ChangeData.secondaryMobile) {
            secondaryMobileController.text = (changeMobileEmailData.mobile ?? "").trim();
            secondaryProfileNumber = changeMobileEmailData.country ?? CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);
            notifyListeners();
          } else {
            getBusinessProfile();
          }
        } else {
          getBusinessProfile();
        }*/
      }
    });
  }

  // void showMobileEmailVerificationDialog({required ChangeData change}) {
  //   showDialog(
  //       context: context,
  //       builder: (context) {
  //         return Dialog(
  //           insetPadding: const EdgeInsets.symmetric(horizontal: 20),
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Text(
  //                   getTitleName(change),
  //                   style: context.textTheme.displayLarge,
  //                 ),
  //                 const Gap(16),
  //                 Text(
  //                   getDesc(change),
  //                   textAlign: TextAlign.center,
  //                   style: context.textTheme.labelLarge,
  //                 ),
  //                 if ((change == ChangeData.createBusiness ||
  //                         change == ChangeData.fullName ||
  //                         change == ChangeData.verifyEmail) &&
  //                     emailController.text.trim().isNotEmpty) ...[
  //                   const Gap(16),
  //                   ElevatedButton(
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                       openChangeMobileEmail(
  //                           change: ChangeData.verifyEmail,
  //                           businessId: pref.businessData?.id);
  //                     },
  //                     child: Text(change == ChangeData.verifyEmail
  //                         ? S.of(context).btnVerifyNow
  //                         : S.of(context).btnVerifyEmail),
  //                   ),
  //                 ],
  //                 if ((change == ChangeData.createBusiness ||
  //                         change == ChangeData.fullName ||
  //                         change == ChangeData.verifyMobile) &&
  //                     primaryMobileController.text.trim().isNotEmpty) ...[
  //                   const Gap(12),
  //                   ElevatedButton(
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                       openChangeMobileEmail(
  //                           change: ChangeData.verifyMobile,
  //                           businessId: pref.businessData?.id);
  //                     },
  //                     child: Text(change == ChangeData.verifyMobile
  //                         ? S.of(context).btnVerifyNow
  //                         : S.of(context).btnVerifyMobile),
  //                   ),
  //                 ],
  //               ],
  //             ),
  //           ),
  //         );
  //       });
  // }

  void showMobileEmailVerificationDialog({required ChangeData change}) {
    showDialog(
        context: context,
        barrierDismissible: false, // Disable closing when tapping outside
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    getTitleName(change),
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    getDesc(change),
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  if ((change == ChangeData.createBusiness ||
                          change == ChangeData.fullName ||
                          change == ChangeData.verifyEmail) &&
                      emailController.text.trim().isNotEmpty) ...[
                    const Gap(16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        openChangeMobileEmail(
                            change: ChangeData.verifyEmail,
                            businessId: pref.businessData?.id);
                      },
                      child: Text(change == ChangeData.verifyEmail
                          ? S.of(context).btnVerifyNow
                          : S.of(context).btnVerifyEmail),
                    ),
                  ],
                  if ((change == ChangeData.createBusiness ||
                          change == ChangeData.fullName ||
                          change == ChangeData.verifyMobile) &&
                      primaryMobileController.text.trim().isNotEmpty) ...[
                    const Gap(12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        openChangeMobileEmail(
                            change: ChangeData.verifyMobile,
                            businessId: pref.businessData?.id);
                      },
                      child: Text(change == ChangeData.verifyMobile
                          ? S.of(context).btnVerifyNow
                          : S.of(context).btnVerifyMobile),
                    ),
                  ],
                  const Gap(12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(MainView.routeName);
                    },
                    child: Text(S
                        .of(context)
                        .btnCancel),
                    
                  ),
                ],
              ),
            ),
          );
        });
  }

  String getTitleName(ChangeData change) {
    if (change == ChangeData.createBusiness || change == ChangeData.fullName) {
      return S.of(context).titleVerifyEmailOrMobile;
    } else if (change == ChangeData.verifyMobile) {
      return S.of(context).btnVerifyMobile;
    } else if (change == ChangeData.verifyEmail) {
      return S.of(context).btnVerifyEmail;
    } else {
      return "";
    }
  }

  String getDesc(ChangeData change) {
    if (change == ChangeData.createBusiness) {
      return S.of(context).descCreateBusinessVerify;
    } else if (change == ChangeData.fullName) {
      return S.of(context).descBusinessNameChange;
    } else if (change == ChangeData.verifyMobile) {
      return S.of(context).numberIsNotVerify;
    } else if (change == ChangeData.verifyEmail) {
      return S.of(context).emailAddressIsNotVerify;
    } else {
      return "";
    }
  }

  showStatusDialog() {
    userStatusList = [
      S.of(context).statusOpen,
      S.of(context).statusClose,
      S.of(context).statusUnavailable,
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
                            statusController.text = userStatusList[index];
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

  TimeOfDay? initialTime(type, {int index = -1}) {
    switch (type) {
      case "first":
        return startTime!;
      case "second":
        return endTime!;
      case "open":
        return openTime!;
      case "close":
        return closeTime!;
      case "selectedStart":
        //  Log.debug("selectedStartIndexInitial: $index");
        if ((businessHoursList[index].openTime ?? "").isNotEmpty) {
          var openTime = getConvertTime(
              businessHoursList[index].openUtcTime ?? "",
              format: "hh:mm a");
          //  Log.debug("GetOpenTime: $openTime, ${businessHoursList[index].openUtcTime}, ${businessHoursList[index].openTime}");
          // return stringToTimeOfDay(openTime);
          return stringToTimeOfDay(openTime);
        } else {
          return TimeOfDay.now();
        }
      case "selectedEnd":
        if ((businessHoursList[index].closeTime ?? "").isNotEmpty) {
          var closeTime = getConvertTime(
              businessHoursList[index].closeUtcTime ?? "",
              format: "hh:mm a");
          // return stringToTimeOfDay(businessHoursList[index].closeTime!);
          return stringToTimeOfDay(closeTime);
        } else {
          return TimeOfDay.now();
        }
    }
    return TimeOfDay.now();
  }

  TimeOfDay stringToTimeOfDay(String tod) {
    final format = DateFormat.jm(); //"6:00 AM"
    return TimeOfDay.fromDateTime(format.parse(tod));
  }

  Future<void> selectTime({required String type, int index = -1}) async {
    context.hideKeyboard();

    TimeOfDay? picked = await showTimePicker(
      initialEntryMode: TimePickerEntryMode.dial,
      context: context,
      initialTime: initialTime(type, index: index)!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (picked != null) {
      // print(picked);
      if (type == 'first') {
        startTime = picked;
        startTimeController.text = changeStartDateFormat(picked);
        //   print("first");
        notifyListeners();
      } else if (type == 'second') {
        endTime = picked;
        endTimeController.text = changeEndDateFormat(picked);
        //   print("second");
        notifyListeners();
      } else if (type == 'open') {
        openTime = picked;
        openTimeController.text = changeOpenTimeDateFormat(picked);
        //  print("open");
        notifyListeners();
      } else if (type == 'close') {
        closeTime = picked;
        closeTimeController.text = changeCloseTimeDateFormat(picked);
        //   print("close");
        notifyListeners();
      } else if (type == 'selectedStart') {
        // Log.debug("selectedStartIndex: $index");
        getScheduleTime(picked, index, onSuccess: (localTime, utcTime) {
          businessHoursList[index] = businessHoursList[index]
              .copyWith(openTime: localTime, openUtcTime: utcTime);
        });
        notifyListeners();
      } else if (type == 'selectedEnd') {
        getScheduleTime(picked, index, onSuccess: (localTime, utcTime) {
          businessHoursList[index] = businessHoursList[index]
              .copyWith(closeTime: localTime, closeUtcTime: utcTime);
        });
        notifyListeners();
      } else {}
    }
  }

  String changeStartDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();
    startUtcTimeText = utcDate.toIso8601String();
    var localFormat = DateFormat("hh:mm a");
    //  Log.debug("Utc Start Date ::- $startUtcTimeText");
    // Log.debug("Local Start Date ::- ${localFormat.format(tempDate)}");
    return localFormat.format(tempDate);
  }

  getScheduleTime(
    TimeOfDay picked,
    int index, {
    required void Function(
      String localTime,
      String utcTime,
    ) onSuccess,
  }) {
    //  Log.debug("selectedStartIndexSchedule: $index");
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    DateTime utcDate = tempDate.toUtc();
    var localFormat = DateFormat("hh:mm a");
    onSuccess(localFormat.format(tempDate), utcDate.toIso8601String());
  }

  String changeEndDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var localFormat = DateFormat("hh:mm a"); // you can change the format here
    endUtcTimeText = utcDate.toIso8601String();
    //  Log.debug("Utc End Date ::- $endUtcTimeText");
    // Log.debug("Local End Date ::- ${localFormat.format(tempDate)}");
    return localFormat.format(tempDate);
  }

  String changeOpenTimeDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var localFormat = DateFormat("hh:mm a"); // you can change the format here
    openUtcTimeText = utcDate.toIso8601String();
    //Log.debug("Utc End Date ::- $openUtcTimeText");
    // Log.debug("Local End Date ::- ${localFormat.format(tempDate)}");
    return localFormat.format(tempDate);
  }

  String changeCloseTimeDateFormat(TimeOfDay picked) {
    final now = DateTime.now();
    DateTime tempDate =
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    // DateTime tempDate = DateFormat("hh:mm a").parse(picked.format(context)).toLocal();
    // DateTime utcDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}").toUtc();
    DateTime utcDate = tempDate.toUtc();

    var localFormat = DateFormat("hh:mm a"); // you can change the format here
    closeUtcTimeText = utcDate.toIso8601String();
    //Log.debug("Utc End Date ::- $closeUtcTimeText");
    //  Log.debug("Local End Date ::- ${localFormat.format(tempDate)}");
    return localFormat.format(tempDate);
  }

  void getUserProfile() {
    processData<UserData>(
      _authRepository.getUserProfile(), showLoading: false,
      onSuccess: (data) {
        pref.userData = data;
        getAllBusiness();
      },
      // showErrorMsg: true,
      // onFailure: (exception) {
      //  // if (exception is UnauthorizedException) {
      //     Navigator.of(context).pushReplacementNamed(LoginView.routeName);
      //  // }
      //   notifyListeners();
      // }
    );
  }

  void getAllBusiness() {
    processData<List<BusinessListModel>>(
      _authRepository.getListBusiness(),
      showLoading: false,
      onSuccess: (data) {
        data.insert(
          0,
          BusinessListModel(
            name: pref.userData?.fullName.toString() ?? "",
            image: pref.userData?.profilePic.toString() ?? "",
            id: "0",
            isSelected: false,
          ),
        );

        var businessListData = BusinessListData(businessListModel: data);
        pref.businessListData = businessListData;
        notifyListeners();
        // Log.debug("data is $data");
      },
    );
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "isTempClose") {
      isTempClose = value;
    }
    if (!isTempClose) {
      selectedSchedule = "";
      businessHoursList = [];
    }
    notifyListeners();
  }

  void selectBusinessWorkingHours() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      S.of(context).selectYourBusinessSchedule,
                      style: context.textTheme.displayLarge,
                    ),
                  ),
                  const Gap(20),
                  InkWell(
                    onTap: () {
                      manageBusinessHoursList(isAlwaysOpen: false);
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "open for selected hours",
                      style: context.textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const Gap(16),
                  InkWell(
                    onTap: () {
                      manageBusinessHoursList(isAlwaysOpen: true);
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "always open",
                      style: context.textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ),
                  /*const Gap(16),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 12),
                    color: AppColor.chatBackGround,
                    child: Text(
                      "set business hours to let your customers known when you are open. to begin, select your business schedule",
                      style: context.textTheme.titleMedium?.copyWith(fontSize: 12,),
                    ),
                  )*/
                ],
              ),
            ),
          );
        });
  }

  void manageBusinessHoursList({required bool isAlwaysOpen}) {
    var openTime = "09:00 AM";
    var openUtcTime = "2023-04-14T03:30:00.000Z";
    var closeTime = "06:30 PM";
    var closeUtcTime = "2023-04-14T13:00:00.000Z";
    businessHoursList = [
      BusinessWorkingHours(
        id: 1,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 2,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 3,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 4,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 5,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 6,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
      BusinessWorkingHours(
        id: 7,
        isAlwaysOpen: isAlwaysOpen ? 1 : 0,
        openUtcTime: isAlwaysOpen ? "" : openUtcTime,
        openTime: isAlwaysOpen ? "" : openTime,
        closeTime: isAlwaysOpen ? "" : closeTime,
        closeUtcTime: isAlwaysOpen ? "" : closeUtcTime,
      ),
    ];
    setAlwaysOpenData(isAlways: isAlwaysOpen);
    notifyListeners();
  }

  void changedDaysSelection(int index, {required bool isFromAlways}) {
    businessHoursList[index] = businessHoursList[index].copyWith(
      isAlwaysOpen: isFromAlways
          ? businessHoursList[index].isAlwaysOpen == 0
              ? 1
              : 0
          : 0,
      isOpenDay: !isFromAlways
          ? businessHoursList[index].isOpenDay == 0
              ? 1
              : 0
          : 0,
    );
    notifyListeners();
  }

  void setAlwaysOpenData({required bool isAlways}) {
    if (isAlways) {
      selectedSchedule = "always open";
      isSchedule24Hours = true;
    } else {
      selectedSchedule = "selected hours";
      isSchedule24Hours = false;
    }
    notifyListeners();
  }

  getBusinessAddress() {
    processData<List<BusinessAddress>>(
        _authRepository.getAllBusinessAddresses(
            id: selectBusinessData?.id ?? ""),
        showLoading: false, onSuccess: (data) {
      addressList.addAll(data);
      if (data.isNotEmpty) {
        primaryAddress = data.firstWhere((element) => element.primaryAddress);
        addressController.text = primaryAddress?.physicalAddress ?? "";
        businessLocationName.text = primaryAddress?.businessLocationName ?? "";
      }
      addressList.sort((a, b) {
        if (b.primaryAddress) {
          return 1;
        }
        return -1;
      });
      notifyListeners();
    });
  }

  void changePrimaryAddress() {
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
                      "select primary address",
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                    const Gap(8),
                    ListView.separated(
                      itemCount: addressList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            // statusController.text = userStatusList[index];
                            callChangeAddressAPI(addressList[index]);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 12, right: 12, bottom: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${addressList[index].businessName} - ${addressList[index].businessLocationName}",
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(fontSize: 14),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (primaryAddress?.id ==
                                    addressList[index].id) ...[
                                  const AppImage.asset(
                                    AppImages.selectedIcon,
                                    height: 18,
                                    width: 18,
                                  )
                                ],
                              ],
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

  void callChangeAddressAPI(BusinessAddress addressData) {
    processData<dynamic>(
      _authRepository.changePrimaryAddress(
          businessId: selectBusinessData?.id ?? "",
          addressId: addressData.id ?? ""),
      showLoading: true,
      onSuccess: (data) {
        primaryAddress = addressData;
        addressController.text = addressData.physicalAddress ?? "";
        businessLocationName.text = addressData.businessLocationName ?? "";
        notifyListeners();
      },
    );
  }
}

class StatusData {
  final int id;
  final String statusName;

  const StatusData({
    required this.id,
    required this.statusName,
  });
}
