// ignore_for_file: use_build_context_synchronously

part of 'create_post.dart';

class PostProvider extends BaseProvider {
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  SocialsData? argument;
  PostUploadType postUploadType = PostUploadType.none;

  TextEditingController descriptionController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  Addresses? selectedAddress;
  List<Placemark> placeMarksAddress = [];
  Placemark placeAddress = Placemark();

  bool privateSwitch = false;
  bool commentSwitch = true;
  bool postLocationSwitch = true;

  bool linkListCheckBox = true;
  bool followListCheckBox = true;
  bool deleteAutoCheckBox = true;

  String selectedType = "0";

  LatLng? currentLatLng;

  List<MediaClass> media = [];

  List<MediaClass> deletedMedia = [];

  FeedLimitation? feedLimitation;

  PostProvider(BuildContext context, {this.argument}) : super(context) {
    if (pref.isBusinessSelect) {
      feedLimitation = pref.limitationData?.businessFeed;
    } else {
      feedLimitation = pref.limitationData?.personalFeed;
    }

    //Log.success(feedLimitation?.toJson());

    if (argument != null) {
      selectedType =
          argument?.businessId == pref.userData?.businessId ? "1" : "0";
      if (!argument!.image.isNullOrEmpty) {
        // Log.debug("argument?.image :${argument?.image}");
        argument?.image?.forEach((element) {
          media.add(MediaClass(
              imageOrVideoPath: element,
              postUploadType: PostUploadType.networkImage));
        });
      }
      if (!argument!.video.isNullOrEmpty) {
        //   Log.debug("ARGUMENT :${jsonEncode(argument!.video)}");

        argument?.video?.forEach((element) {
          media.add(MediaClass(
              imageOrVideoPath: element.video,
              postUploadType: PostUploadType.networkVideo,
              thumbnail: element.thumbnail));
        });
      }

      //  Log.debug("argument?.visibility :${argument?.visibility}");
      if (argument?.visibility == 0) {
        privateSwitch = false;
      } else if (argument?.visibility == 1) {
        privateSwitch = true;
        linkListCheckBox = true;
        followListCheckBox = true;
      } else if (argument?.visibility == 2) {
        privateSwitch = true;
        linkListCheckBox = true;
        followListCheckBox = false;
      } else if (argument?.visibility == 3) {
        privateSwitch = true;
        followListCheckBox = true;
        linkListCheckBox = false;
      }
      titleController.text = argument?.title ?? "";
      descriptionController.text = argument?.description ?? "";
      commentSwitch = argument?.isComment == 0 ? false : true;
      deleteAutoCheckBox = argument?.isDeleteMonth == 1;
      addressController.text = argument?.physicalAddress ?? "";
      postLocationSwitch = (argument?.physicalAddress ?? "").isNotEmpty;
    }
  }

  @override
  void onCreate() async {
    if (argument == null) {
      getCurrentLocation();
    } else {
      // Log.debug("argument :${jsonEncode(argument)}");

      selectedAddress = Addresses(
          latitude: argument?.location?.coordinates.last,
          longitude: argument?.location?.coordinates.first);
      //   Log.success(
      //      "argument?.address?.first.location?.coordinates.first :${selectedAddress?.latitude}");
    }
    super.onCreate();
  }

  GlobalKey<FormState> formKey = GlobalKey();

  void onChangeSwitch(String key, bool isSwitch) {
    if (key == "private") {
      if (isSwitch) {
        followListCheckBox = true;
        linkListCheckBox = true;
        notifyListeners();
      }
      privateSwitch = isSwitch;
    } else if (key == "comment") {
      commentSwitch = isSwitch;
    } else if (key == "postLocation") {
      postLocationSwitch = isSwitch;
    }
    notifyListeners();
  }

  void onChangeCheckBox(String key, bool value) {
    if (key == "followList") {
      if (linkListCheckBox) {
        followListCheckBox = value;
      }
    } else if (key == "linkList") {
      if (followListCheckBox) {
        linkListCheckBox = value;
      }
    } else if (key == "deleteAutomatic") {
      deleteAutoCheckBox = value;
    }
    notifyListeners();
  }

  Future<void> createPost([MultipleImageVideoResponse? data]) async {
    Map<String, dynamic> map = {};
    map["description"] = descriptionController.text.trim();
    if (data != null) {
      if (data.images.isNotEmpty) map["image"] = data.images;
      if (data.video.isNotEmpty) {
        map["video"] = data.video.map((e) => e.toJson()).toList();
      }
    }
    if (selectedType == "1") map["businessId"] = pref.userData?.businessId;
    if (!privateSwitch) {
      map["visibility"] = 0;
    } else if (linkListCheckBox && followListCheckBox) {
      map["visibility"] = 1;
    } else if (linkListCheckBox) {
      map["visibility"] = 2;
    } else if (followListCheckBox) {
      map["visibility"] = 3;
    }
    /* map["latitude"] = currentLatLng?.latitude;
    map["longitude"] = currentLatLng?.longitude;*/
    map["title"] = titleController.text;
    map["isComment"] = commentSwitch ? 1 : 0;
    map["isBusiness"] = selectedType.toInt();
    map["isDeleteMonth"] = deleteAutoCheckBox ? 1 : 0;

    if (/*(!(pref.userData?.permissions?.location.notShared ?? false) &&
        !(pref.userData?.permissions?.location.whileUsingApp ?? false))*/
        addressController.text.trim().isNotEmpty && postLocationSwitch) {
      map["name"] = addressController.text;
      map["address"] = [
        {
          "name": addressController.text,
          "location": {
            "type": "Point",
            "coordinates": [
              selectedAddress?.longitude ?? 0.0,
              selectedAddress?.latitude ?? 0.0
            ]
          }
        }
      ];
    }
    if (argument != null && deletedMedia.isNotEmpty) {
      map["deleteImageVideo"] =
          deletedMedia.map((e) => e.imageOrVideoPath).toList();
      map["thumbnail"] = deletedMedia
          .where((element) =>
              element.postUploadType == PostUploadType.networkVideo)
          .map((e) => e.thumbnail)
          .toList();
           notifyListeners();
    }

    if (formKey.currentState?.validate() ?? false) {
      if (argument != null) {
        print("${argument},updatePostupdatePostupdatePostupdatePostupdatePostupdatePostupdatePostupdatePost");
        //Log.success("UPDATE POST :");
        await processData<dynamic>(
            _socialsRepository.updatePost(
                data: map, postId: argument?.id ?? ''), onSuccess: (response) {
          commonSnackBar('update complete');
             
          handleLoader(false);
          Navigator.pop(context, 1);
          FocusScope.of(context).unfocus();
          notifyListeners();
        });
      } else {
        //   Log.success("create post");
        
        map['userid'] = Singletons.I.pref.userData?.id;

        await processData<dynamic>(
          _socialsRepository.createPost(data: map),
          onSuccess: (response) {
          
            commonSnackBar('upload complete');
            Navigator.pop(context, 1);
          },
          onFailure: (exception) {
            handleLoader(false);
            notifyListeners();
          },
        ); notifyListeners();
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
                  .pickVideo(context);
              break;
          }
          // Log.debug("GetVideoPath: $result");
          if (result != null) {
            // Log.debug("GetVideoPath5689: $result");
            handleLoader(true);
           
            setMedia(FilePickerResult([
              PlatformFile(
                  path: result.path,
                  name: path.basename(result.path),
                  size: File(result.path).readAsBytesSync().lengthInBytes)
            ])).then((value) {
              handleLoader(false);
             
              media = value;
              notifyListeners();
            });
          }
        }
      } else {
        FilePickerResult? result =
            await ImagePicker(imageSource: image_picker.ImageSource.gallery)
                .pickMultipleImageVideo(context, isShowDialog: false);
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

  // Future pickImageVideo() async {
  //   image_picker.ImageSource? result =
  //       await ImagePickerDialog.show(context: context, forMedia: true);

  //   if (result != null) {
  //     if (result == image_picker.ImageSource.camera) {
  //       CameraSource? source = await openMediaDialog();
  //       if (source != null) {
  //         File? result;
  //         switch (source) {
  //           case CameraSource.photo:
  //             result = await ImagePicker(
  //                     imageSource: image_picker.ImageSource.camera)
  //                 .pickImage(context, isShowDialog: false);
  //             break;
  //           case CameraSource.video:
  //             result = await ImagePicker(
  //                     imageSource: image_picker.ImageSource.camera)
  //                 .pickVideo(context);
  //             break;
  //         }
  //         if (result != null) {
  //              print("this is iffffffffffffffffffffff>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
  //           handleLoader(true);

  //           setMedia(FilePickerResult([
  //             PlatformFile(
  //                 path: result.path.toString(),
  //                 name: path.basename(result.path.toString()),
  //                 size: File(result.path.toString()).readAsBytesSync().lengthInBytes)
  //           ])).then((value) {
  //             handleLoader(false);

  //             media = value;
  //             notifyListeners();
  //           });
  //         }
  //       }
  //     } else {
  //       print("this is else part>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
  //       FilePickerResult? result =
  //           await ImagePicker(imageSource: image_picker.ImageSource.gallery)
  //               .pickMultipleImageVideo(context, isShowDialog: false);
  //       if (result != null) {
  //         handleLoader(true);

  //         setMedia(result).then((value) {
  //           handleLoader(false);

  //           media = value;
  //           notifyListeners();
  //         });
  //       }
  //     }
  //   }
  // }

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
                Text(S.of(context).selectCameraSource,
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
                  title: Text(S.of(context).photo),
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
                      style:
                          textTheme.labelLarge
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

  /* void uploadVideo({required List<String> path}) {
    processData<VideoResponse>(
      _chatRepository.uploadVideo(videoPath: path),
      onSuccess: (data) {
        notifyListeners();
      },
      onFailure: (exception) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(exception.message!)),
        );
      },
    );
  }*/

/*  Future<void> uploadImage({required String path}) async {
    processData<dynamic>(
      _chatRepository.uploadImage(imagePath: path),
      onSuccess: (data) {
        postImagePath = data['image'];
        postUploadType = PostUploadType.image;
        notifyListeners();
      },
      onFailure: (exception) {
        postImagePath = "";
      },
    );
  }*/

  Future<void> uploadImageVideo() async {
  
    if (formKey.currentState!.validate()) {
   
      handleLoader(true);
      List<String> networkImage = media
          .where((element) =>
              element.postUploadType == PostUploadType.networkImage)
          .map((e) => e.imageOrVideoPath)
          .toList();

      List<VideoResponse> networkVideo = media
          .where((element) =>
              element.postUploadType == PostUploadType.networkVideo)
          .map((e) => VideoResponse(
              video: e.imageOrVideoPath, thumbnail: e.thumbnail ?? ""))
          .toList();
          commonSnackBar("uploading, please be patient");
    

      if (media
          .where((element) =>
              element.postUploadType == PostUploadType.video ||
              element.postUploadType == PostUploadType.image)
          .isNotEmpty) {
        processData<MultipleImageVideoResponse>(
          _socialsRepository.uploadMultipleImageVideo(
              videos: media
                  .where((e) => e.postUploadType == PostUploadType.video)
                  .map((e) => e.imageOrVideoPath)
                  .toList(),
              images: media
                  .where((e) => e.postUploadType == PostUploadType.image)
                  .map((e) => e.imageOrVideoPath)
                  .toList()),
          onSuccess: (data) {
            data.images.addAll(networkImage);

            data.video.addAll(networkVideo);
            commonSnackBar("upload complete");
            createPost(data);
             notifyListeners();
          },
        );
      } else {
        createPost(MultipleImageVideoResponse(
            images: networkImage, video: networkVideo)); 
            notifyListeners();
      }
    }
  }

  getCurrentLocation() async {
    try {
      var position = await GeolocatorPlatform.instance.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high));
      currentLatLng = LatLng(position.latitude, position.longitude);
      if (currentLatLng == null) return;
      List<Placemark> placeMarksAddress = await placemarkFromCoordinates(
          currentLatLng!.latitude, currentLatLng!.longitude);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      //  Log.debug("placeMarksAddress --> ${placeMarksAddress.first.country}");
      selectedAddress = Addresses(
          latitude: currentLatLng!.latitude,
          longitude: currentLatLng!.longitude);
      // addressController.text = "${placeMarksAddress.first.subLocality}, ${placeMarksAddress.first.country}";
      addressController.text =
          "${placeMarksAddress.first.locality}, ${placeMarksAddress.first.administrativeArea}, ${placeMarksAddress.first.isoCountryCode}";

      // Log.debug("addressController.text ::${addressController.text}");

      notifyListeners();
    } catch (e) {
      //  Log.debug('E : $e');
    }
  }

  void removeMedia(int index) {
    if (media[index].postUploadType == PostUploadType.networkImage ||
        media[index].postUploadType == PostUploadType.networkVideo) {
      deletedMedia.add(media[index]);
    }
    media.removeAt(index);
    notifyListeners();
  }

  void selectType(Object? value) {
    selectedType = value.toString();
    notifyListeners();
  }

  Future<List<MediaClass>> setMedia(FilePickerResult result) async {
    List<MediaClass> mediaClass = media;

    for (var path in result.paths) {
      int index = result.paths.indexOf(path);

      //  Log.debug(
      //     "feedLimitation!.noOfAttachment :::${feedLimitation!.noOfAttachment}");
      // Log.debug("mediaClass.length :::${mediaClass.length}");

      if (index < feedLimitation!.noOfAttachment! &&
          mediaClass.length < feedLimitation!.noOfAttachment!) {
        var extensionName = path?.split(".").last.toLowerCase();

        //  Log.debug("extensionName ::$extensionName");

        if (extensionName == "png" ||
            extensionName == "jpeg" ||
            extensionName == "jpg") {
          int sizeInBytes = File(path ?? "").readAsBytesSync().lengthInBytes;
          double sizeInMb = sizeInBytes / (1024 * 1024);

          //  Log.debug("sizeInMb image:::$sizeInMb");
          // Log.debug(
          //     "pref.limitationData!.posts!.images :::${pref.limitationData!.posts!.images}");
          if (sizeInMb < int.parse(pref.limitationData!.posts!.images ?? "")) {
            mediaClass.add(MediaClass(
                imageOrVideoPath: path!, postUploadType: PostUploadType.image));
          } else {
            commonSnackBar( "post image size should be up to ${pref.limitationData?.posts?.images} mb.");
           
         
          }
        } else if (extensionName == "mpg" ||
            extensionName == "m4v" ||
            extensionName == "mkv" ||
            extensionName == "webm" ||
            extensionName == "mov" ||
            extensionName == "avi" ||
            extensionName == "mp4") {
              commonSnackBar("please wait...compressing video");
                   MediaInfo? mediaInfo = await VideoCompressV2.compressVideo(
            path!,
            quality: VideoQuality.Res1280x720Quality,
            deleteOrigin: false,
            includeAudio: true,
          );

          if ((mediaInfo!.filesize! / (1024 * 1024)) <
              int.parse(pref.limitationData!.posts!.video!)) {
            final fileName = await VideoThumbnail.thumbnailFile(
              video: mediaInfo.path!,
              thumbnailPath: Platform.isIOS
                  ? (await path_provider.getApplicationDocumentsDirectory())
                      .path
                  : (await path_provider.getExternalStorageDirectory())!.path,
              imageFormat: ImageFormat.JPEG,
              maxHeight: 64,
              quality: 100,
            );

            media.add(MediaClass(
                imageOrVideoPath: mediaInfo.file!.path,
                postUploadType: PostUploadType.video,
                thumbnail: fileName));
               commonSnackBar("compress completed");
                 
          } else {
            commonSnackBar( "post video size should be up to ${pref.limitationData?.posts?.video} mb.");
                     }
        }
      } else {
        commonSnackBar(S.of(context).pleaseSelectUptoThreeImageOrVideo(
                feedLimitation!.noOfAttachment!));
      

        break;
      }
    }

    return mediaClass;
  }

  void openMap() {
    if (addressController.text.isEmpty) {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(type: ''))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
          //    debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude);
        }
      });
    } else {
      Navigator.of(context)
          .pushNamed(LocationView.routeName,
              arguments: AddressArgument(
                type: (selectedAddress?.latitude ?? 0.0) == 0.0
                    ? ''
                    : 'updateAddress',
                latitude: selectedAddress?.latitude ?? 0.0,
                longitude: selectedAddress?.longitude ?? 0.0,
              ))
          .then((addresses) async {
        if (addresses != null && addresses is Addresses) {
          selectedAddress = addresses;
          //    debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(addresses.latitude, addresses.longitude);
        }
      });
    }
    /*if ((Singletons.I.pref.userData?.permissions?.location.notShared ?? false) || (Singletons.I.pref.userData?.permissions?.location.whileUsingApp ?? false)) {
      showDialog(
        context: context,
        builder: (context) {
          return AppDialog(
            title: "permission required",
            subTitle:
                "your location permission is ${(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) ? "not shared" : "beɘmz only"}. so you are not able to share location with posts. please change location permission if you want to share location.",
            positiveButton: AppDialogButton(
              label: context.l10n.cancel,
              onPressed: () => context.navigator.pop(),
            ),
            negativeButton: AppDialogButton(
              label: context.l10n.btnGoToSettings,
              onPressed: () {
                context.navigator.pop();
                context.navigator.pushNamed(RegisterStepThreeView.routeName).then((value) {
                  notifyListeners();
                });
              },
            ),
          );
        },
      );
    } else {
      if (addressController.text.isEmpty) {
        Navigator.of(context).pushNamed(LocationView.routeName, arguments: AddressArgument(type: '')).then((addresses) async {
          if (addresses != null && addresses is Addresses) {
            selectedAddress = addresses;
            debugPrint("address is ${addresses.toJson()}");
            getAddressFromLatLng(addresses.latitude, addresses.longitude);
          }
        });
      } else {
        Navigator.of(context)
            .pushNamed(LocationView.routeName,
                arguments: AddressArgument(
                  type: (selectedAddress?.latitude ?? 0.0) == 0.0 ? '' : 'updateAddress',
                  latitude: selectedAddress?.latitude ?? 0.0,
                  longitude: selectedAddress?.longitude ?? 0.0,
                ))
            .then((addresses) async {
          if (addresses != null && addresses is Addresses) {
            selectedAddress = addresses;
            debugPrint("address is ${addresses.toJson()}");
            getAddressFromLatLng(addresses.latitude, addresses.longitude);
          }
        });
      }
    }*/
  }

  getAddressFromLatLng(double? latitude, double? longitude) async {
    try {
      if (latitude == null && longitude == null) return;
      placeMarksAddress = await placemarkFromCoordinates(latitude!, longitude!);
      if (placeMarksAddress.isNullOrEmpty) {
        return;
      }
      // Log.debug("placeMarksAddress --> $placeMarksAddress");
      placeAddress = placeMarksAddress[0];
      //  Log.debug("placeAddress --> $placeAddress");
      // addressController.text = '${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}';
      addressController.text =
          "${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.isoCountryCode}";

      notifyListeners();
    } catch (e) {
      //  Log.debug('E : $e');
    }
  }

  Widget loadImage(MediaClass mediaPath) {
    if (((mediaPath.postUploadType == PostUploadType.image ||
                mediaPath.postUploadType == PostUploadType.networkImage) &&
            !mediaPath.imageOrVideoPath.isNullOrEmpty) ||
        ((mediaPath.postUploadType == PostUploadType.video ||
                mediaPath.postUploadType == PostUploadType.networkVideo) &&
            !mediaPath.thumbnail.isNullOrEmpty)) {
      switch (mediaPath.postUploadType) {
        case PostUploadType.image:
          return Image.file(
            height: 120,
            width: 120,
            File(mediaPath.imageOrVideoPath),
            fit: BoxFit.cover,
          );
        case PostUploadType.video:
          return Image.file(
              height: 120,
              width: 120,
              File(mediaPath.thumbnail!),
              fit: BoxFit.fill);
        case PostUploadType.networkImage:
          return FittedBox(
            child: Image.network(
              "${Singletons.I.environment.config.postImageVideo}${mediaPath.imageOrVideoPath}",
              height: 120,
              width: 120,
              fit: BoxFit.cover,
            ),
          );
        case PostUploadType.networkVideo:
          return Image.network(
            height: 120,
            width: 120,
            "${Singletons.I.environment.config.postVideoThumbnail}${mediaPath.thumbnail}",
            fit: BoxFit.cover,
          );
        case PostUploadType.none:
        default:
          return const AppImage.asset(AppImages.uploadImagePlaceholder);
      }
    } else {
      return const AppImage.asset(AppImages.uploadImagePlaceholder);
    }
  }

  double getGridHeight() {
    return (140 *
            (media.isEmpty
                    ? 1
                    : media.length % 3 == 0 &&
                            media.length > (feedLimitation?.noOfAttachment ?? 0)
                        ? (media.length / 3) + 1
                        : media.length / 3)
                .ceil())
        .toDouble();
  }

  void openNetworkImage(String userImage) {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => OpenImage(
              userImage:
                  "${Singletons.I.environment.config.postImageVideo}$userImage",
              isSocialPost: true,
            )));
  }

  void checkFieldValue() {
    print("i am  in the checkFieldValue button---------------------------------------------------------------------- ");
    if (titleController.text.trim().isEmpty &&
        descriptionController.text.trim().isEmpty &&
        media.isEmpty) {
          commonSnackBar(S.of(context).createPostValidation);
      
    } else {
      if (media.isNotEmpty) {
        uploadImageVideo();
        notifyListeners();
      } else {
        print("i am  in the create post button---------------------------------------------------------------------- ");
        createPost();
         notifyListeners();
      }
    }
  }
}

enum PostUploadType { image, video, networkImage, networkVideo, none }

class MediaClass {
  final String imageOrVideoPath;
  final PostUploadType postUploadType;
  String? thumbnail;

  MediaClass(
      {required this.imageOrVideoPath,
      required this.postUploadType,
      this.thumbnail});
}
