part of 'chat_view.dart';

class ChatProvider extends BaseProvider {
  bool isRecording = false;
  var record = RecorderController();
  DateTime? startTime;

  static const double size = 55;

  final double lockerHeight = 200;
  double timerWidth = 0;
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  ///Contacts
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactEmailController = TextEditingController();
  ScrollController scrollController = ScrollController();
  GlobalKey<FormState> formKey = GlobalKey();
  Country country =
      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

  late Animation<double> buttonScaleAnimation;
  late Animation<double> timerAnimation;
  late Animation<double> lockerAnimation;
  Timer? timer;
  String recordDuration = "00:00";
  bool isLocked = false;
  bool showLottie = false;
  InboxDetails inboxDetails;

  // TextEditingController messageController = TextEditingController();
  GlobalKey<FlutterMentionsState> textFormFieldKey =
      GlobalKey<FlutterMentionsState>();
  FocusNode messageFocus = FocusNode();
  bool isOnline = false;
  bool isSelfTyping = false;
  bool isTyping = false;
  bool isLoading = false;
  bool isAttachmentSending = false;
  bool reachAtEnd = false;
  String? imagePath;
  bool flag = false;
  bool isLocationShare = false;
  double lat = 0;
  double long = 0;
  ValueNotifier<String?> audioFilePath = ValueNotifier('');
  ValueNotifier<String?> audioFileDuration = ValueNotifier('');
  ValueNotifier<bool> isConfirmation = ValueNotifier(false);
  ValueNotifier<bool> isScrollDownButtonVisible = ValueNotifier(false);
  List<Message> listMessages = <Message>[];
  List<Message> failMessagesList = <Message>[];
  List<Message> searchListMessages = <Message>[];
  bool isSearch = false;
  MediaFileModel selectedMediaFileModel =
      const MediaFileModel(selectedLocalFiles: [], tumbnailsList: [], type: '');
  List<ImageData> editMessageImageList = [];
  List<VideoData> editMessageVideoList = [];
  List<AudioData> editMessageAudioList = [];
  List<DocumentData> editMessageDocumentList = [];

  List<Map<String, dynamic>> allAdminAndMemberData = [];

  bool emojiShowing = false;
  Message? selectedReactionMessage;

  TextEditingController searchController = TextEditingController();

  late ChatUser chatUser;
  late UserData user;
  String? mediaServerPath;
  String? videoServerPath;
  String? audioServerPath;
  String? idImageServerPath;

  ///Copy Message
  bool isLongPress = false;
  bool isOnlyMessageCopy = true;
  bool isForward = false;
  bool isEdit = false;
  bool isDeleteForEveryOne = false;
  int selectedCount = 0;
  bool isSearchEnable = false;

  bool locationPermission = false;
  var longitude = 0.0;
  var latitude = 0.0;
  Timer? _timer;

  Message? editedMessage;

  bool isReply = false;

  // Message? replyMessage;
  ReplyData? replyMessage;

  // RecorderController waveController = RecorderController();

  List<PopupMenuData> popUpMenu = [];
  OtherUserDataResponse? otherDataResponse;

  //*Pagination helpers
  Completer<void> _completer = Completer();
  bool _isInProgress = false;
  bool get isInProgress => _isInProgress;

  ChatProvider(super.context, this.inboxDetails) {
    // Log.debug("GetInboxDetails: ${inboxDetails.toJson()}");
    chatUser = inboxDetails.user!;
    currentChatId = chatUser.id;
    user = pref.userData!;
    isOnline = inboxDetails.online ?? false;
    /*Timer.run(() async {
      await database.readAllMessagesByUser(inboxDetails.chatId, pref.userData!.id!);
    });*/
    getLocation();
    getMessages(isFromNew: true);
    getOtherUserProfile();
    Timer.run(() async {
      if (listMessages.length < 15) {
        await _fetchAndInsertMessages();
      }
      await _fetchAndInsertMessages(shouldFetchLatest: true);
      listMessages = removeDuplicateMessages(listMessages);
      goToBottom();
      notifyListeners();
    });
  }

//* Remove duplication in first data insert check
  List<Message> removeDuplicateMessages(List<Message> messages) {
    final uniqueMessages = <String, Message>{};

    for (var message in messages) {
      uniqueMessages[message.mId ?? ''] = message;
    }

    return uniqueMessages.values.toList();
  }

  getOtherUserProfile() {
    processData<OtherUserDataResponse>(
        _authRepository.getOtherUserProfile(chatUser.id),
        showLoading: false, onSuccess: (data) {
      otherDataResponse = data;
      notifyListeners();
    });
  }

  @override
  Future<void> onCreate() async {
    DateTime currentTime;
    //* Get the current UTC time and set it in the currentTime variable
    currentTime = await setCurrentTime();
    super.onCreate();
    database
        .readAllMessages(chatUser.id, inboxDetails.chatId,
            currentTime.millisecondsSinceEpoch)
        // .readAllMessages(chatUser.id, inboxDetails.chatId,
        //     DateTime.now().millisecondsSinceEpoch)
        .then((_) {
      popUpMenu = [
        PopupMenuData(
          id: 1,
          name: context.l10n.camera,
          image: AppImages.camera,
        ),
        PopupMenuData(
          id: 2,
          name: context.l10n.gallery,
          image: AppImages.gallery,
        ),
        PopupMenuData(
          id: 3,
          name: context.l10n.videos,
          image: AppImages.video,
        ),
        PopupMenuData(
          id: 4,
          name: context.l10n.audio,
          image: AppImages.music,
        ),
        PopupMenuData(
          id: 5,
          name: context.l10n.document,
          image: AppImages.document,
        ),
        PopupMenuData(
          id: 6,
          name: context.l10n.location,
          image: AppImages.locationIcon,
        ),
        PopupMenuData(
          id: 7,
          name: context.l10n.btnContacts,
          image: AppImages.myContacts,
        ),
      ];

      socket.emit("messageStatus", {
        "from": pref.userData?.id,
        "to": chatUser.id,
        "type": inboxDetails.type,
        "chatId": inboxDetails.chatId,
        "event": "readAllMessages",
        "time": currentTime.millisecondsSinceEpoch
        // "time": DateTime.now().millisecondsSinceEpoch
      });
    });
    listSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
  }

  // onTapButtonRecord(String filePath, String recordDuration) {
  //   print(
  //       "onTapButtonRecordonTapButtonRecordonTapButtonRecordonTapButtonRecord");
  //   timer?.cancel();
  //   record.dispose();
  //   isLocked = false;
  //   isConfirmation.value = false;
  //   // Log.debug("isLocked :: $isLocked");
  //   // Log.debug("GetFilePath $filePath");
  //   // Log.debug("GetRecordDuration: $recordDuration");
  //   sendAudioMessage(
  //       selectedAudioPaths: [filePath.trim()],
  //       msgType: MessageType.voice.index,
  //       duration: recordDuration);
  //   notifyListeners();
  // }
  Future<void> onTapButtonRecord(
      String filePath, String voiceDuration, String chat) async {
    goToBottom();
    timer?.cancel();

    record.dispose();
    //* Fix incorrect duration issue
    recordDuration = "00:00";
    isLocked = false;
    isConfirmation.value = false;
    //  Log.debug("isLocked :: $isLocked");
    //  Log.debug("GetFilePath $filePath");
    sendAudioMessage(
        selectedAudioPaths: [filePath.trim()],
        msgType: MessageType.voice.index,
        duration: voiceDuration,
        chat: chat);
    notifyListeners();
  }

  onAudioCancel() {
    //* Cancel the timer of audio file
    timer?.cancel();
    //* Clear recorded file
    record.dispose();
    //* Fix incorrect duration issue
    recordDuration = "00:00";
    isLocked = false;
    isConfirmation.value = false;

    notifyListeners();
  }

  // Future<void> getImage({required prefix.ImageSource imageSource}) async {
  //   XFile? pickFile = await prefix.ImagePicker().pickImage(source: imageSource);
  //   File file = File(pickFile!.path);
  //   selectImagePath = file.path;

  //   //  print("selectImagePath => $selectImagePath");

  //   /*Timer(const Duration(milliseconds: 300), () {
  //     var controller = PrimaryScrollController.of(context);
  //     controller?.let((it) {
  //       controller.animateTo(
  //         controller.position.maxScrollExtent,
  //         duration: const Duration(milliseconds: 300),
  //         curve: Curves.easeIn,
  //       );
  //     });
  //   });*/

  //   if (file.path.isNotEmpty) {
  //     if (isFileSupported(file.path)) {
  //       if (isFileLarge(file.path,
  //           maxMb: (pref.limitationData?.chats?.images ?? "5").toInt())) {
  //         showLargeFileMessage(context,
  //             maxMb: (pref.limitationData?.chats?.images ?? "5").toInt());
  //       } else {
  //         onSelectImage(file);
  //       }
  //     } else {
  //       showUnsupportedFileMsg(context);
  //     }
  //   }
  // }

  //* Set that the data of both the chat user and the current user are available for processing mentions
  void setUserData() {
    allAdminAndMemberData.add({
      "display": chatUser.name,
      // "userName": 'userName',
      "id": chatUser.id,
      "photo": chatUser.image,
    });
    if (pref.userData != null) {
      allAdminAndMemberData.add({
        "display": pref.userData?.fullName ?? '',
        "userName": pref.userData?.userName ?? '',
        "id": pref.userData?.id ?? '',
        "photo": pref.userData?.userImage,
      });
    }
  }

  Future<void> getImage({required prefix.ImageSource imageSource}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    List<XFile>? pickedFiles;
    goToBottom();

    if (imageSource == prefix.ImageSource.gallery) {
      pickedFiles =
          await prefix.ImagePicker().pickMultiImage(); // For multiple selection
    } else {
      // Handle single image selection from camera
      XFile? pickedFile = await prefix.ImagePicker()
          .pickImage(source: imageSource, imageQuality: 50);
      if (pickedFile != null) {
        pickedFiles = [pickedFile];
      }
    }

    if (pickedFiles != null && pickedFiles.isNotEmpty) {
      List<File> files = pickedFiles.map((xFile) => File(xFile.path)).toList();
      List<File> validFiles = [];

      for (File file in files) {
        if (file.path.isNotEmpty) {
          if (isFileSupported(file.path)) {
            if (isFileLarge(file.path,
                maxMb: (pref.limitationData?.chats?.images ?? "5").toInt())) {
              // ignore: use_build_context_synchronously
              showLargeFileMessage(context,
                  maxMb: (pref.limitationData?.chats?.images ?? "5").toInt());
            } else {
              validFiles.add(file); // Collect valid files to upload later
            }
          } else {
            // ignore: use_build_context_synchronously
            showUnsupportedFileMsg(context);
          }
        }
      }

      if (validFiles.isNotEmpty) {
        selectedMediaFileModel = MediaFileModel(
            selectedLocalFiles: validFiles.map((e) => e.path).toList(),
            tumbnailsList: const [],
            type: 'image');
        notifyListeners();
        // onSelectImage(validFiles); // Upload all valid files at once
      }
    }
  }

  // void onRecordVideoTap({required prefix.ImageSource videoSource}) async {
  //   final videoRecord =
  //       await prefix.ImagePicker().pickVideo(source: videoSource);

  //   if (videoRecord == null) {
  //     return; // Handle potential user cancellation or error
  //   }

  //   final fileName = await VideoThumbnail.thumbnailFile(
  //     video: videoRecord.path,
  //     thumbnailPath: Platform.isIOS
  //         ? (await path_provider.getApplicationDocumentsDirectory()).path
  //         : (await path_provider.getExternalStorageDirectory())!.path,
  //     imageFormat: ImageFormat.JPEG,
  //     maxHeight: 64,
  //     quality: 100,
  //   );

  //   if (videoRecord!.path!.isNotEmpty) {
  //     if (isFileSupported(videoRecord.path!)) {
  //       if (isFileLarge(videoRecord.path!,
  //           maxMb: (pref.limitationData?.chats?.video ?? "5").toInt())) {
  //         showLargeFileMessage(context,
  //             maxMb: (pref.limitationData?.chats?.video ?? "5").toInt());
  //       } else {
  //         onSelectVideo(videoRecord.path!, fileName.toString());
  //       }
  //     } else {
  //       showUnsupportedFileMsg(context);
  //     }
  //   }
  //   notifyListeners();
  // }

  void onRecordVideoTap({required prefix.ImageSource videoSource}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    goToBottom();
    if (videoSource == prefix.ImageSource.camera) {
      // Single video recording
      final videoRecord =
          await prefix.ImagePicker().pickVideo(source: videoSource);

      if (videoRecord == null) {
        return; // Handle potential user cancellation or error
      }

      final fileName = await VideoThumbnail.thumbnailFile(
        video: videoRecord.path,
        thumbnailPath: Platform.isIOS
            ? (await path_provider.getApplicationDocumentsDirectory()).path
            : (await path_provider.getExternalStorageDirectory())!.path,
        imageFormat: ImageFormat.JPEG,
        maxHeight: 64,
        quality: 100,
      );

      if (videoRecord.path.isNotEmpty) {
        if (isFileSupported(videoRecord.path)) {
          if (isFileLarge(videoRecord.path,
              maxMb: (pref.limitationData?.chats?.video ?? "5").toInt())) {
            showLargeFileMessage(context,
                maxMb: (pref.limitationData?.chats?.video ?? "5").toInt());
          } else {
            selectedMediaFileModel = MediaFileModel(
                selectedLocalFiles: [videoRecord.path],
                tumbnailsList: [fileName ?? ''],
                type: 'video');
            notifyListeners();
            // await onSelectVideo([videoRecord.path], [fileName ?? '']);
          }
        } else {
          showUnsupportedFileMsg(context);
        }
      }
      notifyListeners();
    } else if (videoSource == prefix.ImageSource.gallery) {
      // Multiple video selection
      final result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        allowMultiple: true,
      );

      if (result == null || result.files.isEmpty) {
        return; // Handle potential user cancellation or error
      }

      List<String> videoPaths = [];
      List<String> thumbnails = [];

      for (final file in result.files) {
        final videoPath = file.path!;
        final thumb = await generateThumbnail(videoPath);

        if (videoPath.isNotEmpty) {
          if (isFileSupported(videoPath)) {
            if (isFileLarge(videoPath,
                maxMb: (pref.limitationData?.chats?.video ?? "5").toInt())) {
              showLargeFileMessage(context,
                  maxMb: (pref.limitationData?.chats?.video ?? "5").toInt());
            } else {
              videoPaths.add(videoPath);
              thumbnails.add(thumb);
            }
          } else {
            showUnsupportedFileMsg(context);
          }
        }
      }

      if (videoPaths.isNotEmpty) {
        selectedMediaFileModel = MediaFileModel(
            selectedLocalFiles: videoPaths,
            tumbnailsList: thumbnails,
            type: 'video');
        notifyListeners();
        // await onSelectVideo(videoPaths, thumbnails);
      }
    }
  }

  Future<String> generateThumbnail(String videoPath) async {
    return await VideoThumbnail.thumbnailFile(
          video: videoPath,
          thumbnailPath: Platform.isIOS
              ? (await path_provider.getApplicationDocumentsDirectory()).path
              : (await path_provider.getExternalStorageDirectory())!.path,
          imageFormat: ImageFormat.JPEG,
          maxHeight: 64,
          quality: 100,
        ) ??
        '';
  }

  // void onRecordVideoTap({required prefix.ImageSource videoSource}) async {
  //   final videoRecord =
  //       await prefix.ImagePicker().pickVideo(source: videoSource);

  //      MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //     videoRecord!.path,
  //     quality: VideoQuality.LowQuality,
  //     deleteOrigin: false,
  //     includeAudio: true,
  //   );

  //   final fileName = await VideoThumbnail.thumbnailFile(
  //     video: mediaInfo!.path!,
  //     // thumbnailPath: (await path_provider.getExternalStorageDirectory())!.path,
  //     thumbnailPath: Platform.isIOS
  //         ? (await path_provider.getApplicationDocumentsDirectory()).path
  //         : (await path_provider.getExternalStorageDirectory())!.path,
  //     imageFormat: ImageFormat.JPEG,
  //     maxHeight: 64,
  //     quality: 100,
  //   );
  //   if (mediaInfo.path!.isNotEmpty) {
  //     if (isFileSupported(mediaInfo.path!)) {
  //       if (isFileLarge(mediaInfo.path!,
  //           maxMb: (pref.limitationData?.chats?.video ?? "5").toInt())) {
  //         showLargeFileMessage(context,
  //             maxMb: (pref.limitationData?.chats?.video ?? "5").toInt());
  //       } else {
  //         onSelectVideo(mediaInfo.path!, fileName.toString());
  //       }
  //     } else {
  //       showUnsupportedFileMsg(context);
  //     }
  //   }
  //   notifyListeners();
  // }
//  void onRecordVideoTap({required prefix.ImageSource videoSource}) async {
//     final videoRecord =
//         await prefix.ImagePicker().pickVideo(source: videoSource);

//     final fileName = await VideoThumbnail.thumbnailFile(
//       video: videoRecord!.path,
//       // thumbnailPath: (await path_provider.getExternalStorageDirectory())!.path,
//       thumbnailPath: Platform.isIOS
//           ? (await path_provider.getApplicationDocumentsDirectory()).path
//           : (await path_provider.getExternalStorageDirectory())!.path,
//       imageFormat: ImageFormat.JPEG,
//       maxHeight: 64,
//       quality: 100,
//     );
//     if (videoRecord.path.isNotEmpty) {
//       if (isFileSupported(videoRecord.path)) {
//         if (isFileLarge(videoRecord.path,
//             maxMb: (pref.limitationData?.chats?.video ?? "5").toInt())) {
//           showLargeFileMessage(context,
//               maxMb: (pref.limitationData?.chats?.video ?? "5").toInt());
//         } else {
//           onSelectVideo(videoRecord.path, fileName.toString());
//         }
//       } else {
//         showUnsupportedFileMsg(context);
//       }
//     }
//     notifyListeners();
//   }

  void onStartRecording(String min, String sec) {
    recordDuration = "$min:$sec";
    // Log.debug("recordDuration :: $recordDuration");
    notifyListeners();
  }

  //* This method scrolls the chat view to the bottom.
  Future<void> goToBottom() async {
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.minScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> onTapLongPress() async {
    if (await RecorderController().checkPermission()) {
      isRecording = true;
      record = RecorderController();
      // var audioPath = "${(await getExternalStorageDirectory())!.path}/audio_${DateTime.now().millisecondsSinceEpoch}"
      //     ".mp3";
      var audioPath = Platform.isIOS
          ? "${(await path_provider.getTemporaryDirectory()).path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a"
          : "${(await path_provider.getExternalStorageDirectory())!.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a";

      //* Start recording
      record.record(
        // RecordConfig(
        //   encoder: Platform.isIOS ? AudioEncoder.aacLc : AudioEncoder.wav,
        // ),
        path: audioPath,
      );
      //* Fix incorrect duration issue
      startTime = DateTime.now();
      recordDuration = "00:00";
      timer = Timer.periodic(const Duration(seconds: 1), (_) {
        final duration = DateTime.now().difference(startTime!);
        final minDur = duration.inMinutes;
        final secDur = duration.inSeconds % 60;

        String min = minDur < 10 ? "0$minDur" : minDur.toString();
        String sec = secDur < 10 ? "0$secDur" : secDur.toString();

        onStartRecording(min, sec);
        notifyListeners();
      });

      // Verify if file exists
      Future.delayed(const Duration(seconds: 1), () async {
        if (await File(audioPath).exists()) {
          print(
              "=========----=+++++----==++_=> File exists at path: $audioPath");
        } else {
          print(
              "=========----=+++++----==++_=> File does not exist at path: $audioPath");
        }
      });
    }
  }

  Future<void> _onBusEvent(BusEvent event) async {
    //event.data);
    print(
        "${event.data}-----------tttttetwruwyerteuwyrteuwyrteuwyrteuwyrteuwyrteuyrteuwyt-------------");
    switch (event.tag) {
      case "updateProfile":
        var user = event.data as ChatUser;
        if (user.id == chatUser.id) {
          chatUser = user;
          notifyListeners();
        }
        break;
      case "message":
        print(
            "GetMessageEventFromChat7777777777777-------------------------------------------------------------------------------");
        var message = event.data as Message;

        if (chatUser.id == message.senderId &&
            message.convType == ConvType.user.index + 1) {
          // await database.enableChat(message.senderId!);
          // Log.debug("GetMessageEventFromChatReadMessage: ${message.id}");
          await database.readMessage({"mId": message.id});
          print(
              "${message.message},ttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttttt");
          listMessages.add(message);
          listMessages =
              List<Message>.from(listMessages.distinctBy((u) => u.id).toList());
          print(
              "${listMessages},listsssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss");
          notifyListeners();

          PrimaryScrollController.of(context).animateTo(0,
              duration: const Duration(milliseconds: 300), curve: Curves.ease);

          DateTime currentTime;
          //* Get the current UTC time and set it in the currentTime variable
          currentTime = await setCurrentTime();

          socket.emit("messageStatus", {
            "to": chatUser.id,
            "from": pref.userData?.id,
            "type": inboxDetails.type,
            "event": "readAllMessages",
            // "event": "readMessage",
            "chatId": inboxDetails.chatId,
            "mId": message.id,
            "time": currentTime.millisecondsSinceEpoch
          });
        }
        break;
      case "editMessage":
        List<Message> messag = [];

        var message = event.data as Message;

        messag.add(message);
        print("777777777777777777777777777${message}");
        //   inspect(messag);
        var messageIndex =
            listMessages.indexWhere((element) => element.id == message.id);

        Log.debug("EditMessageFire: $messageIndex, ${message.message}");
        print(
            "${message.message}-----------messageIndexmessageIndexmessageIndexmessageIndex-------------");
        if (messageIndex != -1) {
          print("Ckeckmessagegourav");
          updateEditMessage(
              messageIndex: messageIndex,
              editMessageString: message.message ?? "");
        }
        break;
      case "reactionMessage":
        var message = event.data as Message;
        var messageIndex =
            listMessages.indexWhere((element) => element.id == message.id);
        // Log.debug("ReactionMessageFire: $messageIndex, ${message.message}");

        if (messageIndex != -1) {
          listMessages[messageIndex] = message;
          await database.readMessage({"mId": message.id});
          notifyListeners();
        }
        break;
      case "deleteMessage":
        var message = event.data as Message;
        updateDeleteMessage(message: message);
        break;
      case "online":
        var status = event.data["status"];
        var userId = event.data["from"];

        if (userId == chatUser.id) {
          isOnline = status == 1;
        }
        notifyListeners();
        break;
      case "typing":
        var status = event.data["status"];
        var userId = event.data["from"];

        if (userId == chatUser.id) {
          isTyping = status == 1;
        }
        notifyListeners();
        break;
      case "readAllMessages":
        getMessages();
        break;
      /*case "readAllMessagesFromOfflineSync":
        await database.readAllMessages(chatUser.id, inboxDetails.chatId, DateTime.now().millisecondsSinceEpoch);
        getMessages();
        break;*/
      case "readMessage":
        Log.error("readMessage chat:::");
        var mId = event.data["mId"];

        var messageList = List<Message>.from(listMessages);
        var index = messageList.indexWhere((element) {
          return element.id == mId;
        });

        if (index != -1) {
          var readDetails = messageList[index].readDetails ?? {};
          readDetails[chatUser.id] = event.data["time"];

          var chat = messageList[index].copyWith(
              readStatus: const drift.Value(3),
              readDetails: drift.Value(readDetails));
          messageList
            ..removeAt(index)
            ..insert(index, chat);

          listMessages = messageList;
          // searchListMessages = listMessages;

          notifyListeners();
        }
        break;
      case "delivered":
        var mId = event.data["mId"];
        var messageList = List<Message>.from(listMessages);
        var index = messageList.indexWhere(
            (element) => element.id == mId && element.readStatus! < 2);

        if (index != -1) {
          var deliveryDetails = messageList[index].deliveryDetails ?? {};
          deliveryDetails[chatUser.id] = event.data["time"];

          var chat = messageList[index].copyWith(
              readStatus: const drift.Value(2),
              deliveryDetails: drift.Value(deliveryDetails));

          messageList
            ..removeAt(index)
            ..insert(index, chat);

          listMessages = messageList;
          print(
              "${listMessages},llllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllll");
          isOnline = true;
          // searchListMessages = listMessages;

          notifyListeners();
          break;
        }
        break;
      case "blockUnblock":
      case "blockUnblockUpdate":
        inboxDetails.blockedByThem = event.data["status"];
        notifyListeners();
        break;
      case AppConstants.sendFailMessage:
        getMessages();
        break;
    }
  }

  @override
  void dispose() {
    changeReadStatus();
    chatUser = ChatUser(id: "", name: "");
    // notifyListeners();
    super.dispose();
  }

  Future<void> onScrollToEnd() async {}

  onChangeValue(value) {
    // value.isEmpty ? !flag : flag;
    // notifyListeners();

    if (value != null && value.length > 0) {
      isSelfTyping = true;
      sendTyping(1);
    } else {
      isSelfTyping = false;
      isLocationShare = false;
      sendTyping(0);
    }
    Future.delayed(const Duration(seconds: 3), () {
      if (isSelfTyping) {
        isSelfTyping = (textFormFieldKey.currentState?.controller?.text ?? '')
            .trim()
            .isNotEmpty;
      }
      sendTyping(0);
    });

    notifyListeners();
  }

  //* Function to format mentions and collect mentioned user IDs
  String formatMentions(String text, List<Map<String, dynamic>> usersList,
      List<Map<String, dynamic>> mentionedUserIds) {
    //* Create a regular expression to match @mentions followed by a space or end of line
    RegExp mentionRegex = RegExp(r'@(\w+(?:\s\w+)*)(?=\s|$)');

    //* Use a list to build the formatted message
    List<String> formattedParts = [];
    int lastIndex = 0;

    //* Replace mentions with formatted text
    mentionRegex.allMatches(text).forEach((match) {
      //* Add text before the mention
      formattedParts.add(text.substring(lastIndex, match.start));

      String mention = match.group(1) ?? '';
      print('========_++_+_++++ > mention : $mention');
      var user = usersList.firstWhere(
        (user) => user['display']?.toLowerCase() == mention.toLowerCase(),
        orElse: () => {},
      );
      print('========_++_+_++++ > user : $user');
      if (user.isNotEmpty) {
        print('========_++_+_++++ > Add ');
        formattedParts.add('<: ${user['display']}>');
        // Add user ID to mentionedUserIds list
        mentionedUserIds.add({'userId': user['id']});
      } else {
        print('========_++_+_++++ > Else ');
        formattedParts.add('@$mention'); //* Return original if user not found
      }

      lastIndex = match.end;
    });

    //* Add remaining text after the last mention
    formattedParts.add(text.substring(lastIndex));

    print('========_++_+_++++ > formattedParts: $formattedParts');
    return formattedParts.join('');
  }

  String replaceUserNames(String message, List<Map<String, dynamic>> userNames,
      List<Map<String, dynamic>> mentionedUserIds) {
    //* Create a set to track mentioned user IDs, ensuring type safety
    Set<String> mentionedUserIdsSet =
        mentionedUserIds.map((user) => user['userId'] as String).toSet();

    //* Loop through each userName map in the userNames list
    for (Map<String, dynamic> userName in userNames) {
      //* Escape any special characters in the display name for RegExp
      String escapedUserName = RegExp.escape(userName['display']);
      //* Create a regular expression pattern to find the mention
      RegExp userNamePattern = RegExp('@$escapedUserName');

      //* Check if the userNamePattern is found in the message
      if (userNamePattern.hasMatch(message)) {
        //* Replace occurrences of the display name in the message with the formatted mention
        message =
            message.replaceAll(userNamePattern, '<:${userName['display']}>');

        //* Add the user ID to the mentionedUserIds list if not already present
        String userId = userName['id'] as String;
        String? fullName = userName['display'];
        String? username = userName['userName'];
        if (!mentionedUserIdsSet.contains(userId)) {
          mentionedUserIds.add({
            'userId': userId,
            'fullName': fullName,
            'userName': username,
          });
          mentionedUserIdsSet.add(userId);
        }
      }
    }
    return message;
  }

  void onSendMessageButtonTap() async {
    DateTime currentTime;
    //* Get the current UTC time and set it in the currentTime variable
    currentTime = await setCurrentTime();

    goToBottom();

    String messageText =
        (textFormFieldKey.currentState?.controller?.text ?? '').trim();

    print(
        '========_++_+_++++ > ${(textFormFieldKey.currentState?.controller?.text ?? '').trim()}');
    //* List to hold mentioned user IDs
    List<Map<String, dynamic>> mentionedUserIds = [];

    //* Format the message with mentions
    messageText =
        replaceUserNames(messageText, allAdminAndMemberData, mentionedUserIds);

    print('========_++_+_++++ > $messageText');
    print('========_++_+_++++ > Mentioned User IDs: $mentionedUserIds');

    if (messageText.isNotEmpty ||
        selectedMediaFileModel.selectedLocalFiles.isNotEmpty) {
      if (isEdit) {
        //* Check if the edited message is the same as the original message
        if (editedMessage?.message != messageText) {
          sendEditMessage();
        } else {
          isEdit = false;
          textFormFieldKey.currentState?.controller?.clear();
        }
        return;
      } else if (selectedMediaFileModel.selectedLocalFiles.isNotEmpty &&
          selectedMediaFileModel.type == 'image') {
        onSelectImage(
            selectedMediaFileModel.selectedLocalFiles
                .map((e) => File(e))
                .toList(),
            chat: messageText.trim());
      } else if (selectedMediaFileModel.selectedLocalFiles.isNotEmpty &&
          selectedMediaFileModel.type == 'video') {
        onSelectVideo(selectedMediaFileModel.selectedLocalFiles,
            selectedMediaFileModel.tumbnailsList,
            chat: messageText.trim());
      } else if (selectedMediaFileModel.selectedLocalFiles.isNotEmpty &&
          selectedMediaFileModel.type == 'audio') {
        sendAudioMessage(
            selectedAudioPaths: selectedMediaFileModel.selectedLocalFiles,
            chat: messageText.trim());
      } else if (selectedMediaFileModel.selectedLocalFiles.isNotEmpty &&
          selectedMediaFileModel.type == 'document') {
        sendDocumentMessage(
            selectedDocsPaths: selectedMediaFileModel.selectedLocalFiles,
            chat: messageText.trim());
      } else {
        print("else conditionsssssssssssssssssssssssssssssssssssss");
        Message message;
        var id = const Uuid().v4();
        message = Message(
          id: id,
          mId: id,
          message: isLocationShare ? getLocationJson() : messageText.trim(),
          chatId: inboxDetails.chatId,
          msgType: isLocationShare
              ? MessageType.location.index + 1
              : MessageType.text.index + 1,
          convType: ConvType.user.index + 1,
          readStatus: ReadStatus.pending.index,
          deletedStatus: 0,
          senderId: pref.userData?.id,
          // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
          geoTag: getGeoTagLocation(),
          receiverId: chatUser.id,
          createdDate: currentTime,
          updatedDate: currentTime,
          // createdDate: DateTime.now(),
          // updatedDate: DateTime.now(),
          userName: pref.userData?.fullName,
          mentionedUser: mentionedUserIds,
          userPhoto: getUserPhoto(),
          replyMessage: isReply ? await getReplyMessage() : null,
          readDetails: {chatUser.id: null},
          deliveryDetails: {chatUser.id: null},
        );
        print(message);
        print("gggggggggggggggggggggggggggggggggggggggggggg");
        //   Log.success("onsendmessagebuttontap->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: $message");
        addAndSendMessage(message);
      }
      sendTyping(0);
    }
  }

  void addAndSendMessage(Message message) {
    print(
        "addAndSendMessage->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: $message");
    listMessages.add(message);
    clearMessage();
    isLocationShare = false;
    isReply = false;
    notifyListeners();
    // database.insertMessage(message);
    sendMessage(message);
  }

  void sendMessage(Message message) {
    isLocationShare = false;
    notifyListeners();
    socket.emitWithAck("message", data: message.toJson(),
        handler: (data) async {
      print(
          "ACK_MESSAGE->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: $data");
      message = message.copyWith(
          readStatus: drift.Value(ReadStatus.sent.index),
          messageId: drift.Value(data['messageId']));
      var index =
          listMessages.indexWhere((element) => element.id == message.id);
      listMessages[index] = message;
      await database.insertMessage(message);
      //* unnecessary clear the message
      // clearMessage();
      if (failMessagesList.isNotEmpty) {
        if (failMessagesList.last.mId == message.mId) {
          failMessagesList = [];
        }
      }
      notifyListeners();
    });
  }

//* Pagination function to get the list of messages
  Future<void> addDataToLocalPagination(Message lastMessage) async {
    if (_isInProgress) {
      print('Function is already in progress. Skipping this call.');
      return; // Exit early if the function is already in progress
    }

    if (_completer.isCompleted) {
      _completer = Completer();
    }

    _isInProgress = true; // Mark the function as in progress

    socket.emitWithAck('getMessagesByLastId', data: {
      "userId": pref.userData?.id,
      "receiverId": pref.userData?.id == lastMessage.senderId
          ? lastMessage.receiverId
          : lastMessage.senderId,
      'lastId': lastMessage.messageId
    }, handler: (mData) async {
      print('======got it: ${mData}');
      for (var j = 0; j < mData.length; j++) {
        if (mData[j]["geoTag"] is GeoTag) {
          mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
        } else if (mData[j]["geoTag"] != null) {
          mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
        }

        if (mData[j]["reaction"] != null) {
          print("In Inner Reaction--------------------------");
          mData[j]["reaction"] = (mData[j]["reaction"] as List)
              .map((e) => ReactionData.fromJson(e))
              .toList();
        }

        // if (mData[j]["replyMessage"] is ReplyData) {
        //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
        // } else if (mData[j]["replyMessage"] != null) {
        //   mData[j]["replyMessage"] =
        //       ReplyData.fromJson(mData[j]["replyMessage"]);
        // }
        if (mData[j]["replyMessage"] != null) {
          // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
          if (mData[j]["replyMessage"] is Map &&
              mData[j]["replyMessage"].containsKey("message") &&
              mData[j]["replyMessage"]["message"] is Map &&
              mData[j]["replyMessage"]["message"].containsKey("message")) {
            // Extract the innermost 'message' object
            mData[j]["replyMessage"]["message"] =
                mData[j]["replyMessage"]["message"]["message"];
          }

          // Convert the 'replyMessage' to a ReplyData object if it's not already
          if (mData[j]["replyMessage"] is Map) {
            mData[j]["replyMessage"] =
                ReplyData.fromJson(mData[j]["replyMessage"]);
          } else if (mData[j]["replyMessage"] is ReplyData) {
            mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
          }
        }

        if (mData[j]["id"] == null) {
          mData[j]["id"] = mData[j]["mId"];
        } else if (mData[j]["mId"] == null) {
          mData[j]["mId"] = mData[j]["id"];
        }

        mData[j]['messageId'] = mData[j]['_id'];
        Message message = Message.fromJson(mData[j])
            .copyWith(readStatus: drift.Value(ReadStatus.deliver.index));
        await database.insertMessage(message);
        listMessages.insert(0, message);
      }
      listMessages.toSet().toList();
      notifyListeners();
      _completer.complete(); // Mark the operation as complete
      _isInProgress = false; // Mark the function as no longer in progress
    });

    return _completer.future; // Wait until the completer is completed
  }

  Future<void> _fetchAndInsertMessages({bool shouldFetchLatest = false}) async {
    final completer = Completer<void>();
    if (!shouldFetchLatest && !_isInProgress) {
      _isInProgress = true;
    }
    var lastMessageId =
        await database.getLastRecentMessageByConversationIDForPersonal(
      pref.userData?.id ?? '',
      (pref.userData?.id == inboxDetails.receiverId
              ? inboxDetails.senderId
              : inboxDetails.receiverId) ??
          '',
    );
    print('LAST MESSAGE ID : $lastMessageId');
    if (lastMessageId?.messageId != null || !shouldFetchLatest) {
      socket.emitWithAck(
          shouldFetchLatest
              ? 'getUnreadMessagesByLastId'
              : 'getMessagesByLastId',
          data: {
            "userId": pref.userData?.id,
            "receiverId": pref.userData?.id == inboxDetails.receiverId
                ? inboxDetails.senderId
                : inboxDetails.receiverId,
            "lastId": lastMessageId?.messageId
          }, handler: (mData) async {
        Log.debug(
            '==============>>>> > > >Event : ${shouldFetchLatest ? 'getUnreadMessagesByLastId' : 'getMessagesByLastId'} :: REsponse: $mData');
        if (shouldFetchLatest) {
          mData = List.from(mData.reversed);
        }
        for (var j = 0; j < mData.length; j++) {
          if (mData[j]["geoTag"] is GeoTag) {
            mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
          } else if (mData[j]["geoTag"] != null) {
            mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
          }

          if (mData[j]["reaction"] != null) {
            mData[j]["reaction"] = (mData[j]["reaction"] as List)
                .map((e) => ReactionData.fromJson(e))
                .toList();
          }

          // if (mData[j]["replyMessage"] is ReplyData) {
          //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
          // } else if (mData[j]["replyMessage"] != null) {
          //   mData[j]["replyMessage"] =
          //       ReplyData.fromJson(mData[j]["replyMessage"]);
          // }
          if (mData[j]["replyMessage"] != null) {
            // Check if the 'replyMessage' contains a nested 'message' inside another 'message'
            if (mData[j]["replyMessage"] is Map &&
                mData[j]["replyMessage"].containsKey("message") &&
                mData[j]["replyMessage"]["message"] is Map &&
                mData[j]["replyMessage"]["message"].containsKey("message")) {
              // Extract the innermost 'message' object
              mData[j]["replyMessage"]["message"] =
                  mData[j]["replyMessage"]["message"]["message"];
            }

            // Convert the 'replyMessage' to a ReplyData object if it's not already
            if (mData[j]["replyMessage"] is Map) {
              mData[j]["replyMessage"] =
                  ReplyData.fromJson(mData[j]["replyMessage"]);
            } else if (mData[j]["replyMessage"] is ReplyData) {
              mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
            }
          }

          if (mData[j]["id"] == null) {
            mData[j]["id"] = mData[j]["mId"];
          } else if (mData[j]["mId"] == null) {
            mData[j]["mId"] = mData[j]["id"];
          }

          mData[j]['messageId'] = mData[j]['_id'];
          Message message = Message.fromJson(mData[j]);
          // await _insertChatMessage(message);
          await database.insertMessage(message);
          if (shouldFetchLatest) {
            listMessages.add(message);
          } else {
            listMessages.insert(0, message);
          }
        }
        listMessages.toSet().toList();
        if (!shouldFetchLatest && _isInProgress) {
          _isInProgress = false;
        }
        completer.complete();
      });
    } else {
      if (!shouldFetchLatest && _isInProgress) {
        _isInProgress = false;
      }
      completer.complete();
    }

    return completer.future;
  }

  void getMessages({bool isFromNew = false}) async {
    listMessages.clear();
    var list = await database.getMessages(pref.userData!.id!, chatUser.id);
    list = List<Message>.from(list
        .where((element) => element.msgType != MessageType.clearChat.index + 1)
        .toList());
    listMessages = list;
    print(
        "ChatDetailViewProvider.getMessagesuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuu: ${list.length}");
    notifyListeners();
    // getContacts();
    if (isFromNew) {
      getContacts();
      sendFailMessage();
    }
  }

  sendFailMessage() {
    failMessagesList = List<Message>.from(listMessages.where((element) =>
        element.senderId == pref.userData?.id &&
        (element.readStatus == ReadStatus.fail.index ||
            element.readStatus == ReadStatus.pending.index) &&
        (element.msgType == MessageType.text.index + 1 ||
            element.msgType == MessageType.contact.index + 1)));

    // Log.debug("GetFailMsgListLength: ${failMessagesList.length}");
    if (failMessagesList.isNotEmpty) {
      for (var message in failMessagesList) {
        message = message.copyWith(
          readStatus: drift.Value(ReadStatus.pending.index),
          // createdDate: drift.Value(DateTime.now()),
          // updatedDate: drift.Value(DateTime.now()),
        );
        var index =
            listMessages.indexWhere((element) => element.id == message.id);
        listMessages[index] = message;
        notifyListeners();
        sendMessage(message);
      }
    }
  }

  void sendTyping(int status) {
    socket.emit("typing",
        {"from": pref.userData?.id, "to": chatUser.id, "status": status});
  }

  void blockUnBlockUser() async {
    // print("Block::${inboxDetails.blockedByMe}");
    await processData(
        (_chatRepository.blockUnBlockUser(
            userId: chatUser.id,
            status: inboxDetails.blockedByMe == 0 ? 1 : 0)),
        onSuccess: (value) async {
      await database.updateBlockStatusForMe({
        "receiverId": chatUser.id,
        "status": inboxDetails.blockedByMe == 0 ? 1 : 0
      });
      inboxDetails = inboxDetails.copyWith(
          blockedByMe: inboxDetails.blockedByMe == 0 ? 1 : 0);
      notifyListeners();
    });
  }

  String getFormattedDate(DateTime dateTime) {
    return dateTime.toLocalString();
  }

  DateTime getDateTime(String dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
  }

  void onSelectImage(List<File> pickedFiles,
      {Message? messageData, String chat = ''}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    if (pickedFiles.isNotEmpty) {
      List<String> tempDirectoryImagesFilePaths = [];
      List<String> imagePaths =
          pickedFiles.map((file) => file.path.trim()).toList();

      Message message;
      final List<Map<String, dynamic>> imagesList = [];
      if (messageData == null) {
        for (int i = 0; i < imagePaths.length; i++) {
          var filePath =
              await _chatRepository.moveFileToDocumentDirectory(imagePaths[i]);
          tempDirectoryImagesFilePaths.add(filePath);
          if (filePath.isNotEmpty) {
            var imageData = ImageData(
                    imageLocalPath: filePath,
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson();
            imagesList.add(imageData);
          }
        }
        message = await getMessageData(
          path: jsonEncode(imagesList),
          msgType: MessageType.image.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<dynamic>(
        _chatRepository.uploadMultipleImage(imagePaths: imagePaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> imagesData = [];
          for (int i = 0; i < List<String>.from(data["images"]).length; i++) {
            imagesData.add(ImageData(
              imageLocalPath: tempDirectoryImagesFilePaths[i],
              imageServerPath: List<String>.from(data["images"])[i],
              chat: (chat.isNotEmpty && i == 0) ? chat : '',
            ).toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(imagesData),
            message: message,
          );
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  // Function to handle single image upload
  // Future<void> uploadSingleImage(File pickedFile,
  //     {Message? messageData}) async {
  //   if (pickedFile.path.isNotEmpty) {
  //     Message message;
  //     if (messageData == null) {
  //       message = getMessageData(
  //         path: jsonEncode(
  //           ImageData(
  //             imageLocalPath: pickedFile.path.trim(),
  //           ),
  //         ),
  //         msgType: MessageType.image.index,
  //       );
  //       listMessages.add(message);
  //     } else {
  //       message =
  //           getMessageData(path: "", msgType: 0, messageData: messageData);
  //     }

  //     notifyListeners();

  //     processData<dynamic>(
  //       _chatRepository.uploadImage(imagePath: pickedFile.path),
  //       showLoading: false,
  //       onSuccess: (data) {
  //         sendAttachmentMessage(
  //           attachmentPath: jsonEncode(
  //             ImageData(
  //               imageLocalPath: pickedFile.path.trim(),
  //               imageServerPath: data["image"],
  //             ),
  //           ),
  //           message: message,
  //         );
  //       },
  //       onFailure: (exception) {
  //         failAttachmentMessage(message: message);
  //       },
  //     );
  //   }
  // }

  // Function to handle multiple image uploads
  Future<void> uploadMultipleImages(List<File> pickedFiles,
      {Message? messageData}) async {
    if (pickedFiles.isNotEmpty) {
      List<String> imagePaths =
          pickedFiles.map((file) => file.path.trim()).toList();

      Message message;
      final List<Map<String, dynamic>> imagesList = [];
      if (messageData == null) {
        for (var filePath in imagePaths) {
          if (filePath.isNotEmpty) {
            imagesList.add(ImageData(
              imageLocalPath: filePath,
            ).toJson());
          }
        }
        message = await getMessageData(
          path: jsonEncode(imagesList),
          msgType: MessageType.image.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<dynamic>(
        _chatRepository.uploadMultipleImage(imagePaths: imagePaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> imagesData = [];
          for (int i = 0; i < List<String>.from(data["images"]).length; i++) {
            imagesData.add(ImageData(
              imageLocalPath: imagePaths[i],
              imageServerPath: List<String>.from(data["images"])[i],
            ).toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(imagesData),
            message: message,
          );
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  // Future<void> onSelectImage(File pickedFile, {Message? messageData}) async {
  //   // Log.debug("GetImageLocalPath: ${pickedFile.path}");
  //   if (pickedFile.path.isNotEmpty) {
  //     Message message;
  //     if (messageData == null) {
  //       message = getMessageData(
  //         path: jsonEncode(
  //           ImageData(
  //             imageLocalPath: pickedFile.path.trim(),
  //           ),
  //         ),
  //         msgType: MessageType.image.index,
  //       );
  //       listMessages.add(message);
  //     } else {
  //       message =
  //           getMessageData(path: "", msgType: 0, messageData: messageData);
  //     }
  //     notifyListeners();
  //     // Log.debug("GetAttachmentSendingStatus: $isAttachmentSending");
  //     processData<dynamic>(
  //       _chatRepository.uploadImage(imagePath: pickedFile.path),
  //       showLoading: false,
  //       onSuccess: (data) {
  //         //  Log.error("UPLOAD_IMAGE: ${data["image"]}");
  //         sendAttachmentMessage(
  //           attachmentPath: jsonEncode(
  //             ImageData(
  //               imageLocalPath: pickedFile.path.trim(),
  //               imageServerPath: data["image"],
  //             ),
  //           ),
  //           message: message,
  //         );
  //       },
  //       onFailure: (exception) {
  //         // Log.debug("FailImageException: $exception");
  //         failAttachmentMessage(
  //           message: message,
  //         );
  //       },
  //     );
  //   }
  // }

  // Future<void> onSelectVideo(String selectVideoPath, String thumb,
  //     {Message? messageData}) async {
  //   // Log.debug("SelectedVideoPath: $selectVideoPath");
  //   // Log.debug("SelectedVideoThumbnail: $thumb");

  //   if (selectVideoPath.isNotEmpty) {
  //     // Log.debug("VideoMessageData: ${messageData?.toJson()}");

  //     Message message;
  //     if (messageData == null) {
  //       message = getMessageData(
  //         path: jsonEncode(
  //           VideoData(
  //               videoLocalPath: selectVideoPath.trim(),
  //               videoLocalThumbnail: thumb),
  //         ),
  //         msgType: MessageType.video.index,
  //       );
  //       listMessages.add(message);
  //     } else {
  //       message =
  //           getMessageData(path: "", msgType: 0, messageData: messageData);
  //     }

  //     notifyListeners();
  //     MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //       selectVideoPath,
  //       quality: VideoQuality.LowQuality,
  //       deleteOrigin: false,
  //       includeAudio: true,
  //     );
  //     print("111111111111111111111111111111111111111111111${mediaInfo!.path}");
  //     processData<VideoResponse>(
  //       _chatRepository.uploadVideo(videoPath: mediaInfo!.path!),
  //       showLoading: false,
  //       onSuccess: (data) async {
  //         // Log.debug("UPLOAD_Video: $data");

  //         sendAttachmentMessage(
  //           attachmentPath: jsonEncode(
  //             VideoData(
  //               videoLocalPath: mediaInfo.path!.trim(),
  //               videoLocalThumbnail: thumb,
  //               videoResponse: data,
  //             ),
  //           ),
  //           message: message,
  //         );
  //       },
  //       onFailure: (exception) {
  //         // Log.debug("FailVideoException: $exception");
  //         failAttachmentMessage(message: message);
  //       },
  //     );
  //   }
  // }

  // Future<void> onSelectVideo(
  //     List<String> selectedVideoPaths, List<String> thumbnails,
  //     {Message? messageData}) async {
  //   if (selectedVideoPaths.isNotEmpty) {
  //     if (selectedVideoPaths.length == 1) {
  //       print('===========>>> > >  1 video');
  //       await uploadSingleVideo(selectedVideoPaths.first, thumbnails.first,
  //           messageData: messageData);
  //     } else {
  //       print(
  //           '===========>>> > >  multiple video : ${selectedVideoPaths.length}');
  //       await uploadMultipleVideos(selectedVideoPaths, thumbnails,
  //           messageData: messageData);
  //     }
  //   }
  // }
  Future<void> onSelectVideo(
      List<String> selectedVideoPaths, List<String> thumbnails,
      {Message? messageData, String chat = ''}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    // Log.debug("SelectedVideoPath: $selectVideoPath");
    // Log.debug("SelectedVideoThumbnail: $thumb");
    // List<String> compressedPaths = [];
    List<String> tempDirectoryVideoFilePaths = [];
    List<String> tempDirectoryVideoThumbnailPaths = [];
    if (selectedVideoPaths.isNotEmpty) {
      Message message;
      final List<Map<String, dynamic>> videoList = [];
      if (messageData == null) {
        for (int i = 0; i < selectedVideoPaths.length; i++) {
          //* Background request required data in temporary directory
          var videoPath = await _chatRepository
              .moveFileToDocumentDirectory(selectedVideoPaths[i]);
          tempDirectoryVideoFilePaths.add(videoPath);
          var thumb =
              await _chatRepository.moveFileToDocumentDirectory(thumbnails[i]);
          tempDirectoryVideoThumbnailPaths.add(thumb);
          if (videoPath.isNotEmpty) {
            videoList.add(VideoData(
              videoLocalPath: videoPath.trim(),
              videoLocalThumbnail: thumb,
            ).toJson());
          }
        }
        message = await getMessageData(
          path: jsonEncode(videoList),
          msgType: MessageType.video.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<List<VideoResponse>>(
        _chatRepository.uploadMultipleVideos(videoPaths: selectedVideoPaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> videoData = [];
          for (int i = 0; i < data.length; i++) {
            videoData.add(VideoData(
                    videoLocalPath: tempDirectoryVideoFilePaths[i].trim(),
                    videoLocalThumbnail:
                        tempDirectoryVideoThumbnailPaths[i].trim(),
                    videoResponse: VideoResponse(
                        thumbnail: data[i].thumbnail, video: data[i].video),
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(videoData),
            message: message,
          );
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  // Future<void> uploadSingleVideo(String selectVideoPath, String thumb,
  //     {Message? messageData}) async {
  //   if (selectVideoPath.isNotEmpty) {
  //     Message message;
  //     if (messageData == null) {
  //       message = getMessageData(
  //         path: jsonEncode(
  //           VideoData(
  //             videoLocalPath: selectVideoPath.trim(),
  //             videoLocalThumbnail: thumb,
  //           ),
  //         ),
  //         msgType: MessageType.video.index,
  //       );
  //       listMessages.add(message);
  //     } else {
  //       message =
  //           getMessageData(path: "", msgType: 0, messageData: messageData);
  //     }

  //     notifyListeners();
  //     MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //       selectVideoPath,
  //       quality: VideoQuality.LowQuality,
  //       deleteOrigin: false,
  //       includeAudio: true,
  //     );

  //     processData<VideoResponse>(
  //       _chatRepository.uploadVideo(videoPath: mediaInfo!.path!),
  //       showLoading: false,
  //       onSuccess: (data) async {
  //         sendAttachmentMessage(
  //           attachmentPath: jsonEncode(
  //             VideoData(
  //               videoLocalPath: mediaInfo.path!.trim(),
  //               videoLocalThumbnail: thumb,
  //               videoResponse: data,
  //             ),
  //           ),
  //           message: message,
  //         );
  //       },
  //       onFailure: (exception) {
  //         failAttachmentMessage(message: message);
  //       },
  //     );
  //   }
  // }

  Future<void> uploadMultipleVideos(
      List<String> selectedVideoPaths, List<String> thumbnails,
      {Message? messageData, String chat = ''}) async {
    // for (int i = 0; i < selectedVideoPaths.length; i++) {
    //   var videoPath = selectedVideoPaths[i];
    //   var thumb = thumbnails[i];

    //   if (videoPath.isNotEmpty) {
    //     Message message;
    //     if (messageData == null) {
    //       message = getMessageData(
    //         path: jsonEncode(
    //           VideoData(
    //             videoLocalPath: videoPath.trim(),
    //             videoLocalThumbnail: thumb,
    //           ),
    //         ),
    //         msgType: MessageType.video.index,
    //       );
    //       listMessages.add(message);
    //     } else {
    //       message =
    //           getMessageData(path: "", msgType: 0, messageData: messageData);
    //     }

    //     messages.add(message);

    //     MediaInfo? mediaInfo = await VideoCompress.compressVideo(
    //       videoPath,
    //       quality: VideoQuality.LowQuality,
    //       deleteOrigin: false,
    //       includeAudio: true,
    //     );

    //     if (mediaInfo != null) {
    //       compressedPaths.add(mediaInfo.path!);
    //     }
    //   }
    // }

    // notifyListeners();

    // processData<List<VideoResponse>>(
    //   _chatRepository.uploadMultipleVideos(videoPaths: compressedPaths),
    //   showLoading: false,
    //   onSuccess: (data) async {
    //     for (int i = 0; i < messages.length; i++) {
    //       sendAttachmentMessage(
    //         attachmentPath: jsonEncode(
    //           VideoData(
    //             videoLocalPath: compressedPaths[i].trim(),
    //             videoLocalThumbnail: thumbnails[i],
    //             videoResponse: data[i],
    //           ),
    //         ),
    //         message: messages[i],
    //       );
    //     }
    //   },
    //   onFailure: (exception) {
    //     for (var message in messages) {
    //       failAttachmentMessage(message: message);
    //     }
    //   },
    // );
    // List<String> compressedPaths = [];
    if (selectedVideoPaths.isNotEmpty) {
      Message message;
      final List<Map<String, dynamic>> videoList = [];
      if (messageData == null) {
        for (int i = 0; i < selectedVideoPaths.length; i++) {
          var videoPath = selectedVideoPaths[i];
          var thumb = thumbnails[i];
          if (videoPath.isNotEmpty) {
            videoList.add(VideoData(
              videoLocalPath: videoPath.trim(),
              videoLocalThumbnail: thumb,
            ).toJson());
          }
        }
        message = await getMessageData(
          path: jsonEncode(videoList),
          msgType: MessageType.video.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<List<VideoResponse>>(
        _chatRepository.uploadMultipleVideos(videoPaths: selectedVideoPaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> videoData = [];
          for (int i = 0; i < data.length; i++) {
            videoData.add(VideoData(
                    videoLocalPath: selectedVideoPaths[i].trim(),
                    videoLocalThumbnail: thumbnails[i],
                    videoResponse: VideoResponse(
                        thumbnail: data[i].thumbnail, video: data[i].video),
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(videoData),
            message: message,
          );
          // selectedMediaFileModel = const MediaFileModel(
          //     selectedLocalFiles: [], tumbnailsList: [], type: '');
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  Future<void> getGroupUserdata({required String groupId}) async {}

  void onViewProfile() {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: inboxDetails.user?.id ?? ""));
  }

  // Future<void> pickAudio(
  //     {Message? messageData, String? selectedAudioPath}) async {
  //   if (messageData == null) {
  //     FilePickerResult? result =
  //         await FilePicker.platform.pickFiles(type: FileType.audio);
  //     if (result != null) {
  //       if (isFileSupported(result.files.single.path ?? "")) {
  //         if (isFileLarge(result.files.single.path ?? "",
  //             maxMb: (pref.limitationData?.chats?.voiceNote ?? "5").toInt())) {
  //           showLargeFileMessage(context,
  //               maxMb: (pref.limitationData?.chats?.voiceNote ?? "5").toInt());
  //         } else {
  //           sendAudioMessage(
  //               selectedAudioPath: (result.files.single.path ?? "").trim());
  //         }
  //       } else {
  //         showUnsupportedFileMsg(context);
  //       }
  //     }
  //   } else {
  //     sendAudioMessage(
  //         selectedAudioPath: selectedAudioPath ?? "", messageData: messageData);
  //   }
  // }

  // sendAudioMessage(
  //     {required String selectedAudioPath,
  //     Message? messageData,
  //     int? msgType,
  //     String? duration}) {
  //   Message message;
  //   if (messageData == null) {
  //     // Log.debug("SelectedAudioFile: $selectedAudioPath");
  //     message = getMessageData(
  //       path: jsonEncode(
  //         AudioData(
  //           audioLocalPath: selectedAudioPath.trim(),
  //           audioName: selectedAudioPath.trim().split("/").last,
  //           duration: duration ?? "0",
  //         ),
  //       ),
  //       msgType: msgType ?? MessageType.audio.index,
  //     );
  //     listMessages.add(message);
  //   } else {
  //     // Log.debug("SelectedAudioFileFromData: ${messageData.message}");
  //     message = getMessageData(path: "", msgType: 0, messageData: messageData);
  //   }

  //   notifyListeners();

  //   processData<dynamic>(
  //     _chatRepository.uploadAudio(audioPath: selectedAudioPath),
  //     showLoading: false,
  //     onSuccess: (data) {
  //       Log.error(
  //           "UPLOAD_AUDIO------------------------------------: ${data["audio"]}");
  //       sendAttachmentMessage(
  //         attachmentPath: jsonEncode(
  //           AudioData(
  //             audioLocalPath: selectedAudioPath.trim(),
  //             audioName: selectedAudioPath.trim().split("/").last,
  //             audioServerPath: data["audio"],
  //             duration: duration ?? "0",
  //           ),
  //         ),
  //         message: message,
  //       );
  //     },
  //     onFailure: (exception) {
  //       // Log.debug("FailAudioException: $exception");
  //       failAttachmentMessage(
  //         message: message,
  //       );
  //     },
  //   );
  // }

  Future<void> pickAudio(
      {Message? messageData, List<String> selectedAudioPath = const []}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    goToBottom();
    if (selectedAudioPath.isNotEmpty) {
      List<String> selectedAudioPaths = [];
      for (String filePath in selectedAudioPath) {
        if (isFileSupported(filePath)) {
          if (isFileLarge(filePath,
              maxMb: (pref.limitationData?.chats?.voiceNote ?? "5").toInt())) {
            showLargeFileMessage(context,
                maxMb: (pref.limitationData?.chats?.voiceNote ?? "5").toInt());
          } else {
            selectedAudioPaths.add((filePath).trim());
          }
        } else {
          showUnsupportedFileMsg(context);
        }
      }
      if (selectedAudioPaths.isNotEmpty) {
        selectedMediaFileModel = MediaFileModel(
            selectedLocalFiles: selectedAudioPaths,
            tumbnailsList: [],
            type: 'audio',
            message: messageData);
        notifyListeners();
        // sendAudioMessage(
        //     selectedAudioPaths: selectedAudioPaths, messageData: messageData);
      }
    } else {
      FilePickerResult? result = await FilePicker.platform
          .pickFiles(type: FileType.audio, allowMultiple: true);
      if (result != null) {
        List<String> selectedAudioPaths = [];
        for (PlatformFile file in result.files) {
          if (isFileSupported(file.path ?? "")) {
            if (isFileLarge(file.path ?? "",
                maxMb:
                    (pref.limitationData?.chats?.voiceNote ?? "5").toInt())) {
              showLargeFileMessage(context,
                  maxMb:
                      (pref.limitationData?.chats?.voiceNote ?? "5").toInt());
            } else {
              selectedAudioPaths.add((file.path ?? "").trim());
            }
          } else {
            showUnsupportedFileMsg(context);
          }
        }
        if (selectedAudioPaths.isNotEmpty) {
          selectedMediaFileModel = MediaFileModel(
              selectedLocalFiles: selectedAudioPaths,
              tumbnailsList: [],
              type: 'audio',
              message: messageData);
          notifyListeners();
          // sendAudioMessage(
          //     selectedAudioPaths: selectedAudioPaths, messageData: messageData);
        }
      }
    }
  }

  sendAudioMessage(
      {required List<String> selectedAudioPaths,
      Message? messageData,
      int? msgType,
      String? duration,
      String chat = ''}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    List<String> tempDirectoryAudioFilePaths = [];
    if (selectedAudioPaths.isNotEmpty) {
      Message message;
      final List<Map<String, dynamic>> audioList = [];
      if (messageData == null) {
        for (int i = 0; i < selectedAudioPaths.length; i++) {
          var selectedAudioPath = await _chatRepository
              .moveFileToDocumentDirectory(selectedAudioPaths[i]);
          tempDirectoryAudioFilePaths.add(selectedAudioPath);
          if (selectedAudioPath.isNotEmpty) {
            audioList.add(AudioData(
                    audioLocalPath: selectedAudioPath.trim(),
                    audioName: selectedAudioPath.trim().split("/").last,
                    duration: duration ?? "0",
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson());
          }
        }
        print('=====>>${audioList}');
        message = await getMessageData(
          path: jsonEncode(audioList),
          msgType: msgType ?? MessageType.audio.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<dynamic>(
        _chatRepository.uploadMultipleAudios(
            audioPaths: tempDirectoryAudioFilePaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> audioData = [];
          for (int i = 0; i < List<String>.from(data["audios"]).length; i++) {
            audioData.add(AudioData(
                    audioLocalPath: tempDirectoryAudioFilePaths[i].trim(),
                    audioName:
                        tempDirectoryAudioFilePaths[i].trim().split("/").last,
                    audioServerPath: List<String>.from(data["audios"])[i],
                    duration: duration ?? "0",
                    chat: (chat.isNotEmpty && i == 0) ? chat : null)
                .toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(audioData),
            message: message,
          );
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  // Future<void> pickDocument(
  //     {Message? messageData, List<String>? selectedDocsPaths}) async {
  //   if (messageData == null) {
  //     FilePickerResult? result = await FilePicker.platform.pickFiles(
  //       allowMultiple: true, // Allow multiple file selection
  //     );

  //     if (result != null) {
  //       // Handle multiple files
  //       for (var file in result.files) {
  //         String filePath = file.path ?? "";

  //         if (isFileSupported(filePath)) {
  //           if (isFileLarge(filePath,
  //               maxMb: (pref.limitationData?.chats?.files ?? "5").toInt())) {
  //             showLargeFileMessage(context,
  //                 maxMb: (pref.limitationData?.chats?.files ?? "5").toInt());
  //           } else {
  //             sendDocumentMessage(selectedDocsPath: filePath.trim());
  //           }
  //         } else {
  //           showUnsupportedFileMsg(context);
  //         }
  //       }
  //     }
  //   } else {
  //     // For the existing message data, you can handle it as needed
  //     for (String path in selectedDocsPaths ?? []) {
  //       sendDocumentMessage(selectedDocsPath: path, messageData: messageData);
  //     }
  //   }
  // }

  // void sendDocumentMessage(
  //     {required String selectedDocsPath, Message? messageData}) {
  //   Message message;
  //   if (messageData == null) {
  //     // Create a new message for each file
  //     message = getMessageData(
  //       path: jsonEncode(
  //         DocumentData(
  //           docsName: selectedDocsPath.split("/").last,
  //           docsLocalPath: selectedDocsPath.trim(),
  //         ),
  //       ),
  //       msgType: MessageType.document.index,
  //     );
  //     listMessages.add(message);
  //   } else {
  //     message = getMessageData(path: "", msgType: 0, messageData: messageData);
  //   }

  //   notifyListeners();

  //   processData<dynamic>(
  //     _chatRepository.uploadFile(filePath: selectedDocsPath),
  //     showLoading: false,
  //     onSuccess: (data) {
  //       print('============>>>>>> <> < <>> DATA $data');
  //       sendAttachmentMessage(
  //         attachmentPath: jsonEncode(
  //           DocumentData(
  //             docsName: selectedDocsPath.trim().split("/").last,
  //             docsLocalPath: selectedDocsPath.trim(),
  //             serverDocsName: data["file"],
  //           ),
  //         ),
  //         message: message,
  //       );
  //     },
  //     onFailure: (exception) {
  //       failAttachmentMessage(message: message);
  //     },
  //   );
  // }
  Future<void> pickDocument(
      {Message? messageData, List<String> selectedDocsPath = const []}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    goToBottom();
    List<String> selectedDocsPaths = [];
    if (messageData == null) {
      if (selectedDocsPath.isNotEmpty) {
        List<String> selectedDocsPaths = [];
        for (var filePath in selectedDocsPath) {
          if (isFileSupported(filePath)) {
            if (isFileLarge(filePath,
                maxMb: (pref.limitationData?.chats?.files ?? "5").toInt())) {
              showLargeFileMessage(context,
                  maxMb: (pref.limitationData?.chats?.files ?? "5").toInt());
            } else {
              selectedDocsPaths.add(filePath.trim());
            }
          } else {
            showUnsupportedFileMsg(context);
          }
        }
        if (selectedDocsPaths.isNotEmpty) {
          selectedMediaFileModel = MediaFileModel(
              selectedLocalFiles: selectedDocsPaths,
              tumbnailsList: [],
              type: 'document');
          notifyListeners();
          // sendDocumentMessage(selectedDocsPaths: selectedDocsPaths);
        }
      } else {
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          allowMultiple: true, // Allow multiple file selection
        );

        if (result != null) {
          for (var file in result.files) {
            String filePath = file.path ?? "";

            if (isFileSupported(filePath)) {
              if (isFileLarge(filePath,
                  maxMb: (pref.limitationData?.chats?.files ?? "5").toInt())) {
                showLargeFileMessage(context,
                    maxMb: (pref.limitationData?.chats?.files ?? "5").toInt());
              } else {
                selectedDocsPaths.add(filePath.trim());
              }
            } else {
              showUnsupportedFileMsg(context);
            }
          }
          if (selectedDocsPaths.isNotEmpty) {
            selectedMediaFileModel = MediaFileModel(
                selectedLocalFiles: selectedDocsPaths,
                tumbnailsList: [],
                type: 'document');
            notifyListeners();
            // sendDocumentMessage(selectedDocsPaths: selectedDocsPaths);
          }
        }
      }
    } else {
      // Handle single file from messageData
      sendDocumentMessage(
          selectedDocsPaths: selectedDocsPaths ?? [], messageData: messageData);
    }
  }

  Future<void> sendDocumentMessage(
      {required List<String> selectedDocsPaths,
      Message? messageData,
      String chat = ''}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    List<String> tempDirectoryDocumentsFilePaths = [];

    // A list to store paths of existing documents
    List<String> existingDocumentPaths = [];

    if (selectedDocsPaths.isNotEmpty) {
      Message message;
      final List<Map<String, dynamic>> documentList = [];

      if (messageData == null) {
        for (int i = 0; i < selectedDocsPaths.length; i++) {
          var selectedDocsPath = await _chatRepository
              .moveFileToDocumentDirectory(selectedDocsPaths[i]);

          // Check if the file already exists in the list
          if (!tempDirectoryDocumentsFilePaths.contains(selectedDocsPath)) {
            tempDirectoryDocumentsFilePaths.add(selectedDocsPath);

            if (selectedDocsPath.isNotEmpty) {
              documentList.add(DocumentData(
                docsName: selectedDocsPath.split("/").last,
                docsLocalPath: selectedDocsPath.trim(),
                chat: (chat.isNotEmpty && i == 0) ? chat : '',
              ).toJson());
            }
          } else {
            // If file already exists, add its path to the existingDocumentPaths list
            existingDocumentPaths.add(selectedDocsPath);
          }
        }

        // Only create a new message if there are new documents to add
        if (documentList.isNotEmpty) {
          message = await getMessageData(
            path: jsonEncode(documentList),
            msgType: MessageType.document.index,
          );
          listMessages.add(message);
        } else {
          // Handle the case where all files already exist
          // You can return early or handle it differently depending on your use case
          return;
        }
      } else {
        message = await getMessageData(
          path: "",
          msgType: 0,
          messageData: messageData,
        );
      }

      notifyListeners();

      processData<dynamic>(
        _chatRepository.uploadMultipleFiles(
            filePaths: tempDirectoryDocumentsFilePaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> documentData = [];
          for (int i = 0; i < List<String>.from(data["files"]).length; i++) {
            documentData.add(DocumentData(
              docsName: tempDirectoryDocumentsFilePaths[i].split("/").last,
              docsLocalPath: tempDirectoryDocumentsFilePaths[i].trim(),
              serverDocsName: List<String>.from(data["files"])[i],
              chat: (chat.isNotEmpty && i == 0) ? chat : '',
            ).toJson());
          }
          sendAttachmentMessage(
            attachmentPath: jsonEncode(documentData),
            message: message,
          );
        },
        onFailure: (exception) {
          failAttachmentMessage(message: message);
        },
      );
    }
  }

  void pickLocation() {
    Navigator.of(context)
        .pushNamed(
      LocationView.routeName,
      arguments: AddressArgument(type: 'newAddress'),
    )
        .then((addresses) async {
      if (addresses != null) {
        goToBottom();
        if (addresses is Addresses) {
          // debugPrint("address is ${addresses.toJson()}");
          getAddressFromLatLng(
              addresses.latitude, addresses.longitude, addresses);
        }
      }
    });
  }

  getAddressFromLatLng(
      double? latitude, double? longitude, Addresses? addresses) async {
    try {
      if (latitude == null && longitude == null) return;
      var placeMarksAddress =
          await placemarkFromCoordinates(latitude!, longitude!);
      // Log.debug("placeMarksAddress --> $placeMarksAddress");
      var placeAddress = placeMarksAddress[0];
      // Log.debug("placeAddress --> $placeAddress");
      var address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      isLocationShare = true;
      isSelfTyping = true;
      lat = latitude;
      long = longitude;
      textFormFieldKey.currentState?.controller?.text = address;

      // Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
  }

  Future<void> pickContacts() async {
    var checkPermission =
        await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      Navigator.of(context)
          .pushNamed(SendChatContactView.routeName)
          .then((value) async {
        if (value != null) {
          goToBottom();
          SyncContactDataResponse contactDataResponse =
              value as SyncContactDataResponse;
          // Log.debug("GetContactData: ${contactDataResponse.toJson()}");

          DateTime currentTime;
          //* Get the current UTC time and set it in the currentTime variable
          currentTime = await setCurrentTime();

          var id = const Uuid().v4();
          var message = Message(
            id: id,
            mId: id,
            message: jsonEncode(
              contactDataResponse,
            ),
            msgType: MessageType.contact.index + 1,
            chatId: inboxDetails.chatId,
            convType: ConvType.user.index + 1,
            readStatus: ReadStatus.pending.index,
            deletedStatus: 0,
            senderId: pref.userData?.id,
            // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
            geoTag: getGeoTagLocation(),
            receiverId: chatUser.id,
            createdDate: currentTime,
            updatedDate: currentTime,
            replyMessage: isReply ? await getReplyMessage() : null,
            userName: pref.userData?.fullName,
            userPhoto: getUserPhoto(),
          );
          addAndSendMessage(message);
          /*listMessages.add(message);
          notifyListeners();
          database.insertMessage(message);
          sendMessage(message);*/
        }
      });
    }
  }

  Future<Message> getMessageData(
      {required String path,
      required int msgType,
      Message? messageData}) async {
    print(
        "i am in chatprovider getmessage data...............................................dart file ");
    isAttachmentSending = true;
    DateTime currentTime;
    //* Get the current UTC time and set it in the currentTime variable
    currentTime = await setCurrentTime();

    Message message;
    if (messageData == null) {
      print(
          "${messageData},ifffffffffffffi am in chatprovider getmessage data...............................................dart file ");
      final uniqueId = const Uuid().v4();
      message = Message(
          id: uniqueId,
          mId: uniqueId,
          message: path,
          chatId: inboxDetails.chatId,
          msgType: msgType + 1,
          readStatus: ReadStatus.pending.index,
          convType: ConvType.user.index + 1,
          deletedStatus: 0,
          // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
          geoTag: getGeoTagLocation(),
          senderId: pref.userData?.id,
          receiverId: chatUser.id,
          replyMessage: isReply ? await getReplyMessage() : null,
          createdDate: currentTime,
          updatedDate: currentTime,
          // createdDate: DateTime.now(),
          // updatedDate: DateTime.now(),
          userName: pref.userData?.fullName,
          userPhoto: getUserPhoto());

      // Log.debug("GetMessageId: ${message.toJson()}");
      database.insertMessage(message);

      textFormFieldKey.currentState?.controller?.clear();
      textFormFieldKey.currentState?.controller?.selection =
          const TextSelection(baseOffset: 0, extentOffset: 0);
    } else {
      print(
          "${messageData},elseeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeei am in chatprovider getmessage data...dart file ");
      var messageIndex =
          listMessages.indexWhere((element) => element.id == messageData.id);

      message = listMessages[messageIndex].copyWith(
        readStatus: drift.Value(ReadStatus.pending.index),
      );
      listMessages[messageIndex] = message;
    }
    isReply = false;

    return message;
  }

  sendAttachmentMessage(
      {required String attachmentPath, required Message message}) {
    if (attachmentPath.isNotEmpty) {
      isAttachmentSending = false;
      var messageIndex =
          listMessages.indexWhere((element) => element.id == message.id);
      var messageData = listMessages[messageIndex].copyWith(
        message: drift.Value(attachmentPath),
        readStatus: drift.Value(ReadStatus.sent.index),
      );
      // Log.debug("GetMessageData: ${messageData.toJson()}");
      listMessages[messageIndex] = messageData;
      isSelfTyping = false;

      socket.emitWithAck("message", data: messageData.toJson(),
          handler: (data) async {
        messageData =
            messageData.copyWith(messageId: drift.Value(data['messageId']));
        await database.updateMessage(messageData);
      });
    }

    notifyListeners();
  }

  failAttachmentMessage({required Message message}) {
    isAttachmentSending = false;
    var messageIndex =
        listMessages.indexWhere((element) => element.id == message.id);
    // Log.debug("FailMessageIndex: $messageIndex");

    var messageData = listMessages[messageIndex].copyWith(
      message: drift.Value(message.message),
      readStatus: drift.Value(ReadStatus.fail.index),
    );

    listMessages[messageIndex] = messageData;
    database.updateMessage(messageData);

    notifyListeners();
  }

  void changeReadStatus() {
    /*listMessages.forEachIndexed((element, index) {
      if (element.readStatus == ReadStatus.pending.index) {
        Log.debug("UpdateReadStatus: ${element.readStatus}");
        var messageData = element.copyWith(readStatus: drift.Value(ReadStatus.fail.index));
        Log.debug("AfterUpdateReadStatus: ${messageData.readStatus}");
        database.updateMessage(messageData);
      }
    });*/
    for (var element in listMessages) {
      if (element.readStatus == ReadStatus.pending.index &&
          element.senderId == pref.userData?.id) {
        // Log.debug("UpdateReadStatus: ${element.readStatus}");
        var messageData =
            element.copyWith(readStatus: drift.Value(ReadStatus.fail.index));
        // Log.debug("AfterUpdateReadStatus: ${messageData.readStatus}");
        database.updateMessage(messageData);
      }
    }
  }

  void openFile(String localDocsPath) {
    OpenFilex.open(localDocsPath);
  }

//* Implemented background download feature
  void downloadAttachment(
      {required List<String> serverPaths,
      required List<String> fileNames,
      required Message message}) async {
    print('================================>>$serverPaths');
    var messageIndex =
        listMessages.indexWhere((element) => element.id == message.id);
    updateDownloadingStatus(message, messageIndex);
    // final dio = Dio();
    List<String> downloadPaths = [];
    List<background_downloader.DownloadTask> tasks = [];
    final directoryPath = Platform.isIOS
        ? (await path_provider.getApplicationDocumentsDirectory()).path
        : (await path_provider.getExternalStorageDirectory())!.path;
    for (int i = 0; i < serverPaths.length; i++) {
      var downloadPath = Platform.isIOS
          ? "$directoryPath/${fileNames[i]}"
          : "$directoryPath/${fileNames[i]}";
      downloadPaths.add(downloadPath);
      tasks.add(background_downloader.DownloadTask(
        url: serverPaths[i],
        filename: fileNames[i],
        directory: directoryPath,
        baseDirectory: background_downloader.BaseDirectory.root,
        // group: 'batchDownload',
        updates: background_downloader.Updates.statusAndProgress,
        retries: 5,
        allowPause: true,
      ));
    }
    await background_downloader.FileDownloader().downloadBatch(
      tasks,
      batchProgressCallback: (succeeded, failed) {
        debugPrint(
            'Completed ${succeeded + failed} out of ${tasks.length}, $failed failed');
        List<String> uniqueFilePaths = downloadPaths.toSet().toList();
        if (succeeded == tasks.length) {
          updateMessage(
              message: message,
              downloadPaths: uniqueFilePaths,
              messageIndex: messageIndex);
        }
      },
      taskProgressCallback: (update) {
        print('====>>>update: $update');
      },
      taskStatusCallback: (update) {
        print('====>>>status: ${update.status}');
      },
    );
  }

  void updateDownloadingStatus(Message message, int messageIndex) {
    var messageData =
        message.copyWith(readStatus: drift.Value(ReadStatus.downloading.index));
    listMessages[messageIndex] = messageData;
    notifyListeners();
  }

  // Future<void> updateMessage(
  //     {required Message message,
  //     required String downloadPath,
  //     required int messageIndex}) async {
  //   if (message.msgType == MessageType.image.index + 1) {
  //     ///Image Message
  //     ImageData imageData =
  //         ImageData.fromJson(jsonDecode(message.message ?? ""));
  //     // Log.debug("GetImageDataFromDownload: ${imageData.toJson()}");

  //     var updateImageData = jsonEncode(ImageData(
  //         imageLocalPath: downloadPath,
  //         imageServerPath: imageData.imageServerPath));
  //     var messageData = message.copyWith(
  //       message: drift.Value(updateImageData),
  //       readStatus: drift.Value(ReadStatus.read.index),
  //     );

  //     // Log.debug("UpdateMessageData: ${messageData.toJson()}");

  //     listMessages[messageIndex] = messageData;
  //     await database.updateMessage(messageData);
  //     /*var messageData1 = await database.getMessageData(messageData.id ?? "");
  //     Log.debug("UpdateMessageFromDB: ${messageData1.message}");*/
  //   } else if (message.msgType == MessageType.audio.index + 1) {
  //     ///Audio Message
  //     AudioData audioData =
  //         AudioData.fromJson(jsonDecode(message.message ?? ""));
  //     // Log.debug("GetAudioData Chat Provider: ${audioData.toJson()}");

  //     var updateAudioData = jsonEncode(AudioData(
  //         audioLocalPath: downloadPath,
  //         audioName: audioData.audioName,
  //         audioServerPath: audioData.audioServerPath,
  //         duration: audioData.duration));
  //     var messageData = message.copyWith(
  //       message: drift.Value(updateAudioData),
  //       readStatus: drift.Value(ReadStatus.read.index),
  //     );

  //     listMessages[messageIndex] = messageData;
  //     await database.updateMessage(messageData);
  //   } else if (message.msgType == MessageType.voice.index + 1) {
  //     ///Voice Message
  //     AudioData audioData =
  //         AudioData.fromJson(jsonDecode(message.message ?? ""));
  //     // Log.debug("GetAudioData Chat Provider: ${audioData.toJson()}");

  //     var updateAudioData = jsonEncode(AudioData(
  //         audioLocalPath: downloadPath,
  //         audioName: audioData.audioName,
  //         audioServerPath: audioData.audioServerPath,
  //         duration: audioData.duration));
  //     var messageData = message.copyWith(
  //       message: drift.Value(updateAudioData),
  //       readStatus: drift.Value(ReadStatus.read.index),
  //     );

  //     listMessages[messageIndex] = messageData;
  //     await database.updateMessage(messageData);
  //   } else if (message.msgType == MessageType.video.index + 1) {
  //     ///Video Message
  //     VideoData videoData =
  //         VideoData.fromJson(jsonDecode(message.message ?? ""));
  //     // Log.debug("GetVideoData: ${videoData.toJson()}");

  //     final videoLocalThumb = await VideoThumbnail.thumbnailFile(
  //       video: downloadPath,
  //       thumbnailPath: Platform.isIOS
  //           ? (await path_provider.getApplicationDocumentsDirectory()).path
  //           : (await path_provider.getExternalStorageDirectory())!.path,
  //       imageFormat: ImageFormat.JPEG,
  //       maxHeight: 64,
  //       quality: 100,
  //     );

  //     var updateVideoData = jsonEncode(VideoData(
  //         videoLocalPath: downloadPath,
  //         videoLocalThumbnail: videoLocalThumb ?? "",
  //         videoResponse: videoData.videoResponse));
  //     var messageData = message.copyWith(
  //       message: drift.Value(updateVideoData),
  //       readStatus: drift.Value(ReadStatus.read.index),
  //     );

  //     listMessages[messageIndex] = messageData;
  //     await database.updateMessage(messageData);
  //   } else if (message.msgType == MessageType.document.index + 1) {
  //     ///Document Message
  //     DocumentData documentData =
  //         DocumentData.fromJson(jsonDecode(message.message ?? ""));
  //     // Log.debug("GetDocumentData: ${documentData.toJson()}");

  //     var updateDocumentData = jsonEncode(DocumentData(
  //         docsLocalPath: downloadPath,
  //         docsName: documentData.docsName,
  //         serverDocsName: documentData.serverDocsName));
  //     var messageData = message.copyWith(
  //       message: drift.Value(updateDocumentData),
  //       readStatus: drift.Value(ReadStatus.read.index),
  //     );

  //     listMessages[messageIndex] = messageData;
  //     await database.updateMessage(messageData);
  //   }

  //   notifyListeners();
  // }

  Future<void> updateMessage(
      {required Message message,
      required List<String> downloadPaths,
      required int messageIndex}) async {
    print("In Update Messsage--------------------->>${downloadPaths}");
    if (message.msgType == MessageType.image.index + 1) {
      // ///Image Message
      List<ImageData> imageList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => ImageData.fromJson(data))
          .toList();

      List<Map<String, dynamic>> updatedImageList = [];
      for (var i = 0; i < imageList.length; i++) {
        updatedImageList.add(ImageData(
                imageLocalPath: downloadPaths[i],
                imageServerPath: imageList[i].imageServerPath,
                chat: imageList[i].chat)
            .toJson());
      }
      var updateImageData = jsonEncode(updatedImageList);
      var messageData = message.copyWith(
        message: drift.Value(updateImageData),
        readStatus: drift.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
      /*var messageData1 = await database.getMessageData(messageData.id ?? "");
      Log.debug("UpdateMessageFromDB: ${messageData1.message}");*/
    } else if (message.msgType == MessageType.audio.index + 1) {
      // ///Audio Message
      List<AudioData> audioList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => AudioData.fromJson(data))
          .toList();

      List<Map<String, dynamic>> updatedAudioList = [];
      for (var i = 0; i < audioList.length; i++) {
        updatedAudioList.add(AudioData(
                audioLocalPath: downloadPaths[i],
                audioName: audioList[i].audioName,
                audioServerPath: audioList[i].audioServerPath,
                duration: audioList[i].duration,
                chat: audioList[i].chat)
            .toJson());
      }
      var updateAudioData = jsonEncode(updatedAudioList);
      var messageData = message.copyWith(
        message: drift.Value(updateAudioData),
        readStatus: drift.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.voice.index + 1) {
      ///Voice Message
      AudioData audioData =
          AudioData.fromJson(jsonDecode(message.message ?? ""));
      // AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
      // Log.debug("GetAudioData Chat Provider: ${audioData.toJson()}");

      var updateAudioData = jsonEncode(AudioData(
        audioLocalPath: downloadPaths.first,
        audioName: audioData.audioName,
        audioServerPath: audioData.audioServerPath,
        duration: audioData.duration,
        chat: audioData.chat,
      ));
      var messageData = message.copyWith(
        message: drift.Value(updateAudioData),
        readStatus: drift.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.video.index + 1) {
      ///Video Message
      List<VideoData> videoList = [];
      videoList = (jsonDecode(message.message ?? "") is List
              ? jsonDecode(message.message ?? "") as List
              : [jsonDecode(message.message ?? "")])
          .map((data) => VideoData.fromJson(data))
          .toList();
      // Log.debug("GetVideoData: ${videoData.toJson()}");
      List<Map<String, dynamic>> updatedVideoList = [];
      for (var i = 0; i < videoList.length; i++) {
        final videoLocalThumb = await VideoThumbnail.thumbnailFile(
          video: downloadPaths[i],
          thumbnailPath: Platform.isIOS
              ? (await path_provider.getApplicationDocumentsDirectory()).path
              : (await path_provider.getExternalStorageDirectory())!.path,
          imageFormat: ImageFormat.JPEG,
          maxHeight: 64,
          quality: 100,
        );
        updatedVideoList.add(VideoData(
                videoLocalPath: downloadPaths[i],
                videoLocalThumbnail: videoLocalThumb ?? "",
                videoResponse: videoList[i].videoResponse,
                chat: videoList[i].chat)
            .toJson());
      }
      var updateVideoData = jsonEncode(updatedVideoList);
      var messageData = message.copyWith(
        message: drift.Value(updateVideoData),
        readStatus: drift.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.document.index + 1) {
      /// Document Message
      List<DocumentData> documentList =
          (jsonDecode(message.message ?? "") is List
                  ? jsonDecode(message.message ?? "") as List
                  : [jsonDecode(message.message ?? "")])
              .map((data) => DocumentData.fromJson(data))
              .toList();

      List<Map<String, dynamic>> updatedDocumentList = [];
      for (var i = 0; i < documentList.length; i++) {
        updatedDocumentList.add(DocumentData(
                docsLocalPath: downloadPaths[i],
                docsName: documentList[i].docsName,
                serverDocsName: documentList[i].serverDocsName,
                chat: documentList[i].chat)
            .toJson());
      }
      var updateDocumentData = jsonEncode(updatedDocumentList);
      var messageData = message.copyWith(
        message: drift.Value(updateDocumentData),
        readStatus: drift.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    }

    notifyListeners();
  }

  void selectAttachment(int id) {
    switch (id) {
      case 1:
        getImage(imageSource: prefix.ImageSource.camera);
        break;
      case 2:
        getImage(imageSource: prefix.ImageSource.gallery);
        break;
      case 3:
        showVideoSelection(
          context,
          onGallery: (isGallery) {
            if (isGallery) {
              onRecordVideoTap(videoSource: prefix.ImageSource.gallery);
            }
          },
          onCamera: (isCamera) {
            if (isCamera) {
              onRecordVideoTap(videoSource: prefix.ImageSource.camera);
            }
          },
        );
        // onRecordVideoTap();
        break;
      case 4:
        pickAudio();
        break;
      case 5:
        pickDocument();
        break;
      case 6:
        pickLocation();
        break;
      case 7:
        pickContacts();
        break;
    }
  }

  onTapMuteChat() {
    print('======-=-==---==-= Avalible id : ${pref.userData?.id}');
    print('======-=-==---==-= Avalible chatId : ${inboxDetails.chatId}');
    print(
        '======-=-==---==-= Avalible mute : ${!(inboxDetails.mute ?? false)}');
    socket.emitWithAck(
      'muteConversation',
      data: {
        'userId': pref.userData?.id ?? "",
        'chatId': inboxDetails.chatId,
        'isMute': !(inboxDetails.mute ?? false)
      },
      handler: (data) async {
        print('======-=-==---==-= Data : $data');
        // Log.debug("muteConversation response ${data}");
        await database.muteConversations(
            inboxDetails.chatId, !(inboxDetails.mute ?? false));
        inboxDetails =
            inboxDetails.copyWith(mute: !(inboxDetails.mute ?? false));
        notifyListeners();
      },
    );
  }

  void openRepostAnIssue(String id) {
    Navigator.of(context).pushNamed(ReportIssueView.routeName,
        arguments: ReportTypeArgsModel(
            reportToTypeId: ReportToType.user.index, reportId: id));
  }

  Future getContacts({bool showLoading = false}) async {
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];
    var checkPermission =
        await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      // Log.debug("GetContactProcessingGranted...");
      var contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: true, withThumbnail: true);
      await CountryCodes.init();
      CountryDetails details = CountryCodes.detailsForLocale();

      for (var element in contacts) {
        String? email;
        if (element.emails.isNotEmpty) {
          // Log.debug("GetEmail: ${element.emails.first.address}");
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
        // Log.debug("PhoneContactListLengthFromHome: ${pref.phoneContactData?.apiContactList.length}");
        notifyListeners();
      });
    }
  }

  void selectedCountry(Country value) {
    country = value;
    notifyListeners();
  }

  addContactDialog(SyncContactDataResponse contactDataResponse) async {
    var mobileData = getPhoneAndCode(contactDataResponse.mobile);
    // Log.debug("AddMobile: ${mobileData?.countryCode}, ${mobileData?.phoneNumber}");

    nameController.text = contactDataResponse.name;
    contactEmailController.text = "";
    mobileController.text = mobileData?.phoneNumber ?? "";
    country =
        CountryPickerUtils.getCountryByPhoneCode(mobileData?.countryCode ?? "");

    showDialog(
        context: context,
        builder: (_) {
          return ChangeNotifierProvider.value(
            value: this,
            child: Consumer<ChatProvider>(builder: (context, provider, _) {
              return AddPhoneContactView(
                formKey: provider.formKey,
                nameController: provider.nameController,
                contactEmailController: provider.contactEmailController,
                mobileController: provider.mobileController,
                country: provider.country,
                selectedCountry: provider.selectedCountry,
                onTap: () {
                  if (provider.formKey.currentState!.validate()) {
                    Navigator.of(context).pop();
                    provider.addContact(contactDataResponse);
                  }
                },
              );
            }),
          );
        });
  }

  addContact(SyncContactDataResponse contactDataResponse) async {
    var permission = await PermissionHelper.contact(context).checkPermission();
    if (permission) {
      var name = contactDataResponse.name;
      var mobileData = getPhoneAndCode(contactDataResponse.mobile);
      // Log.debug("AddMobile: ${mobileData?.countryCode}, ${mobileData?.phoneNumber}");
      var mobileNumber = "";
      if (mobileController.text.trim().isNotEmpty) {
        mobileNumber =
            "+${country.phoneCode}${checkMobileNumber(mobileController.text)}";
      }
      await FlutterContacts.insertContact(
        Contact(
          displayName: name,
          name: Name(first: name),
          phones: [
            Phone(
              mobileNumber,
            ),
          ],
        ),
      ).then((value) {
        // Log.debug("CheckAddedContact: ${value.toJson()}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).pleaseWaitAMinuteForProcessing)),
        );
        getContacts(showLoading: true);
        notifyListeners();
      });
    }
  }

  onLongPress({bool isMessage = true, Message? message}) {
    if (!isSearch && !isSearchEnable) {
      isLongPress = isMessage;
      selectedCount = 0;
      // Log.debug("GetMessage: $isMessage");
      if (!isMessage) {
        listMessages = listMessages.map((e) {
          return e.copyWith(
            isSelected: const drift.Value(0),
          );
        }).toList();
      } else {
        onMessageTap(message: message!);
      }

      notifyListeners();
    }
  }

  void onMessageTap({required Message message}) {
    int selectIndex =
        listMessages.indexWhere((element) => element.id == message.id);

    var messageData = listMessages[selectIndex].copyWith(
      isSelected: drift.Value(message.isSelected == 1 ? 0 : 1),
    );

    listMessages[selectIndex] = messageData;

    selectedCount = listMessages
        .where((element) => element.isSelected == 1)
        .toList()
        .length;

    var copyIndex = listMessages.indexWhere((element) =>
        (element.msgType != MessageType.text.index + 1 ||
            element.deletedStatus == DeleteStatus.deleteForEveryOne.index) &&
        element.isSelected == 1);
    isOnlyMessageCopy = copyIndex == -1;
    // Log.debug("CopyMessageIndex: $copyIndex");

    /*var forwardIndex = listMessages.indexWhere((element) =>
        ((element.readStatus == ReadStatus.pending.index || element.readStatus == ReadStatus.fail.index) ||
            element.deletedStatus == DeleteStatus.deleteForEveryOne.index) &&
        element.isSelected == 1);
    isForward = forwardIndex == -1;*/
    var forwardIndex = listMessages.indexWhere((element) =>
        ((element.deletedStatus == DeleteStatus.deleteForEveryOne.index) ||
            (element.readStatus == ReadStatus.pending.index) ||
            (element.readStatus == ReadStatus.fail.index)) &&
        element.isSelected == 1);
    isForward = forwardIndex == -1;
    print('====+====+======= Is Forword ');
    // Log.debug("ForwardMessageIndex: $forwardIndex");

    var editIndex = listMessages.indexWhere((element) =>
        (element.msgType == MessageType.text.index + 1) &&
        element.isSelected == 1 &&
        selectedCount == 1 &&
        element.senderId == pref.userData?.id &&
        (element.readStatus != ReadStatus.pending.index &&
            element.readStatus != ReadStatus.fail.index) &&
        element.deletedStatus != DeleteStatus.deleteForEveryOne.index);

    isEdit = editIndex != -1;
    // Log.debug("editMsgStatus: $isEdit, $editIndex");

    var deleteIndex = listMessages.indexWhere((element) =>
        (element.senderId != pref.userData?.id ||
            element.deletedStatus == DeleteStatus.deleteForEveryOne.index ||
            element.readStatus == ReadStatus.pending.index ||
            element.readStatus == ReadStatus.fail.index) &&
        element.isSelected == 1);
    isDeleteForEveryOne = deleteIndex == -1;
    // Log.debug("DeleteMsgStatus: $isDeleteForEveryOne, $deleteIndex");

    if (selectedCount == 0) {
      isLongPress = false;
    }
    notifyListeners();
  }

  Future<void> copyToClipBoard({Message? message}) async {
    Log.debug("copyToClipBoard");
    List<Message> selectedList = [];
    if (message == null) {
      selectedList =
          listMessages.where((element) => element.isSelected == 1).toList();
    } else {
      selectedList = [message];
    }

    if (selectedList.isNotEmpty) {
      // Log.debug("CopyListNotEmpty");
      if (selectedList.length == 1) {
        Log.debug("CopyListNotEmpty: ${selectedList.first.message}");
        await Clipboard.setData(
            ClipboardData(text: "${selectedList.first.message}"));
      } else {
        var copyString = "";
        for (var element in selectedList) {
          copyString =
              "$copyString \n${element.createdDate!.toLocalString("[dd/MM, hh:mm a]")} ${element.senderId == pref.userData?.id ? pref.userData?.fullName : element.userName}: ${element.message}";
        }
        await Clipboard.setData(ClipboardData(text: copyString));
      }
    }
    isEdit = false;
    notifyListeners();
    onLongPress(isMessage: false);
  }

  getInboxList({Message? message}) async {
    List<Message> selectedList = [];
    if (message == null) {
      selectedList =
          listMessages.where((element) => element.isSelected == 1).toList();
    } else {
      selectedList = [message];
    }

    Navigator.of(context)
        .pushNamed(ShareMessageView.routeName, arguments: selectedList)
        .then((value) {
      if (value == true) {
        onLongPress(isMessage: false);
        getMessages();
      }
    });
  }

  void onTapEditIcon({Message? message}) {
    if (message == null) {
      editedMessage = listMessages
          .where((element) => element.isSelected == 1)
          .toList()
          .first;
      textFormFieldKey.currentState?.controller?.text =
          editedMessage?.message ?? "";
      onLongPress(isMessage: false);
    } else {
      isEdit = true;
      print('============>> >> ISEDIT : ${isEdit}');
      isSelfTyping = true;
      editedMessage =
          listMessages.firstWhere((element) => element.id == message.id);
      print('============>> >> ISEDIT Message : ${editedMessage?.message}');

      try {
        final decodedMessage = jsonDecode(editedMessage?.message ?? '');

        if (decodedMessage is List) {
          for (var data in decodedMessage) {
            final Map<String, dynamic> jsonData = data as Map<String, dynamic>;

            if (jsonData.containsKey('imageLocalPath') &&
                jsonData.containsKey('imageServerPath')) {
              editMessageImageList = decodedMessage
                  .map((data) =>
                      ImageData.fromJson(data as Map<String, dynamic>))
                  .toList();
              editMessageVideoList.clear();
              editMessageAudioList.clear();
              editMessageDocumentList.clear();
            } else if (jsonData.containsKey('videoLocalPath') &&
                jsonData.containsKey('videoResponse')) {
              editMessageVideoList = decodedMessage
                  .map((data) =>
                      VideoData.fromJson(data as Map<String, dynamic>))
                  .toList();
              editMessageImageList.clear();
              editMessageAudioList.clear();
              editMessageDocumentList.clear();
            } else if (jsonData.containsKey('audioLocalPath') &&
                jsonData.containsKey('audioServerPath')) {
              editMessageAudioList = decodedMessage
                  .map((data) =>
                      AudioData.fromJson(data as Map<String, dynamic>))
                  .toList();
              editMessageImageList.clear();
              editMessageVideoList.clear();
              editMessageDocumentList.clear();
            } else if (jsonData.containsKey('docsLocalPath') &&
                jsonData.containsKey('serverDocsName')) {
              editMessageDocumentList = decodedMessage
                  .map((data) =>
                      DocumentData.fromJson(data as Map<String, dynamic>))
                  .toList();
              editMessageImageList.clear();
              editMessageVideoList.clear();
              editMessageAudioList.clear();
            }
          }
        }
      } catch (e) {
        // If decoding fails, treat it as a normal text message
        print('Message: $message');
      }

      textFormFieldKey.currentState?.controller?.text =
          (editMessageImageList.isNotEmpty &&
                  editMessageImageList.first.chat != null &&
                  editMessageImageList.first.chat!.isNotEmpty)
              ? editMessageImageList.first.chat ?? ''
              : (editMessageVideoList.isNotEmpty &&
                      editMessageVideoList.first.chat != null &&
                      editMessageVideoList.first.chat!.isNotEmpty)
                  ? editMessageVideoList.first.chat ?? ''
                  : (editMessageAudioList.isNotEmpty &&
                          editMessageAudioList.first.chat != null &&
                          editMessageAudioList.first.chat!.isNotEmpty)
                      ? editMessageAudioList.first.chat ?? ''
                      : (editMessageDocumentList.isNotEmpty &&
                              editMessageDocumentList.first.chat != null &&
                              editMessageDocumentList.first.chat!.isNotEmpty)
                          ? editMessageDocumentList.first.chat ?? ''
                          : editedMessage?.message ?? "";
      notifyListeners();
    }
  }

  void sendEditMessage() {
    var messageIndex =
        listMessages.indexWhere((element) => element.id == editedMessage?.id);

    var editMessageString;

    if (editMessageImageList.isNotEmpty &&
        editMessageImageList.first.chat != null &&
        editMessageImageList.first.chat!.isNotEmpty) {
      editMessageImageList[0] = ImageData(
        chat: (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
        imageLocalPath: editMessageImageList[0].imageLocalPath,
        imageServerPath: editMessageImageList[0].imageServerPath,
      );

      //* Convert the list to a JSON string
      editMessageString = jsonEncode(
          editMessageImageList.map((data) => data.toJson()).toList());
    } else if (editMessageVideoList.isNotEmpty &&
        editMessageVideoList.first.chat != null &&
        editMessageVideoList.first.chat!.isNotEmpty) {
      editMessageVideoList[0] = VideoData(
        chat: (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
        videoLocalPath: editMessageVideoList[0].videoLocalPath,
        videoLocalThumbnail: editMessageVideoList[0].videoLocalThumbnail,
        videoResponse: editMessageVideoList[0].videoResponse,
      );

      //* Convert the list to a JSON string
      editMessageString = jsonEncode(
          editMessageVideoList.map((data) => data.toJson()).toList());
    } else if (editMessageAudioList.isNotEmpty &&
        editMessageAudioList.first.chat != null &&
        editMessageAudioList.first.chat!.isNotEmpty) {
      editMessageAudioList[0] = AudioData(
        chat: (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
        audioLocalPath: editMessageAudioList[0].audioLocalPath,
        audioName: editMessageAudioList[0].audioName,
        audioServerPath: editMessageAudioList[0].audioServerPath,
        duration: editMessageAudioList[0].duration,
      );

      //* Convert the list to a JSON string
      editMessageString = jsonEncode(
          editMessageAudioList.map((data) => data.toJson()).toList());
    } else if (editMessageDocumentList.isNotEmpty &&
        editMessageDocumentList.first.chat != null &&
        editMessageDocumentList.first.chat!.isNotEmpty) {
      editMessageDocumentList[0] = DocumentData(
        chat: (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
        docsLocalPath: editMessageDocumentList[0].docsLocalPath,
        docsName: editMessageDocumentList[0].docsName,
        serverDocsName: editMessageDocumentList[0].serverDocsName,
      );

      //* Convert the list to a JSON string
      editMessageString = jsonEncode(
          editMessageDocumentList.map((data) => data.toJson()).toList());
    } else {
      editMessageString =
          (textFormFieldKey.currentState?.controller?.text ?? '').trim();
    }

    print('==========++_+_++==???>> editMessageString : $editMessageString');

    var mId = editedMessage?.id ?? "";
    clearMessage();

    socket.emitWithAck("editMessage", data: {
      "mId": mId,
      "message": editMessageString,
      "userId": pref.userData?.id,
    }, handler: (data) async {
      // Log.debug("EditMessageResponse: $data");

      updateEditMessage(
          messageIndex: messageIndex, editMessageString: editMessageString);
    });
  }

  void updateEditMessage({
    required int messageIndex,
    required String editMessageString,
  }) {
    var messageData = listMessages[messageIndex].copyWith(
      message: drift.Value(editMessageString),
      isSelected: const drift.Value(0),
      isEdited: const drift.Value(true),
    );
    print("${messageData}),messageDatamessageDatamessageData");
    listMessages[messageIndex] = messageData;
    print(
        "${listMessages[messageIndex]}),3333333333333333333333333333333333333333333333333333");
    database.updateMessage(messageData);
    /*Message getData = await database.getMessageData(mId);
      Log.debug("GetMessageData: ${getData.toJson()}");*/
    notifyListeners();
  }

  void clearMessage() {
    onLongPress(isMessage: false);
    textFormFieldKey.currentState?.controller?.clear();
    textFormFieldKey.currentState?.controller?.selection =
        const TextSelection(baseOffset: 0, extentOffset: 0);
    PrimaryScrollController.of(context).animateTo(0,
        duration: const Duration(milliseconds: 300), curve: Curves.ease);
    editedMessage = null;
    isEdit = false;
    isDeleteForEveryOne = false;
    isSelfTyping = false;
    notifyListeners();
  }

  void onTapDeleteIcon({Message? message}) {
    List<Message> selectedList = [];
    if (message == null) {
      selectedList =
          listMessages.where((element) => element.isSelected == 1).toList();

      /*var deleteIndex = selectedList.indexWhere((element) =>
      ((element.deletedStatus == DeleteStatus.deleteForEveryOne.index) ||
          (element.readStatus == ReadStatus.pending.index)
          || (element.readStatus == ReadStatus.fail.index)) &&
          element.isSelected == 1);
      isDeleteForEveryOne = deleteIndex == -1;*/
    } else {
      // Log.debug("GetDeleteMessageObject: ${message.toJson()}");
      isDeleteForEveryOne = message.senderId == pref.userData?.id &&
          message.deletedStatus == 0 &&
          (message.readStatus != ReadStatus.fail.index &&
              message.readStatus != ReadStatus.pending.index);
      // Log.debug("GetDeleteMessageObject: $isDeleteForEveryOne");
      selectedList = [message];
    }

    showDialog(
        context: context,
        builder: (dialogContext) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(dialogContext).deleteMessage,
                    style: dialogContext.textTheme.headlineLarge
                        ?.copyWith(fontSize: 16),
                  ),
                  const Gap(16),
                  commonButton(
                      text: S.of(dialogContext).deleteForMe,
                      onTap: () {
                        Navigator.of(dialogContext).pop();
                        showDeleteConfirmation(
                            title: "${S.of(dialogContext).deleteForMe}?",
                            onTap: () {
                              deleteMessage(
                                  type: DeleteStatus.deleteForMe.index,
                                  messageList: selectedList);
                              Navigator.of(context).pop();
                            });
                      }),
                  if (isDeleteForEveryOne) ...[
                    const Gap(12),
                    commonButton(
                        text: S.of(dialogContext).deleteForEveryone,
                        onTap: () {
                          Navigator.of(dialogContext).pop();
                          showDeleteConfirmation(
                              title:
                                  "${S.of(dialogContext).deleteForEveryone}?",
                              onTap: () {
                                deleteMessage(
                                    type: DeleteStatus.deleteForEveryOne.index,
                                    messageList: selectedList);
                                Navigator.of(context).pop();
                              });
                        }),
                  ],
                  const Gap(12),
                  commonButton(
                      text: S.of(dialogContext).cancel,
                      onTap: () {
                        Navigator.of(dialogContext).pop();
                      }),
                ],
              ),
            ),
          );
        });
  }

  commonButton({required String text, required VoidCallback onTap}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.lightPurple,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
      child: Text(
        text,
        style: context.textTheme.labelLarge?.copyWith(fontSize: 14),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  void deleteMessage({required int type, required List<Message> messageList}) {
    //var messageIndex = listMessages.indexWhere((element) => element.isSelected == 1);
    var locallyDeleteMessage = List<Message>.from(messageList.where((element) =>
        element.readStatus == ReadStatus.pending.index ||
        element.readStatus == ReadStatus.fail.index));
    // Log.debug("GetLocallyDeleteMessageLength: ${locallyDeleteMessage.length}");
    locallyDeleteMessageFromDBAndList(
        messageList: locallyDeleteMessage, type: type);

    messageList = List<Message>.from(messageList.where((element) =>
        element.readStatus != ReadStatus.pending.index &&
        element.readStatus != ReadStatus.fail.index));

    var idList = messageList.map((e) => e.id).toList();
    // Log.debug("DeleteMessageId: $idList");

    clearMessage();

    socket.emitWithAck("deleteMessage", data: {
      "type": type,
      "mId": idList,
      "userId": pref.userData?.id,
    }, handler: (data) async {
      // Log.debug("DeleteMessageResponse: $data");

      locallyDeleteMessageFromDBAndList(messageList: messageList, type: type);
    });
  }

  void locallyDeleteMessageFromDBAndList(
      {required List<Message> messageList, required int type}) {
    for (var selectedElement in messageList) {
      var messageData = selectedElement.copyWith(
        isSelected: const drift.Value(0),
        deletedStatus: drift.Value(type),
      );
      // /Log.debug("SelectedMessageDelete: ${selectedElement.toJson()}");
      var messageIndex = listMessages
          .indexWhere((element) => element.id == selectedElement.id);
      if (messageIndex != -1) {
        if (messageData.deletedStatus == DeleteStatus.deleteForMe.index) {
          listMessages.removeAt(messageIndex);
        } else {
          listMessages[messageIndex] = messageData;
        }
        notifyListeners();
        database.updateMessage(messageData);
      }
    }
  }

  void updateDeleteMessage({
    required Message message,
  }) {
    /*var messageData = message.copyWith(
      deletedStatus: drift.Value(DeleteStatus.deleteForEveryOne.index),
    );*/
    // Log.debug("DeleteMessageJsonFromUpdate: ${message.toJson()}");
    var messageIndex =
        listMessages.indexWhere((element) => element.id == message.id);
    if (messageIndex != -1) {
      listMessages[messageIndex] = message;
      database.updateMessage(message);

      notifyListeners();
    }
  }

  void onTapClearChat() async {
    showDeleteConfirmation(
        title: S.of(context).areYouSureYouWantToClearTheChat,
        onTap: () async {
          Navigator.of(context).pop();
          listMessages.clear();
          socket.emit('deleteConversation', {
            "userId": pref.userData?.id,
            "receiverIds": [chatUser.id],
            "chatId": inboxDetails.chatId,
            "isPersonalChat": true
          });
          final uniqueId = const Uuid().v4();
          var message = Message(
            id: uniqueId,
            mId: uniqueId,
            message: isLocationShare
                ? getLocationJson()
                : (textFormFieldKey.currentState?.controller?.text ?? '')
                    .trim(),
            chatId: inboxDetails.chatId,
            msgType: MessageType.clearChat.index + 1,
            convType: ConvType.user.index + 1,
            readStatus: ReadStatus.pending.index,
            deletedStatus: 0,
            senderId: pref.userData?.id,
            // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
            geoTag: getGeoTagLocation(),
            receiverId: chatUser.id,
            userName: pref.userData?.fullName,
            userPhoto: getUserPhoto(),
            readDetails: {chatUser.id: null},
            deliveryDetails: {chatUser.id: null},
          );
          await database.deleteMessages(pref.userData!.id!, chatUser.id);
          // Log.debug("MessageAdded: ${message.toJson()}");
          database.insertMessage(message);
          getMessages();
          notifyListeners();
        });
  }

  void searchEnable() {
    isSearchEnable = !isSearchEnable;
    isSearch = false;
    notifyListeners();
  }

  void onSearchMessages(String keyword) async {
    List<Message> results = [];
    if (keyword.isEmpty) {
      //results = listMessages;
      searchListMessages = [];
      isSearch = false;
      notifyListeners();
    } else {
      results = listMessages
          .where(
            (inbox) =>
                (inbox.message?.toLowerCase().contains(keyword.toLowerCase()) ??
                    false),
          )
          .toList();
      //  Log.success("results :${results.length}");
      searchListMessages = results;
      isSearch = true;
      notifyListeners();
    }
  }

  void setFocus() {
    isSelfTyping = (textFormFieldKey.currentState?.controller?.text ?? '')
        .trim()
        .isNotEmpty;
    hideEmojiKeyboard();
    notifyListeners();
  }

  hideEmojiKeyboard() {
    if (emojiShowing) {
      emojiShowing = false;
      notifyListeners();
    }
  }

  void setEmpty() {
    currentChatId = "";
    // changeReadStatus();
    chatUser = ChatUser(id: "", name: "");
    _timer?.cancel();
    record.stop();
    timer?.cancel();
    timer = null;
    isRecording = false;

    notifyListeners();
  }

  void showDeleteConfirmation(
      {required String title, required VoidCallback onTap}) {
    showDialog(
      context: context,
      builder: (ctx) => DeleteMessageConfirmationDialog(
        subtitle: title,
        negativeButton: onTap,
      ),
    );
  }

  void openMessageInfo(Message message) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.3,
          maxChildSize: 0.3,
          minChildSize: 0.25,
          expand: false,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).messageInfo,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Text(
                    S.of(context).deliveredAt,
                    textAlign: TextAlign.start,
                    style:
                        context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                  ),
                  const Gap(4),
                  Text(
                    message.deliveryDetails == null ||
                            message.deliveryDetails?[chatUser.id] == null
                        ? ""
                        : DateTime.fromMillisecondsSinceEpoch(
                                message.deliveryDetails?[chatUser.id])
                            .toLocalString("MM/dd/yyyy hh:mm a"),
                    textAlign: TextAlign.start,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontSize: 14,
                    ),
                  ),
                  const Gap(12),
                  Text(
                    S.of(context).readAt,
                    textAlign: TextAlign.center,
                    style:
                        context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                  ),
                  const Gap(4),
                  Text(
                    message.readDetails == null ||
                            message.readDetails?[chatUser.id] == null
                        ? "-"
                        : DateTime.fromMillisecondsSinceEpoch(
                                message.readDetails?[chatUser.id])
                            .toLocalString("MM/dd/yyyy hh:mm a"),
                    textAlign: TextAlign.start,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontSize: 14,
                    ),
                  ),
                  const Gap(4),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String getLocationJson() {
    return jsonEncode(
      GeoTag(
          name: textFormFieldKey.currentState?.controller?.text.trim(),
          address: textFormFieldKey.currentState?.controller?.text.trim(),
          location: LocationData(coordinates: [long, lat], type: 'Point')),
    );
  }

  void getLocation() async {
    var isPermissionGranted =
        await PermissionHelper.location(context).checkPermissionGranted();
    if (!isPermissionGranted) {
      if (Platform.isAndroid) {
        locationPermissions(context, onSuccess: (isAllow) async {
          if (isAllow) {
            locationPermission = await PermissionHelper.location(context)
                .checkPermission(showDeniedDialog: true);
            // Log.debug("PermissionGranted $locationPermission");
            checkLocationPermission();
          }
        });
      } else {
        locationPermission = await PermissionHelper.location(context)
            .checkPermission(showDeniedDialog: true);
        checkLocationPermission();
      }
    } else {
      locationPermission = true;
      checkLocationPermission();
    }
  }

  Future<void> checkLocationPermission() async {
    if (locationPermission) {
      getContinueLocation();
      //setLatLong();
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

  Future<void> setLatLong() async {
    // Log.debug("PermissionGranted");
    Position position = await Geolocator.getCurrentPosition();
    var longitude = position.longitude;
    var latitude = position.latitude;
    // Log.debug("PermissionGranted_LAT_LNG: $latitude, $longitude");
    getAndSaveGeoTag(latitude: latitude, longitude: longitude);
  }

  openLocationView({required Message message, required MyActivity myActivity}) {
    if (isValidLocationPermission(
      isPublic: otherDataResponse?.locationPermission.withPublic ?? true,
      friendStatus: otherDataResponse?.friendStatus ?? 0,
      contact: otherDataResponse?.contact ?? 0,
      isLinkedContact:
          otherDataResponse?.locationPermission.withLinkedContact ?? false,
      isWhileUsingApp:
          otherDataResponse?.locationPermission.whileUsingApp ?? false,
      isNotShared: otherDataResponse?.locationPermission.notShared ?? false,
    )) {
      Navigator.of(context).pushNamed(
        MyLocationMapView.routeName,
        arguments: LocationMapArgument(
          myData: [myActivity],
          type: 'onDate',
          name: message.senderId == Singletons.I.pref.userData?.id
              ? null
              : message.userName,
          userImage: message.userPhoto ?? "",
          userId: message.senderId,
        ),
      );
    } else {
      commonSnackBar("user location sharing is not enabled");
    }
  }

  GeoTag? getGeoTagLocation() {
    if ((pref.userData?.permissions?.location.notShared ?? false) ||
        (pref.userData?.permissions?.location.whileUsingApp ?? false)) {
      return null;
    } else {
      return pref.geoTag;
    }
  }

  Future<void> onRightSwipe(Message message) async {
    // Log.debug("GetReadStatus: ${message.toJson()}");
    // Log.debug("i am in --------------------------------: ${message.toJson()}");
    if (message.deletedStatus != DeleteStatus.deleteForEveryOne.index) {
      // replyMessage = message;

      DateTime currentTime;
      //* Get the current UTC time and set it in the currentTime variable
      currentTime = await setCurrentTime();

      replyMessage = ReplyData(
        message: message.message ?? "",
        id: message.id,
        mId: message.mId,
        msgType: message.msgType ?? 1,
        senderId: message.senderId ?? "",
        receiverId: message.receiverId ?? "",
        convType: message.convType ?? 1,
        date: message.createdDate ?? currentTime,
        userName: message.userName ?? "",
        userPhoto: message.userPhoto ?? "",
      );
      isReply = true;
      //  Log.success("Close Chat 1 ::- ${replyMessage?.message}");
      notifyListeners();
    }
  }

  void closeReplyMode() {
    isReply = false;
    replyMessage = null;
    // Log.success("Close Chat 2 ::- ${replyMessage?.message}");
    notifyListeners();
  }

  void sendReplyMessage() {
    /*var message = Message(
        id: const Uuid().v4(),
        message: jsonEncode(
          ReplyMessageData(
            replyMessage: replyMessage!
                .copyWith(geoTag: const drift.Value(null))
                .toJson(),
            message: messageController.text.trim(),
          ),
        ),
        msgType: MessageType.reply.index + 1,
        chatId: inboxDetails.chatId,
        convType: ConvType.user.index + 1,
        readStatus: ReadStatus.pending.index,
        deletedStatus: 0,
        senderId: pref.userData?.id,
        geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false)
            ? null
            : pref.geoTag,
        receiverId: chatUser.id,
        createdDate: DateTime.now(),
        updatedDate: DateTime.now(),
        userName: pref.userData?.fullName,
        userPhoto: pref.userData?.profilePic);
    addAndSendMessage(message);
    closeReplyMode();*/
  }

  Future<ReplyData> getReplyMessage() async {
    DateTime currentTime;
    //* Get the current UTC time and set it in the currentTime variable
    currentTime = await setCurrentTime();
    var message = ReplyData(
      id: replyMessage!.id,
      mId: replyMessage?.mId,
      message: replyMessage?.message ?? "",
      msgType: replyMessage?.msgType ?? 1,
      convType: replyMessage?.convType ?? 1,
      senderId: replyMessage?.senderId ?? "",
      receiverId: replyMessage?.receiverId ?? "",
      date: replyMessage?.date ?? currentTime,
      userName: replyMessage?.userName ?? "",
      userPhoto: replyMessage?.userPhoto ?? "",
    );
    closeReplyMode();
    return message;
  }

  void jumpOnMessage(Message message) {
    var index = listMessages.indexWhere((element) => element.id == message.id);
  }

  void onReplyMessageTap({required Message message}) {
    int selectIndex =
        listMessages.indexWhere((element) => element.id == message.id);

    notifyListeners();
  }

  void sendReactMessage(Object reaction, Message message) {
    print('==============>>>> > > > > SEND');
    int selectIndex =
        listMessages.indexWhere((element) => element.id == message.id);

    var reactionList = List<ReactionData>.from(message.reaction ?? []);
    var alreadyReactIndex = reactionList.indexWhere((element) =>
        element.reactionById == pref.userData?.id &&
        element.reactionEmoji == reaction.toString());

    ReactionData reactionData = ReactionData(
      reactionEmoji: reaction.toString(),
      reactionById: pref.userData?.id ?? "",
      reactionByName: pref.userData?.userName ?? pref.userData?.fullName ?? "",
      reactionByImage: pref.userData?.profilePic ?? "",
    );
    // Log.debug("GetReactionData: ${reactionData.toJson()}");
    var addReaction = "";
    var removeReaction = "";

    if (alreadyReactIndex != -1) {
      removeReaction = reaction.toString();
      reactionList.removeAt(alreadyReactIndex);
    } else {
      addReaction = reaction.toString();
      reactionList.add(reactionData);
    }

    var messageData = listMessages[selectIndex].copyWith(
      isSelected: const drift.Value(0),
      reaction: drift.Value(reactionList),
    );

    // Log.debug("GetReactionMessageData: ${messageData.toJson()}");

    listMessages[selectIndex] = messageData;
    isLongPress = false;
    database.insertMessage(messageData);
    notifyListeners();

    socket.emit("reactionMessage", {
      "mId": message.mId ?? message.id,
      "userId": pref.userData?.id ?? "",
      "reaction": reactionData,
      "addReaction": addReaction,
      "removeReaction": removeReaction,
      "convTypes": message.convType,
    });
  }

  void viewAllChatReaction(Message message) {
    var reactionList = List<ReactionData>.from(message.reaction ?? []);
    var myReactionIndex = reactionList
        .indexWhere((element) => element.reactionById == pref.userData?.id);

    if (myReactionIndex != -1) {
      var myReactionData = reactionList[myReactionIndex];
      reactionList.removeAt(myReactionIndex);
      reactionList.insert(0, myReactionData);
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          maxChildSize: 0.4,
          minChildSize: 0.35,
          expand: false,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              color: Colors.white,
              padding: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "message reaction",
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  const Divider(
                    color: AppColor.border,
                  ),
                  const Gap(12),
                  Expanded(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var reactionData = reactionList[index];
                        return ListTile(
                          onTap: () {
                            if (reactionData.reactionById ==
                                (pref.userData?.id ?? "")) {
                              // Log.debug("RemovedReaction");
                              sendReactMessage(
                                  reactionData.reactionEmoji, message);
                              Navigator.of(context).pop();
                            }
                          },
                          leading: AppImage.circleNetwork(
                            Singletons.I.environment.config.imageUrl +
                                (reactionData.reactionByImage),
                            size: 46,
                            placeHolder: AppImages.userProfilePlaceHolder,
                          ),
                          title: Text(
                            reactionData.reactionById ==
                                    (pref.userData?.id ?? "")
                                ? "you"
                                : reactionData.reactionByName,
                            style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                height: 0.5,
                                overflow: TextOverflow.ellipsis),
                          ),
                          subtitle: reactionData.reactionById ==
                                  (pref.userData?.id ?? "")
                              ? Text(
                                  "tap to remove",
                                  style:
                                      context.textTheme.displaySmall?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    height: 0.5,
                                    overflow: TextOverflow.ellipsis,
                                    color: context.colorScheme.primary,
                                  ),
                                )
                              : null,
                          trailing: Text(
                            reactionData.reactionEmoji,
                            style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 24,
                                overflow: TextOverflow.ellipsis),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(4),
                      itemCount: reactionList.length,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<List<ReactionData>> getGroupByReact(Message message) async {
    List<ReactionData> reactionList =
        List<ReactionData>.from(message.reaction ?? []);
    Map<String, List<ReactionData>> myData = reactionList.groupByDuplicate((e) {
      return e.reactionEmoji;
    });

    // Log.debug("GetReactionGroupBy: $myData");
    return reactionList;
  }

  void openEmojiKeyboard(Message message) {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    emojiShowing = true;
    selectedReactionMessage = message;
    notifyListeners();
  }

  void closeEmojiKeyboard(Emoji? emoji) {
    if (emoji != null) {
      sendReactMessage(emoji.emoji, selectedReactionMessage!);
    }
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    emojiShowing = false;
    selectedReactionMessage = null;
    notifyListeners();
  }

  void getContinueLocation() {
    if (!locationPermission) {
      return;
    }
    // Log.debug("getContinueLocationCalled");

    _timer ??= Timer.periodic(const Duration(seconds: 30), (Timer timer) async {
      if (!(pref.userData?.permissions?.location.notShared ?? false) &&
          pref.isForeground &&
          pref.isLogin /* && !(pref.userData?.permissions?.location.whileUsingApp ?? false)*/) {
        Position position = await Geolocator.getCurrentPosition();
        var newLongitude = position.longitude;
        var newLatitude = position.latitude;

        double distance = calculateDistance(
          latitude,
          longitude,
          newLatitude,
          newLongitude,
        );

        if (distance >= 0.5) {
          if (!(pref.userData?.permissions?.location.notShared ??
              false) /*&& Platform.isIOS*/) {
            latitude = newLatitude;
            longitude = newLongitude;

            /// Update location
            await getAndSaveGeoTag(
                latitude: newLatitude, longitude: newLongitude);
          }
        }
      }
    });
  }

  String getUserPhoto() {
    return isProfileImageShow(
      profileImgPermission: pref.userData?.permissions?.profilePic ?? 0,
      friendStatus: otherDataResponse?.friendStatus ?? 0,
      followStatus: otherDataResponse?.isFollow ?? 0,
    )
        ? (pref.userData?.profilePic ?? "")
        : "";
  }
}

class PopupMenuData {
  final int id;
  final String name;
  final String image;

  const PopupMenuData({
    required this.id,
    required this.name,
    required this.image,
  });
}
