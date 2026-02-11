part of 'report_issue_view.dart';

class ReportIssueProvider extends BaseProvider {
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();

  ReportSubjectData? selectedSubject;
  String imageServerPath = "";
  List<dynamic> selectedFiles = [];

  TextEditingController messageController = TextEditingController();

  /*TextEditingController subjectController = TextEditingController();*/
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String imagePath = "";
  String videoPath = "";
  String videoImagePath = "";

  String selectedDocument = "";
  List<File> images = [];
  List<PlatformFile> files = [];
  List<String> uploadedImage = [];
  ReportTypeArgsModel reportTypeArgs;
  String filePath = "";

  List<ReportSubjectData> subjectTypeList = [];

  ReportIssueProvider(super.context, {required this.reportTypeArgs}) {
    //Log.debug("reportTypeArgs :${reportTypeArgs.reportToTypeId} ,${reportTypeArgs.reportId}");

    getSubjectType(subjectType: reportTypeArgs.reportToTypeId);
    files = [PlatformFile(name: "name", size: 0)];
  }

  void setSelectedSubject(ReportSubjectData val) {
    selectedSubject = val;
    //Log.debug("SelectedSubject: $selectedSubject");
    notifyListeners();
  }

  Future<void> getImage({required prefix.ImageSource imageSource}) async {
    final result = await FilePicker.platform
        .pickFiles(allowMultiple: true, type: FileType.image);

    for (var element in result!.files) {
      //Log.debug("Result Are ::- ${element.name}");
      files.add(element);
    }
    Navigator.of(context).pop(result.files);
    // uploadMultipleFile(result.files);
    /*  final pickedFile = await prefix.ImagePicker().pickMultiImage();

    if (pickedFile.isNotEmpty) {

      for (var element in pickedFile) {
        //Log.debug("Result are ::- ${element.path}");
        images.add(File(element.path));
        files.add(
          PlatformFile(name: element.path, size: 2),
        );
      }
      uploadMultipleFile(pickedFile,"getImage");
      notifyListeners();
    }*/
    /* selectedDocument = file.path;

    print("selectImagePath => $selectedDocument");

    if (file.path.isNotEmpty) {
      if (isFileSupported(file.path)) {
        if (isFileLarge(file.path)) {
          showLargeFileMessage(context);
        } else {
          uploadImage(path: selectedDocument);
        }
      } else {
        showUnsupportedFileMsg(context);
      }
    }*/
  }

  Future pickImageVideo() async {
    // FilePickerResult? result = await FilePicker.platform.pickFiles(
    //   type: FileType.custom,
    //   allowedExtensions: [/*'mpg', 'm4v', 'mkv', 'webm', 'avi', 'mp4', */ 'png', 'jpeg', 'jpg', 'octet-stream'],
    // );

    /*final result = await ImagePicker().pickImage(context);

    if (result != null) {
      // selectedDocument = result.files.single.path!;
      selectedDocument = result.path;

      var extensionName = selectedDocument.split(".").last;

      //Log.debug("extensionName :${selectedDocument}");
      //Log.debug("extensionName :$extensionName");

      if (extensionName == "png" || extensionName == "jpeg" || extensionName == "jpg") {
        uploadImage(path: selectedDocument ?? "");
      } else if (extensionName == "mpg" ||
          extensionName == "m4v" ||
          extensionName == "mkv" ||
          extensionName == "webm" ||
          extensionName == "avi" ||
          extensionName == "mp4") {
        int sizeInBytes = result.lengthSync();
        double sizeInMb = sizeInBytes / (1024 * 1024);

        Log.success("sizeInMb :$sizeInMb");
        if (sizeInMb < 10) {
          uploadVideo(path: selectedDocument ?? "");
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Not accept getter then 10 mb size.")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Not allow this file type")),
        );
      }
    }*/
  }

  // Future<void> uploadImage({required String path}) async {
  //   processData<dynamic>(
  //     _chatRepository.uploadImage(imagePath: path),
  //     onSuccess: (data) {
  //     //  Log.success("IMAGE UPLOAD RESPONSE :${jsonEncode(data)}");

  //       imagePath = data['image'];
  //       notifyListeners();
  //     },
  //     onFailure: (exception) {
  //       imagePath = "";
  //      // print('Data => $imagePath');
  //     },
  //   );
  // }

  // void uploadVideo({required String path}) {
  //   processData<VideoResponse>(
  //     _chatRepository.uploadVideo(videoPath: path),
  //     onSuccess: (data) {
  //     //  Log.success("VIDEO UPLOAD RESPONSE :${jsonEncode(data)}");
  //       videoImagePath = data.thumbnail;
  //       videoPath = data.video;

  //       notifyListeners();
  //     },
  //     onFailure: (exception) {
  //       videoImagePath = "";
  //       videoPath = "";
  //     //  print('Data => $videoImagePath');
  //     },
  //   );
  // }

  Future<void> pickFile({String? selectedDocsPath}) async {
    final result = await FilePicker.platform
        .pickFiles(allowMultiple: true, type: FileType.any);

    for (var element in result!.files) {
      //Log.debug("Result Are ::- ${element.name}");
      files.add(element);
    }
    // uploadMultipleFile(result.files);
    /*//Log.debug("GetSelectedDocs: ${result?.files.single.path}");
    if (result != null) {
      if (isFileSupported(result.files.single.path ?? "")) {
        if (isFileLarge(result.files.single.path ?? "")) {
          showLargeDocumentMessage();
        } else {
          filePath = result.files.single.path!;
          sendDocumentMessage(selectedDocsPath: (filePath ?? "").trim());
        }
      } else {
        showUnsupportedDocumentMsg();
      }
    } else {
      sendDocumentMessage(selectedDocsPath: selectedDocsPath ?? "");
    }*/
    Navigator.of(context).pop(result.files);
  }

  void showUnsupportedDocumentMsg() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("File not supported")),
    );
  }

  bool isFileLarge(String path) {
    int sizeInBytes = File(path).lengthSync();
    double sizeInMb = sizeInBytes / (1024 * 1024);
    return sizeInMb > 10;
  }

  bool isFileSupported(String path) {
    return (path.split("/").last.split(".").length) > 1;
  }

  void showLargeDocumentMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("File is too large")),
    );
  }

  // sendDocumentMessage({required String selectedDocsPath}) {
  //   processData<dynamic>(
  //     _chatRepository.uploadFile(filePath: selectedDocsPath),
  //     onSuccess: (data) {},
  //     onFailure: (exception) {},
  //   );
  // }

  void onPressed() async {
    var getOtpReq = GetOtpReq(
      username: {
        UserNameType.email.index.toString(): pref.userData?.email,
      },
      device: Platform.isAndroid ? 1 : 2,
      reason: ResendOtpType.forForgotPassword.name,
    );
    processData(_authRepository.getOtp(getOtpReq), onSuccess: (data) {
      var mobileData = MobileData(
          email: pref.userData?.email,
          loginOrSignUp: LoginSignUpVerify.email,
          userComeFrom: UserComeFrom.signup,
          isMobile: false);
      Navigator.of(context)
          .pushReplacementNamed(OtpVerifyView.routeName, arguments: mobileData);
    });
  }
  
  void submitReportAnIssue() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (formKey.currentState!.validate()) {
        Map<String, dynamic> map = {};

        switch (ReportToType.values.firstWhere(
            (element) => element.index == reportTypeArgs.reportToTypeId)) {
          case ReportToType.none:
            break;
          case ReportToType.common:
            break;
          case ReportToType.user:
            map['reportedUserId'] = reportTypeArgs.reportId;
            break;
          case ReportToType.business:
            map['businessId'] = reportTypeArgs.reportId;
            break;
          case ReportToType.group:
            map['groupId'] = reportTypeArgs.reportId;
            break;
          case ReportToType.post:
            map['postId'] = reportTypeArgs.reportId;
            break;
          case ReportToType.event:
            map['eventId'] = reportTypeArgs.reportId;
            break;
        }

        map['reportType'] = reportTypeArgs.reportToTypeId;
        map['subject'] = selectedSubject?.subject;
        map['message'] = messageController.text.trim();
        map['attachment'] = uploadedImage;
        if (imagePath.isNotEmpty) map['image'] = imagePath;
        if (videoPath.isNotEmpty) {
          map['video'] = {
            'url': videoPath,
            'thumbnail': videoImagePath,
          };
        }

        processData(
          _userRepository.reportAndIssue(data: map),
          onSuccess: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S
                    .of(context)
                    .thanksForYourSubmissionWeWillReviewAndAdviseAsap),
              ),
            );
            Navigator.pop(context);
          },
        );
      }
    }
  }

  Future<void> getSubjectType({required int subjectType}) async {
    processData<List<ReportSubjectData>>(
      _userRepository.reportAndIssueSubjectType(
        type: subjectType.toString(),
      ),
      onSuccess: (data) {
        //  Log.success("SUBJECT LIST :${jsonEncode(data)}");

        subjectTypeList = data
          ..insert(
              0,
              ReportSubjectData(
                  id: "0", reportType: 1, subject: "select subject"));
        selectedSubject = subjectTypeList.first;

        notifyListeners();
      },
    );
  }

  void deleteAttachment(int index) {
    files.removeAt(index);
    // selectedDocument = "";
    // imagePath = "";
    // videoPath = "";
    // videoImagePath = "";
    // filePath = "";
    notifyListeners();
  }

  /*openAttachment() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 26),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).uploadDocument,
                  style: context.textTheme.labelMedium?.copyWith(fontSize: 18),
                ),
                const Gap(20),
                const Divider(
                  thickness: 1,
                ),
                const Gap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.center,
                      child: InkWell(
                        onTap: () {
                          getImage(imageSource: prefix.ImageSource.gallery);
                          Navigator.pop(context);
                        },
                        child: Column(
                          children: [
                            CircleAvatar(
                              child: AppImage.asset(
                                AppImages.uploadImagePlaceholder,
                                color: context.colorScheme.surface,
                                height: 15,
                                width: 15,
                              ),
                            ),
                            const Gap(10),
                            Text(
                              S.of(context).image,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant),
                            )
                          ],
                        ),
                      ),
                    ),
                    const Gap(50),
                    Align(
                      alignment: AlignmentDirectional.center,
                      child: InkWell(
                        onTap: () {
                          pickFile();
                          Navigator.of(context).pop();
                        },
                        child: Column(
                          children: [
                            CircleAvatar(
                              child: AppImage.asset(
                                AppImages.document,
                                color: context.colorScheme.surface,
                                height: 15,
                                width: 15,
                              ),
                            ),
                            const Gap(10),
                            Text(
                              S.of(context).document,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }*/

  // Future<void> uploadMultipleImages() async {
  //   //Log.debug("Upload List are ::- ${uploadedImage.length}");
  //   for (var element in uploadedImage) {
  //     //Log.debug("Element are ::- $element");
  //   }
  //   // var uploadList = uploadImages.where((element) => element.toLowerCase().contains("/")).toList();
  //   // //Log.debug("Upload Image List are ::- ${uploadList.length}");
  //   final listFiles = await Future.wait(images.map(
  //     (e) {
  //       var mimeType = mime.lookupMimeType(e.path);

  //       return MultipartFile.fromFile(
  //         e.path,
  //         filename: e.path,
  //         contentType: mimeType == null ? null : MediaType.parse(mimeType),
  //       );
  //     },
  //   ));
  //   processData<List<String>>(
  //       _authRepository.uploadMultipleImage(file: listFiles),
  //       onSuccess: (data) {
  //     uploadedImage.addAll(data);
  //   });
  // }

  Future<void> uploadMultipleFile(List<PlatformFile> files) async {
    if (files.isNotEmpty) {
      var onlyFiles = List<PlatformFile>.from(files);
      //onlyFiles.removeAt(0);
      final listFiles = await Future.wait(onlyFiles.map((e) {
        String? minType;
        // if (e.extension!.toLowerCase() == "jpeg" || e.extension!.toLowerCase() == "png" || e.extension!.toLowerCase() == "jpg") {
        minType = mime.lookupMimeType(e.path ?? "");
        // }

        return MultipartFile.fromFile(
          e.path ?? "",
          filename: e.path?.split("/").last,
          contentType: minType == null ? null : MediaType.parse(minType),
        );
      }));

      processData<List<String>>(
          _authRepository.uploadMultipleFile(file: listFiles),
          onSuccess: (data) {
        uploadedImage.addAll(data);
      });
    }
    notifyListeners();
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
        child: DocumentPicker.builder(context, 0),
      ),
    );
    //Log.success("Result are :::- $result");
    if (result != null) {
      uploadMultipleFile(result);
      result.forEach((element) {
        files.add(element);
      });
    }
    notifyListeners();
  }
}

enum ReportToType {
  none,
  common,
  user,
  business,
  group,
  post,
  event,
  // socialMedia,
}
