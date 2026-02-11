part of 'group_chat_view.dart';

class GroupChatProvider extends BaseProvider {
  bool isRecording = false;
  // var record = AudioRecorder();
  var record = RecorderController();
  DateTime? startTime;
  ReplyData? replyMessage;
  static const double size = 55;
  bool isReply = false;
  GroupMember groupMember = GroupMember();
  String? adminId;
  String? memberId;
  List<Map<String, dynamic>> allAdminAndMemberData = [];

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
  bool isMyGrp = true;
  bool isGrpActive = true;
  bool isGrpDeleted = false;
  InboxDetails inboxDetails;

  List<Message> searchListMessages = <Message>[];
  bool isSearch = false;

  bool isSearchEnable = false;
  bool isAttachmentSending = false;

  //*Pagination helpers
  Completer<void> _completer = Completer();
  bool _isInProgress = false;
  bool get isInProgress => _isInProgress;

  void searchEnable() {
    isSearchEnable = !isSearchEnable;
    isSearch = false;
    notifyListeners();
  }

  // TextEditingController messageController = TextEditingController();
  GlobalKey<FlutterMentionsState> textFormFieldKey =
      GlobalKey<FlutterMentionsState>();
  FocusNode messageFocus = FocusNode();
  bool isOnline = false;
  bool isSelfTyping = false;
  bool isTyping = false;
  String typingBy = "";
  bool isLoading = false;
  bool reachAtEnd = false;
  String? imagePath;
  bool flag = false;
  bool isLocationShare = false;
  double lat = 0;
  double long = 0;
  List<Message> listMessages = <Message>[];
  List<Message> failMessagesList = <Message>[];
  MediaFileModel selectedMediaFileModel =
      const MediaFileModel(selectedLocalFiles: [], tumbnailsList: [], type: '');
  List<ImageData> editMessageImageList = [];
  List<VideoData> editMessageVideoList = [];
  List<AudioData> editMessageAudioList = [];
  List<DocumentData> editMessageDocumentList = [];

  ///Copy Message
  bool isLongPress = false;
  bool isOnlyMessageCopy = true;
  bool isForward = false;
  bool isEdit = false;
  bool isDeleteForEveryOne = false;
  int selectedCount = 0;

  bool locationPermission = false;
  var longitude = 0.0;
  var latitude = 0.0;
  Timer? _timer;

  Message? editedMessage;

  TextEditingController searchController = TextEditingController();

  late Group group;
  ValueNotifier<bool> isScrollDownButtonVisible = ValueNotifier(false);

  ValueNotifier<String?> audioFilePath = ValueNotifier('');
  ValueNotifier<String?> audioFileDuration = ValueNotifier('');
  ValueNotifier<bool> isConfirmation = ValueNotifier(false);
  String? mediaServerPath;
  String? videoServerPath;
  String? audioServerPath;
  String? idImageServerPath;

  List<PopupMenuData> popUpMenu = [];
  OtherUserDataResponse? otherDataResponse;

  bool emojiShowing = false;
  Message? selectedReactionMessage;

  GroupChatProvider(super.context, this.inboxDetails) {
    group = inboxDetails.groupData!;
    currentChatId = group.id;
    // checkIsMyGrp();
    // Log.debug("GetInboxDetailsData: ${inboxDetails.toJson()}");
    Timer.run(() async {
      DateTime currentTime;
      //* Get the current UTC time and set it in the currentTime variable
      currentTime = await setCurrentTime();

      await database.readAllMessagesByUser(
          inboxDetails.chatId, pref.userData!.id!);

      socket.emit("messageStatus", {
        "to": inboxDetails.chatId,
        "chatId": inboxDetails.chatId,
        "type": inboxDetails.type,
        "from": pref.userData?.id,
        "event": "readAllMessages",
        "time": currentTime.millisecondsSinceEpoch
      });
      listSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);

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
    });
    getLocation();
    getMessages(isFromNew: true);
    Timer.run(() async {
      if (listMessages.length < 15) {
        await _fetchAndInsertGroupMessages();
      }
      await _fetchAndInsertGroupMessages(shouldFetchLatest: true);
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

  void checkIsMyGrp() {
    List<ChatUser> membersAdminList = [];
    membersAdminList = List<ChatUser>.from(inboxDetails.members ?? [])
      ..addAll(List<ChatUser>.from(inboxDetails.admins ?? []));
    //  Log.debug("GetMembersAdminListLength: ${membersAdminList.length}");
    isMyGrp = membersAdminList
        .where((element) => element.id == pref.userData?.id)
        .toList()
        .isNotEmpty;
    //  Log.debug("CheckIsMyGroup: $isMyGrp");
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

  //* Retrieve the data of group members and admins, and store it in the groupMember variable for processing mentions
  void getGroupMember() async {
    print('++++++ ++ +======== > CALL');
    print('++++++ ++ +======== > ${inboxDetails.groupId}');
    if (!inboxDetails.isDeletedGroup) {
      await processData<GroupMember>(
        _chatRepository.getGroup(id: inboxDetails.groupId),
        showLoading: true,
        onSuccess: (data) {
          print('++++++ ++ +======== > DATA :  $data');
          groupMember = data;
          for (var element in groupMember.admins!) {
            if (Singletons.I.pref.userData!.id == element.userId) {
              adminId = element.userId;
            }
          }
          for (var elements in groupMember.members!) {
            if (Singletons.I.pref.userData!.id == elements.userId) {
              memberId = elements.userId;
            }
          }
          setAllAdminAndMemberList();

          notifyListeners();
        },
        onLoading: (isLoading) {
          print('++++++ ++ +======== > LOADING');
        },
        onFailure: (exception) {
          print('++++++ ++ +======== > FAIL');
        },
      );
    } else {
      groupMember.isEvent = true;
      notifyListeners();
    }
  }

  List<Members> getGroupMemberList() {
    return List<Members>.from(groupMember.admins ?? [])
      ..addAll((groupMember.members ?? []));
  }

  //* Set that the data of Admin and Members for processing mentions
  void setAllAdminAndMemberList() {
    List<Map<String, dynamic>> combinedData = [];

    if (groupMember.admins != null) {
      combinedData.addAll(groupMember.admins!
          .map((admin) => {
                "display": admin.name,
                "userName": admin.userName,
                "id": admin.userId,
                "photo": admin.image,
                "role": 'admin'
              })
          .toList());
    }

    if (groupMember.members != null) {
      combinedData.addAll(groupMember.members!
          .map((member) => {
                "display": member.name,
                "userName": member.userName,
                "id": member.userId,
                "photo": member.image,
                "role": 'member'
              })
          .toList());
    }

    // Sort combined data by the length of the 'display' field (name) in descending order
    combinedData
        .sort((a, b) => b['display'].length.compareTo(a['display'].length));

    // Add the sorted combined data to the final list
    allAdminAndMemberData.addAll(combinedData);

    print('====++++++_+-======+++> $allAdminAndMemberData');
  }

  onAudioCancel() {
    timer?.cancel();
    record.dispose();
    //* Fix incorrect duration issue
    recordDuration = "00:00";
    isLocked = false;
    isConfirmation.value = false;

    notifyListeners();
  }

  onTapButtonRecord(String filePath, String voiceDuration, String chat) {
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

  /*Future<void> getImage({required prefix.ImageSource imageSource}) async {
    XFile? pickFile = await prefix.ImagePicker().pickImage(source: imageSource);
    File file = File(pickFile!.path);
    selectImagePath = file.path;

    print("selectImagePath => $selectImagePath");

    Timer(const Duration(milliseconds: 300), () {
      var controller = PrimaryScrollController.of(context);
      controller?.let((it) {
        controller.animateTo(
          controller.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      });
    });

    onSelectImage(file);
  }*/

  // Future<void> getImage({required prefix.ImageSource imageSource}) async {
  //   XFile? pickFile = await prefix.ImagePicker()
  //       .pickImage(source: imageSource, imageQuality: 30);
  //   File file = File(pickFile!.path);
  //   selectImagePath = file.path;

  //   // print("selectImagePath => $selectImagePath");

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

  // void uploadVideo(String selectImagePath, String thumb) {
  //   processData<VideoResponse>(
  //     _authRepository.uploadVideoForBusiness(videoPath: selectImagePath),
  //     onSuccess: (data) {
  //       mediaServerPath = null;
  //       idImageServerPath =
  //           "https://eade-136-232-118-126.in.ngrok.io/uploads/video/" +
  //               data.thumbnail;
  //       videoServerPath = data.video;
  //       notifyListeners();
  //     },
  //   );
  // }

  // void onRecordVideoTap({required ImageSource videoSource}) async {
  //   final videoRecord = await prefix.ImagePicker().pickVideo(
  //     source: videoSource,
  //   );

  //   // MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //   //   videoRecord!.path,
  //   //   quality: VideoQuality.LowQuality,
  //   //   deleteOrigin: false,
  //   //   includeAudio: true,
  //   // );

  //   final fileName = await VideoThumbnail.thumbnailFile(
  //     video: videoRecord!.path!,
  //     // thumbnailPath: (await path_provider.getExternalStorageDirectory())!.path,
  //     thumbnailPath: Platform.isIOS
  //         ? (await path_provider.getApplicationDocumentsDirectory()).path
  //         : (await path_provider.getExternalStorageDirectory())!.path,
  //     imageFormat: ImageFormat.JPEG,
  //     maxHeight: 64,
  //     quality: 100,
  //   );
  //   if (videoRecord.path!.isNotEmpty) {
  //     if (isFileSupported(videoRecord.path)) {
  //       if (isFileLarge(videoRecord.path,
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
        "";
  }

  void onStartRecording(String min, String sec) {
    recordDuration = "$min:$sec";
    //  Log.debug("recordDuration :: $recordDuration");
    notifyListeners();
  }

  Future<void> onTapLongPress() async {
    if (await RecorderController().checkPermission()) {
      isRecording = true;
      // record = AudioRecorder();
      record = RecorderController();
      // var audioPath = "${(await getExternalStorageDirectory())!.path}/audio_${DateTime.now().millisecondsSinceEpoch}"
      //     ".mp3";
      var audioPath = Platform.isIOS
          ? "${(await path_provider.getTemporaryDirectory()).path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a"
          : "${(await path_provider.getExternalStorageDirectory())!.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a";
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
    }
  }

  Future<void> _onBusEvent(BusEvent event) async {
    print("On Bus Event...................");
    switch (event.tag) {
      case "reactionMessage":
        var message = event.data as Message;
        var messageIndex =
            listMessages.indexWhere((element) => element.id == message.id);
        print("1111111-------------------------------------------");
        // Log.debug("ReactionMessageFire: $messageIndex, ${message.message}");

        if (messageIndex != -1) {
          listMessages[messageIndex] = message;
          notifyListeners();
        }
        break;
      case "updateProfile":
        print("22222222-------------------------------------------");
        var user = event.data as ChatUser;
        // business = bus;
        //notifyListeners();
        break;
      case "message":
        print("3333333333-------------------------------------------");
        //  Log.debug("GetMessageEventFromGroup");
        var message = event.data as Message;
        //  Log.debug("GetMessageData: ${message.toJson()}");
        if (inboxDetails.groupId == message.groupId) {
          // await database.enableChat(message.senderId!);
          await database.readMessage({"mId": message.id});
          if (listMessages
              .where((element) => element.id == message.id)
              .toList()
              .isEmpty) {
            listMessages.add(message);
            listMessages = List<Message>.from(
                listMessages.distinctBy((u) => u.id).toList());
          }
          notifyListeners();
          PrimaryScrollController.of(context)?.animateTo(0,
              duration: const Duration(milliseconds: 300), curve: Curves.ease);

          DateTime currentTime;
          //* Get the current UTC time and set it in the currentTime variable
          currentTime = await setCurrentTime();

          if (message.msgType != MessageType.groupAction.index + 1) {
            socket.emit("messageStatus", {
              "to": inboxDetails.chatId,
              "chatId": inboxDetails.chatId,
              "type": inboxDetails.type,
              "from": pref.userData?.id,
              "event": "readMessage",
              "mId": message.id,
              "time": currentTime.millisecondsSinceEpoch
            });
          }

          if (message.msgType == MessageType.groupAction.index + 1) {
            print(
                "3333333333  111111-------------------------------------------");
            AddRemoveMemberData addRemoveMemberData =
                AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));
            //   Log.debug("addRemoveMemberDataFromEditInfo: ${addRemoveMemberData.toJson()}");
            if (addRemoveMemberData.type == GroupAction.updateGroupInfo.value) {
              print(
                  "3333333333 222222222-------------------------------------------");
              AddEditGroupData addEditGroupData = AddEditGroupData.fromJson(
                  jsonDecode(addRemoveMemberData.message ?? ""));
              // Log.debug("addEditGroupDataFromEditInfo: ${addEditGroupData.toJson()}");
              editGroupInfo(addEditGroupData);
            } else if (addRemoveMemberData.type ==
                GroupAction.someOneRemoveMe.value) {
              print(
                  "3333333333 333333333-------------------------------------------");
              (inboxDetails.members ?? []).removeWhere((element) =>
                  element.id == addRemoveMemberData.affectedUserId);
              inboxDetails =
                  inboxDetails.copyWith(members: inboxDetails.members);
              notifyListeners();
            } else if (addRemoveMemberData.type ==
                    GroupAction.someOneAddMe.value ||
                addRemoveMemberData.type == GroupAction.joinMember.value) {
              print(
                  "3333333333 44444444-------------------------------------------");
              var chatUser = ChatUser(
                  id: addRemoveMemberData.affectedUserId,
                  name: addRemoveMemberData.affectedUserDetail);
              (inboxDetails.members ?? []).add(chatUser);
              notifyListeners();
            } else if (addRemoveMemberData.type ==
                GroupAction.removeAdmin.value) {
              print(
                  "3333333333 55555555-------------------------------------------");
              (inboxDetails.admins ?? []).removeWhere((element) =>
                  element.id == addRemoveMemberData.affectedUserId);
              inboxDetails = inboxDetails.copyWith(admins: inboxDetails.admins);
              notifyListeners();
            } else if (addRemoveMemberData.type == GroupAction.addAdmin.value) {
              print(
                  "3333333333 66666666-------------------------------------------");
              var chatUser = ChatUser(
                  id: addRemoveMemberData.affectedUserId,
                  name: addRemoveMemberData.affectedUserDetail);
              (inboxDetails.admins ?? []).add(chatUser);
              notifyListeners();
            }
          }
          checkGroupActiveOrNot();
          checkGrpDeleted();
        }
        break;
      case "online":
        print("4444444-------------------------------------------");
        var status = event.data["status"];
        var userId = event.data["from"];

        if (userId == group.id) {
          isOnline = status == 1;
          notifyListeners();
        }
        break;
      case AppConstants.addInGroup:
        print("55555555-------------------------------------------");
        //Log.debug("EventBusAddInGroup");
        isMyGrp = true;
        notifyListeners();
        break;
      case AppConstants.removeFromGroup:
        print("66666666-------------------------------------------");
        // Log.debug("EventBusRemoveFromGroup");
        isMyGrp = false;
        notifyListeners();
        break;
      case AppConstants.sendFailMessage:
        print("777777777777777777-------------------------------------------");
        getMessages();
        break;
      case "editGroupInfo":
        print("88888888888-------------------------------------------");
        var addEditGroupData = event.data as AddEditGroupData;
        // Log.debug("addEditGroupDataFromChat: ${addEditGroupData.toJson()}");
        editGroupInfo(addEditGroupData);
        break;
      case "editMessage":
        print("99999999999999-------------------------------------------");
        var message = event.data as Message;
        var messageIndex =
            listMessages.indexWhere((element) => element.id == message.mId);
        //  Log.debug("EditMessageFire: $messageIndex, ${message.message}");

        if (messageIndex != -1) {
          print("Update Edit Message--------");
          updateEditMessage(
              messageIndex: messageIndex,
              editMessageString: message.message ?? "");
        }
        break;
      case "deleteMessage":
        print("10000000000000-------------------------------------------");
        var message = event.data as Message;
        updateDeleteMessage(message: message);
        break;
      case "deleteAllMessage":
        print("111111 111111 11-------------------------------------------");
        var groupId = event.data as String;
        // Log.debug("GetGroupIdFromAllMessages: $groupId");
        if (group.id == groupId) {
          deleteAllMessages();
        }
        break;
      case "typing":
        print("122222222-------------------------------------------");
        var status = event.data["status"];
        var userId = event.data["from"];
        var chatId = event.data["to"];
        var userName = event.data["userName"];

        if (chatId == inboxDetails.chatId && userId != pref.userData?.id) {
          isTyping = status == 1;
          typingBy = status == 1 ? userName : "";
          notifyListeners();
        }
        break;
      case "readAllMessages":
        print("13-------------------------------------------");
        getMessages();
        break;
      case "readMessage":
        print("14-------------------------------------------");
        Log.error("readMessage group:::");

        var mId = event.data["mId"];

        var messageList = List<Message>.from(listMessages);
        var index = messageList.indexWhere((element) => element.id == mId);

        if (index != -1) {
          bool allRead = !messageList[index].readDetails!.containsKey(null);
          var readDetails = messageList[index].readDetails ?? {};
          readDetails[event.data["from"]] = event.data["time"];

          var chat = allRead
              ? messageList[index].copyWith(readDetails: dr.Value(readDetails))
              : messageList[index].copyWith(
                  readStatus: const dr.Value(3),
                  readDetails: dr.Value(readDetails));

          messageList
            ..removeAt(index)
            ..insert(index, chat);

          listMessages = messageList;
          // searchListMessages = listMessages;

          notifyListeners();
        }
        break;
      case "delivered":
        print("15-------------------------------------------");
        var mId = event.data["mId"];
        var messageList = List<Message>.from(listMessages);
        var index = messageList.indexWhere(
            (element) => element.id == mId && element.readStatus! < 3);

        if (index != -1) {
          bool allDelivery =
              !messageList[index].deliveryDetails!.containsKey(null);
          var deliveryDetails = messageList[index].deliveryDetails ?? {};
          deliveryDetails[event.data["from"]] = event.data["time"];

          var chat = allDelivery
              ? messageList[index]
                  .copyWith(deliveryDetails: dr.Value(deliveryDetails))
              : messageList[index].copyWith(
                  readStatus: const dr.Value(2),
                  deliveryDetails: dr.Value(deliveryDetails));

          messageList
            ..removeAt(index)
            ..insert(index, chat);

          listMessages = messageList;

          DateTime currentTime;
          //* Get the current UTC time and set it in the currentTime variable
          currentTime = await setCurrentTime();

          notifyListeners();
          socket.emit("messageStatus", {
            "to": inboxDetails.chatId,
            "from": pref.userData?.id,
            "event": "readMessage",
            "chatId": inboxDetails.chatId,
            "mId": messageList[index].id,
            "time": currentTime.millisecondsSinceEpoch
          });
          break;
        }
        break;
      case "blockUnblock":
      case "blockUnblockUpdate":
        print("16-------------------------------------------");
        inboxDetails.blockedByThem = event.data["status"];
        notifyListeners();
        break;
    }
  }

  /*@override
  void dispose() {
    for (var subscription in listStreamSubscription) {
      subscription.cancel();
    }
    super.dispose();
  }*/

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
    }
    Future.delayed(const Duration(seconds: 3), () {
      if (isSelfTyping) {
        isSelfTyping = (textFormFieldKey.currentState?.controller?.text ?? '')
            .trim()
            .isNotEmpty;
        // isSelfTyping = messageController.text.trim().isNotEmpty;
      }
      sendTyping(0);
    });

    notifyListeners();
    // print("value >> $value");
  }

  // Function to format mentions and collect mentioned user IDs
  String formatMentions(String text, List<Map<String, dynamic>> usersList,
      List<Map<String, dynamic>> mentionedUserIds) {
    // Create a regular expression to match @mentions followed by a space or end of line
    RegExp mentionRegex = RegExp(r'@(\w+(?:\s\w+)*)(?=\s|$)');

    // Use a list to build the formatted message
    List<String> formattedParts = [];
    int lastIndex = 0;

    // Replace mentions with formatted text
    mentionRegex.allMatches(text).forEach((match) {
      // Add text before the mention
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
        formattedParts.add('@$mention'); // Return original if user not found
      }

      lastIndex = match.end;
    });

    // Add remaining text after the last mention
    formattedParts.add(text.substring(lastIndex));

    print('========_++_+_++++ > formattedParts: $formattedParts');
    return formattedParts.join('');
  }

  String replaceUserNames(String message, List<Map<String, dynamic>> userNames,
      List<Map<String, dynamic>> mentionedUserIds) {
    // Create a set to track mentioned user IDs, ensuring type safety
    Set<String> mentionedUserIdsSet =
        mentionedUserIds.map((user) => user['userId'] as String).toSet();

    // Loop through each userName map in the userNames list
    for (Map<String, dynamic> userName in userNames) {
      // Escape any special characters in the display name for RegExp
      String escapedUserName = RegExp.escape(userName['display']);
      // Create a regular expression pattern to find the mention
      RegExp userNamePattern = RegExp('@$escapedUserName');

      // Check if the userNamePattern is found in the message
      if (userNamePattern.hasMatch(message)) {
        // Replace occurrences of the display name in the message with the formatted mention
        message =
            message.replaceAll(userNamePattern, '<:${userName['display']}>');

        // Add the user ID to the mentionedUserIds list if not already present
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

  Future<void> onSendMessageButtonTap() async {
    print('++++++ ++ +======== > ONTAP');
    goToBottom();

    // Get the current message text
    String messageText =
        (textFormFieldKey.currentState?.controller?.text ?? '').trim();

    print(
        '========_++_+_++++ > ${(textFormFieldKey.currentState?.controller?.text ?? '').trim()}');
    // List to hold mentioned user IDs
    List<Map<String, dynamic>> mentionedUserIds = [];

    // Format the message with mentions
    messageText =
        replaceUserNames(messageText, allAdminAndMemberData, mentionedUserIds);
    // messageText =
    //     formatMentions(messageText, allAdminAndMemberData, mentionedUserIds);

    print('========_++_+_++++ > $messageText');
    print('========_++_+_++++ > Mentioned User IDs: $mentionedUserIds');

    if (messageText.isNotEmpty ||
        selectedMediaFileModel.selectedLocalFiles.isNotEmpty) {
      if (isEdit) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(
                jsonDecode(editedMessage?.message ?? ""));
        //* Check if the edited message is the same as the original message
        if (groupTextMessageData.message != messageText) {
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
        Message message;
        final uniqueId = const Uuid().v4();

        DateTime currentTime;
        //* Get the current UTC time and set it in the currentTime variable
        currentTime = await setCurrentTime();

        message = Message(
          id: uniqueId,
          mId: uniqueId,
          message: isLocationShare
              ? getMessageJson(getLocationJson())
              : getMessageJson(messageText),
          msgType: isLocationShare
              ? MessageType.location.index + 1
              : MessageType.text.index + 1,
          groupId: group.id,
          convType: ConvType.group.index + 1,
          chatId: inboxDetails.chatId,
          readStatus: ReadStatus.pending.index,
          deletedStatus: 0,
          senderId: pref.userData?.id,
          geoTag: getGeoTagLocation(group.private),
          receiverId: group.id,
          createdDate: currentTime,
          updatedDate: currentTime,
          readDetails: generateEmptyDetails(),
          deliveryDetails: generateEmptyDetails(),
          replyMessage: isReply ? await getReplyMessage() : null,
          userName: pref.userData?.fullName,
          mentionedUser: mentionedUserIds,
          userPhoto: getUserPhoto(),
        );
        addAndSendMessage(message);

        socket.emitWithAck("groupMessage", data: message.toJson(),
            handler: (data) async {
          print(
              "ACK_MESSAGE->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> Group : $data");
          message = message.copyWith(
              readStatus: dr.Value(ReadStatus.sent.index),
              messageId: dr.Value(data['messageId']));

          var index =
              listMessages.indexWhere((element) => element.id == message.id);
          listMessages[index] = message;
          database.insertMessage(message);
          notifyListeners();

          PrimaryScrollController.of(context)?.animateTo(0,
              duration: const Duration(milliseconds: 300), curve: Curves.ease);
        });
      }
      sendTyping(0);
    }
  }

  void addAndSendMessage(Message message) {
    message = message.copyWith(mId: dr.Value(message.id));
    listMessages.add(message);
    database.insertMessage(message);
    isLocationShare = false;
    isSelfTyping = false;
    isReply = false;
    textFormFieldKey.currentState?.controller?.clear();
    textFormFieldKey.currentState?.controller?.selection =
        const TextSelection(baseOffset: 0, extentOffset: 0);
    // messageController.clear();
    // messageController.selection =
    //     const TextSelection(baseOffset: 0, extentOffset: 0);
    notifyListeners();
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

    socket.emitWithAck('getMessagesUsingChatIdByLastId',
        data: {"chatId": inboxDetails.chatId, 'lastId': lastMessage.messageId},
        handler: (mData) async {
      print('======got it: ${mData}');
      for (var j = 0; j < mData.length; j++) {
        if (mData[j]["geoTag"] is GeoTag) {
          mData[j]["geoTag"] = mData[j]["geoTag"].toJson();
        } else {
          if (mData[j]["geoTag"] != null) {
            mData[j]["geoTag"] = GeoTag.fromJson(mData[j]["geoTag"]);
          }
        }

        // if (mData[j]["replyMessage"] is ReplyData) {
        //   mData[j]["replyMessage"] = mData[j]["replyMessage"].toJson();
        // } else {
        //   if (mData[j]["replyMessage"] != null) {
        //     mData[j]["replyMessage"] =
        //         ReplyData.fromJson(mData[j]["replyMessage"]);
        //   }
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

        if (mData[j]["reaction"] != null) {
          mData[j]["reaction"] = (mData[j]["reaction"] as List)
              .map((e) => ReactionData.fromJson(e))
              .toList();
        }

        if (mData[j]["id"] == null) {
          mData[j]["id"] = mData[j]["mId"];
        } else if (mData[j]["mId"] == null) {
          mData[j]["mId"] = mData[j]["id"];
        }
        mData[j]['messageId'] = mData[j]['_id'];
        Message message = Message.fromJson(mData[j]);
        if (message.msgType == 7) {
          AddRemoveMemberData addRemoveMemberData =
              AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));

          await database.insertMessage(message);
          listMessages.insert(0, message);
          bool isActive = false;
          List<ChatUser>? membersList =
              List<ChatUser>.from(inboxDetails.members ?? []);
          if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
            membersList.removeWhere((element) {
              return element.id == addRemoveMemberData.actionUserId;
            });
            isActive = true;
          } else if (addRemoveMemberData.type ==
              GroupAction.someOneRemoveMe.value) {
            membersList.removeWhere((element) {
              return element.id == addRemoveMemberData.affectedUserId;
            });

            isActive = addRemoveMemberData.affectedUserId != pref.userData?.id;
            if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
              Singletons.I.eventBus.fire(AppConstants.removeFromGroup, true);
            }
          } else if (addRemoveMemberData.type ==
              GroupAction.someOneAddMe.value) {
            //Log.debug("AddUserInGroup");
            membersList.add(ChatUser(
                id: addRemoveMemberData.affectedUserId,
                name: addRemoveMemberData.affectedUserDetail));
            isActive = true;
            if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
              Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
            }
          }

          var conversationData = addRemoveMemberData.type == 2
              ? database.getGroupConversationDeActive(
                  pref.userData?.id, inboxDetails.groupId)
              : database.getGroupConversation(
                  pref.userData?.id, inboxDetails.groupId);

          var gData = await conversationData.get();
          if (gData.isNotEmpty) {
            var conversationData1 = gData[0].copyWith(
                id: gData[0].id,
                members: dr.Value(membersList),
                active: dr.Value(isActive));

            await database.insertConversation(conversationData1);
          }
        } else {
          if (message.convType == ConvType.group.index + 1) {
            await database.insertMessage(message);
            listMessages.insert(0, message);
          }
        }
      }
      listMessages.toSet().toList();
      notifyListeners();
      _completer.complete(); // Mark the operation as complete
      _isInProgress = false; // Mark the function as no longer in progress
    });

    return _completer.future; // Wait until the completer is completed
  }

  Future<void> _fetchAndInsertGroupMessages(
      {bool shouldFetchLatest = false}) async {
    final completer = Completer<void>();
    if (!shouldFetchLatest && !_isInProgress) {
      _isInProgress = true;
    }
    var lastMessageId = await database
        .getLastRecentMessageByConversationIDForGroups(inboxDetails.chatId);
    if (lastMessageId?.messageId != null || !shouldFetchLatest) {
      socket.emitWithAck(
          shouldFetchLatest
              ? 'getUnreadMessagesUsingChatIdByLastId'
              : 'getMessagesUsingChatIdByLastId',
          data: {
            "chatId": inboxDetails.chatId,
            "lastId": lastMessageId?.messageId
          }, handler: (mData) async {
        print(
            '==============>>>> > > >Event : ${shouldFetchLatest ? 'getUnreadMessagesUsingChatIdByLastId' : 'getMessagesUsingChatIdByLastId'} :: REsponse: $mData');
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

          if (message.msgType == 7) {
            AddRemoveMemberData addRemoveMemberData =
                AddRemoveMemberData.fromJson(jsonDecode(message.message ?? ""));

            // await _insertChatMessage(message);
            await database.insertMessage(message);
            if (shouldFetchLatest) {
              listMessages.add(message);
            } else {
              listMessages.insert(0, message);
            }
            bool isActive = false;
            List<ChatUser>? membersList =
                List<ChatUser>.from(inboxDetails.members ?? []);
            if (addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
              membersList.removeWhere((element) {
                return element.id == addRemoveMemberData.actionUserId;
              });
              isActive = true;
            } else if (addRemoveMemberData.type ==
                GroupAction.someOneRemoveMe.value) {
              membersList.removeWhere((element) {
                return element.id == addRemoveMemberData.affectedUserId;
              });

              isActive =
                  addRemoveMemberData.affectedUserId != pref.userData?.id;
              if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
                Singletons.I.eventBus.fire(AppConstants.removeFromGroup, true);
              }
            } else if (addRemoveMemberData.type ==
                GroupAction.someOneAddMe.value) {
              //Log.debug("AddUserInGroup");
              membersList.add(ChatUser(
                  id: addRemoveMemberData.affectedUserId,
                  name: addRemoveMemberData.affectedUserDetail));
              isActive = true;
              if (addRemoveMemberData.affectedUserId == pref.userData?.id) {
                Singletons.I.eventBus.fire(AppConstants.addInGroup, true);
              }
            }

            var conversationData = addRemoveMemberData.type == 2
                ? database.getGroupConversationDeActive(
                    pref.userData?.id, inboxDetails.groupId)
                : database.getGroupConversation(
                    pref.userData?.id, inboxDetails.groupId);

            var gData = await conversationData.get();
            if (gData.isNotEmpty) {
              var conversationData1 = gData[0].copyWith(
                  id: gData[0].id,
                  members: dr.Value(membersList),
                  active: dr.Value(isActive));

              await database.insertConversation(conversationData1);
            }
          } else {
            if (message.convType == ConvType.group.index + 1) {
              // await _insertChatMessage(message);
              await database.insertMessage(message);
              if (shouldFetchLatest) {
                listMessages.add(message);
              } else {
                listMessages.insert(0, message);
              }
            }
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
    var list = await database.getGroupMessages(group.id);
    // inspect(list);
    print(
        "getMessagesgetMessages-----------sgetMes--------------essagesgetMessagesgetMessagesgetMessagesgetMessagesgetMessagesgetMessagesgetMessagesgetMessages");
    listMessages = list;
    notifyListeners();
    checkGroupActiveOrNot();
    //  Log.debug("ChatDetailViewProvider.getMessages: ${list.length}");
    checkGrpDeleted();
    if (isFromNew) {
      print("Is From New...................");
      getContacts();
      sendFailMessage();
    }
  }

  checkGroupActiveOrNot() {
    if (listMessages.isNotEmpty) {
      //  Log.debug("GetLastMessage: ${listMessages.last.toJson()}");
      var lastMessage = listMessages.last;
      if (lastMessage.msgType == MessageType.groupAction.index + 1) {
        AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(lastMessage.message ?? ""));
        // Log.debug("GetAddRemoveMemberDataGroupChat: ${addRemoveMemberData.toJson()}");
        if (addRemoveMemberData.type ==
            GroupAction.inActiveGroupBySystemAdmin.value) {
          isGrpActive = false;
        } else if (addRemoveMemberData.type ==
                GroupAction.someOneRemoveMe.value ||
            addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
          // Log.debug("GetLoginUserId: ${pref.userData?.id}");
          if (addRemoveMemberData.actionUserId == pref.userData?.id &&
              addRemoveMemberData.type == GroupAction.exitFromGroup.value) {
            isMyGrp = false;
          } else if (addRemoveMemberData.affectedUserId == pref.userData?.id &&
              addRemoveMemberData.type == GroupAction.someOneRemoveMe.value) {
            isMyGrp = false;
          } else {
            isMyGrp = true;
          }
        } else {
          isGrpActive = true;
        }
        notifyListeners();
      }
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
          readStatus: dr.Value(ReadStatus.pending.index),
          // createdDate: dr.Value(DateTime.now()),
          // updatedDate: dr.Value(DateTime.now()),
        );
        var index =
            listMessages.indexWhere((element) => element.id == message.id);
        listMessages[index] = message;
        notifyListeners();
        sendMessage(message);
      }
    }
  }

  checkGrpDeleted() {
    if (listMessages.isNotEmpty) {
      var element = listMessages.last;
      if (element.msgType == MessageType.groupAction.index + 1) {
        AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(element.message ?? ""));
        // Log.debug("GetMsgData: ${addRemoveMemberData.toJson()}");
        if (addRemoveMemberData.type == GroupAction.deleteGroup.value) {
          // Log.debug("IsDeletedGrp");
          isGrpDeleted = true;
          notifyListeners();
          return;
        }
      }
      //print(
      ////     "ChatDetailViewProvider.getMessages: ${element.message} ${element.senderId}");
      //  print(element);
    }
    /*listMessages.forEach((element) {
      if (element.msgType == MessageType.groupAction.index + 1) {
        AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(element.message ?? ""));
        Log.debug("GetMsgData: ${addRemoveMemberData.toJson()}");
        if (addRemoveMemberData.type == GroupAction.deleteGroup.value) {
          Log.debug("IsDeletedGrp");
          isGrpDeleted = true;
          notifyListeners();
          return;
        }
      }
      print(
          "ChatDetailViewProvider.getMessages: ${element.message} ${element.senderId}");
      print(element);
    });*/
  }

  void sendTyping(int status) {
    socket.emit("typing", {
      "from": pref.userData?.id,
      "to": inboxDetails.chatId,
      "status": status,
      "type": ConvType.group.index + 1,
      "userName": pref.userData?.fullName
    });
    // socket.emit("typing", {"from": pref.userData?.id, "to": group.id, "status": status, });
  }

  void blockUnBlockUser() async {
    // print("Block::${inboxDetails.blockedByMe}");
    await processData(
        (_chatRepository.blockUnBlockUser(
            userId: group.id, status: inboxDetails.blockedByMe == 0 ? 1 : 0)),
        onSuccess: (value) async {
      await database.updateBlockStatusForMe({
        "receiverId": group.id,
        "status": inboxDetails.blockedByMe == 0 ? 1 : 0
      });

      inboxDetails.blockedByMe = inboxDetails.blockedByMe == 0 ? 1 : 0;
    });
    notifyListeners();
  }

  String getFormattedDate(DateTime dateTime) {
    return dateTime.toLocalString();
  }

  DateTime getDateTime(String dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
  }

  // void onSelectImage(File pickedFile, {Message? messageData}) {
  //   //Log.debug("GetImageLocalPath: ${pickedFile.path}");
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
  //         Log.error("UPLOAD_IMAGE: ${data["image"]}");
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

  // Future<void> onSelectVideo(String selectVideoPath, String thumb,
  //     {Message? messageData}) async {
  //   if (selectVideoPath.isNotEmpty) {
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
  //     processData<VideoResponse>(
  //       _chatRepository.uploadVideo(videoPath: mediaInfo!.path!),
  //       showLoading: false,
  //       onSuccess: (data) async {
  //         // Log.debug("UPLOAD_Video: $data");
  //         sendAttachmentMessage(
  //           attachmentPath: jsonEncode(
  //             VideoData(
  //               videoLocalPath: mediaInfo!.path!.trim(),
  //               videoLocalThumbnail: thumb,
  //               videoResponse: data,
  //             ),
  //           ),
  //           message: message,
  //         );
  //       },
  //       onFailure: (exception) {
  //         //   Log.debug("FailVideoException: $exception");
  //         failAttachmentMessage(message: message);
  //       },
  //     );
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

  void onViewProfile() {
    Navigator.of(context)
        .pushNamed(GroupChatDetailsView.routeName,
            arguments: inboxDetails.copyWith(isDeletedGroup: isGrpDeleted))
        .then((value) {
      // Log.debug("GetReturnValue: $value");
      if (value is Message) {
        isMyGrp = false;
        listMessages.add(value);
        notifyListeners();
      }
    });
  }

  String getChatName() {
    return inboxDetails.type == ConvType.user.index + 1
        ? inboxDetails.user?.name ?? ""
        : inboxDetails.type == ConvType.group.index + 1
            ? "${inboxDetails.groupData?.name}"
            : (Singletons.I.pref.userData?.id == inboxDetails.businessUserId)
                ? "${inboxDetails.business?.name}"
                : "${inboxDetails.user?.name}@${inboxDetails.business?.name}";
  }

  void onTapMuteChat() {
    socket.emitWithAck(
      'muteConversation',
      data: {
        'userId': pref.userData?.id ?? "",
        'chatId': inboxDetails.chatId ?? "",
        'isMute': !(inboxDetails.mute ?? false)
      },
      handler: (data) async {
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
            reportToTypeId: ReportToType.group.index, reportId: id));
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

  // sendAudioMessage({
  //   required String selectedAudioPath,
  //   Message? messageData,
  //   int? msgType,
  //   String? duration,
  // }) {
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
  //       Log.error("UPLOAD_AUDIO: ${data["audio"]}");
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
  //     {Message? messageData, String? selectedDocsPath}) async {
  //   if (messageData == null) {
  //     FilePickerResult? result = await FilePicker.platform.pickFiles();
  //     //  Log.debug("GetSelectedDocs: ${result?.files.single.path}");

  //     if (result != null) {
  //       if (isFileSupported(result.files.single.path ?? "")) {
  //         if (isFileLarge(result.files.single.path ?? "",
  //             maxMb: (pref.limitationData?.chats?.files ?? "5").toInt())) {
  //           showLargeFileMessage(context,
  //               maxMb: (pref.limitationData?.chats?.files ?? "5").toInt());
  //         } else {
  //           sendDocumentMessage(
  //               selectedDocsPath: (result.files.single.path ?? "").trim());
  //         }
  //       } else {
  //         showUnsupportedFileMsg(context);
  //       }
  //     }
  //   } else {
  //     sendDocumentMessage(
  //         selectedDocsPath: selectedDocsPath ?? "", messageData: messageData);
  //   }
  // }

  // sendDocumentMessage(
  //     {required String selectedDocsPath, Message? messageData}) {
  //   Message message;
  //   if (messageData == null) {
  //     // Log.debug("SelectedFileFromFile: $selectedDocsPath");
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
  //       failAttachmentMessage(
  //         message: message,
  //       );
  //     },
  //   );
  // }
  Future<void> pickDocument(
      {Message? messageData, List<String> selectedDocsPath = const []}) async {
    selectedMediaFileModel = const MediaFileModel(
        selectedLocalFiles: [], tumbnailsList: [], type: '');
    List<String> selectedDocsPaths = [];
    goToBottom();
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
    if (selectedDocsPaths.isNotEmpty) {
      Message message;
      final List<Map<String, dynamic>> documentList = [];
      if (messageData == null) {
        for (int i = 0; i < selectedDocsPaths.length; i++) {
          var selectedDocsPath = await _chatRepository
              .moveFileToDocumentDirectory(selectedDocsPaths[i]);
          tempDirectoryDocumentsFilePaths.add(selectedDocsPath);
          if (selectedDocsPath.isNotEmpty) {
            documentList.add(DocumentData(
                    docsName: selectedDocsPath.split("/").last,
                    docsLocalPath: selectedDocsPath.trim(),
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson());
          }
        }
        message = await getMessageData(
          path: jsonEncode(documentList),
          msgType: MessageType.document.index,
        );
        listMessages.add(message);
      } else {
        message = await getMessageData(
            path: "", msgType: 0, messageData: messageData);
      }
      // List<Message> messages = [];

      notifyListeners();

      processData<dynamic>(
        _chatRepository.uploadMultipleFiles(
            filePaths: tempDirectoryDocumentsFilePaths),
        showLoading: false,
        onSuccess: (data) {
          final List<Map<String, dynamic>> documentData = [];
          for (int i = 0; i < List<String>.from(data["files"]).length; i++) {
            documentData.add(DocumentData(
                    docsName:
                        tempDirectoryDocumentsFilePaths[i].split("/").last,
                    docsLocalPath: tempDirectoryDocumentsFilePaths[i].trim(),
                    serverDocsName: List<String>.from(data["files"])[i],
                    chat: (chat.isNotEmpty && i == 0) ? chat : '')
                .toJson());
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
          //  debugPrint("address is ${addresses.toJson()}");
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
      //  Log.debug("placeMarksAddress --> $placeMarksAddress");
      var placeAddress = placeMarksAddress[0];
      //  Log.debug("placeAddress --> $placeAddress");
      var address =
          '${placeAddress.street}, ${placeAddress.subLocality}, ${placeAddress.locality}, ${placeAddress.administrativeArea}, ${placeAddress.country}, ${placeAddress.postalCode}';

      isLocationShare = true;
      isSelfTyping = true;
      lat = latitude;
      long = longitude;
      textFormFieldKey.currentState?.controller?.text = address;
      // messageController.text = address;

      //  Log.debug("address ::: $address");
      notifyListeners();
    } catch (e) {
      Log.debug('E : $e');
    }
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

  Future<Message> getMessageData(
      {required String path,
      required int msgType,
      Message? messageData}) async {
    isAttachmentSending = true;
    Message message;
    if (messageData == null) {
      print(" get Message Data-[-------]");

      ///-----
      final uniqueId = const Uuid().v4();

      DateTime currentTime;
      //* Get the current UTC time and set it in the currentTime variable
      currentTime = await setCurrentTime();

      message = Message(
        id: uniqueId,
        mId: uniqueId,
        message: getMessageJson(path),
        msgType: msgType + 1,
        groupId: group.id,
        convType: ConvType.group.index + 1,
        chatId: inboxDetails.chatId,
        readStatus: ReadStatus.pending.index,
        deletedStatus: 0,
        // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
        geoTag: getGeoTagLocation(group.private),
        senderId: pref.userData?.id,
        receiverId: group.id,
        createdDate: currentTime,
        updatedDate: currentTime,
        readDetails: generateEmptyDetails(),
        replyMessage: isReply ? await getReplyMessage() : null,
        deliveryDetails: generateEmptyDetails(),
        userName: pref.userData?.fullName,
        userPhoto: getUserPhoto(),
      );

      ///-----
      // Log.debug("GetMessageId: ${message.toJson()}");
      database.insertMessage(message);

      textFormFieldKey.currentState?.controller?.clear();
      textFormFieldKey.currentState?.controller?.selection =
          const TextSelection(baseOffset: 0, extentOffset: 0);
      // messageController.clear();
      // messageController.selection =
      //     const TextSelection(baseOffset: 0, extentOffset: 0);
    } else {
      print(" get Message Data else-============================");
      var messageIndex =
          listMessages.indexWhere((element) => element.id == messageData.id);

      message = listMessages[messageIndex].copyWith(
        readStatus: dr.Value(ReadStatus.pending.index),
      );
      listMessages[messageIndex] = message;
    }

    return message;
  }

  sendAttachmentMessage(
      {required String attachmentPath, required Message message}) {
    if (attachmentPath.isNotEmpty) {
      isAttachmentSending = false;
      var messageIndex =
          listMessages.indexWhere((element) => element.id == message.id);

      var messageData = listMessages[messageIndex].copyWith(
        message: dr.Value(getMessageJson(attachmentPath)),
        readStatus: dr.Value(ReadStatus.sent.index),
      );
      // Log.debug("GetMessageData: ${messageData.toJson()}");

      listMessages[messageIndex] = messageData;
      isSelfTyping = false;
      socket.emitWithAck("groupMessage", data: messageData.toJson(),
          handler: (data) async {
        messageData =
            messageData.copyWith(messageId: dr.Value(data['messageId']));
        await database.updateMessage(messageData);
      });
    }
    notifyListeners();
  }

  failAttachmentMessage({required Message message}) {
    isAttachmentSending = false;
    var messageIndex =
        listMessages.indexWhere((element) => element.id == message.id);
    print("failAttachmentMessage----------: $messageIndex");

    var messageData = listMessages[messageIndex].copyWith(
      message: dr.Value(message.message),
      readStatus: dr.Value(ReadStatus.fail.index),
    );

    listMessages[messageIndex] = messageData;
    database.updateMessage(messageData);

    notifyListeners();
  }

  void changeReadStatus() {
    for (var element in listMessages) {
      if (element.readStatus == ReadStatus.pending.index &&
          element.senderId == pref.userData?.id) {
        //  Log.debug("UpdateReadStatus: ${element.readStatus}");
        var messageData =
            element.copyWith(readStatus: dr.Value(ReadStatus.fail.index));
        // Log.debug("AfterUpdateReadStatus: ${messageData.readStatus}");
        database.updateMessage(messageData);
      }
    }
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
        message.copyWith(readStatus: dr.Value(ReadStatus.downloading.index));
    listMessages[messageIndex] = messageData;
    notifyListeners();
  }

  Future<void> updateMessage(
      {required Message message,
      required List<String> downloadPaths,
      required int messageIndex}) async {
    print("In Update Messsage--------------------->>${downloadPaths}");
    if (message.msgType == MessageType.image.index + 1) {
      // ///Image Message

      // GroupTextMessageData groupTextMessageData =
      //     GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      // // Log.debug("GetMessageData: ${groupTextMessageData.message}");
      // ImageData imageData =
      //     ImageData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));

      // var updateImageData = getMessageJson(jsonEncode(ImageData(
      //     imageLocalPath: downloadPaths.first,
      //     imageServerPath: imageData.imageServerPath)));
      // var messageData = message.copyWith(
      //   message: dr.Value(updateImageData),
      //   readStatus: dr.Value(ReadStatus.read.index),
      // );

      // // Log.debug("UpdateMessageData: ${messageData.toJson()}");

      // listMessages[messageIndex] = messageData;
      // await database.updateMessage(messageData);

      /// Image Message
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      List<ImageData> imageList =
          (jsonDecode(groupTextMessageData.message ?? "") is List
                  ? jsonDecode(groupTextMessageData.message ?? "") as List
                  : [jsonDecode(groupTextMessageData.message ?? "")])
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
      var updateImageData = getMessageJson(jsonEncode(updatedImageList));
      var messageData = message.copyWith(
        message: dr.Value(updateImageData),
        readStatus: dr.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
      /*var messageData1 = await database.getMessageData(messageData.id ?? "");
      Log.debug("UpdateMessageFromDB: ${messageData1.message}");*/
    } else if (message.msgType == MessageType.audio.index + 1) {
      // ///Audio Message
      // // AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));

      // GroupTextMessageData groupTextMessageData =
      //     GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      // AudioData audioData =
      //     AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));

      // // Log.debug("GetAudioData Chat Provider: ${audioData.toJson()}");

      // var updateAudioData = getMessageJson(jsonEncode(AudioData(
      //   audioLocalPath: downloadPaths.first,
      //   audioName: audioData.audioName,
      //   audioServerPath: audioData.audioServerPath,
      //   duration: audioData.duration,
      // )));
      // var messageData = message.copyWith(
      //   message: dr.Value(updateAudioData),
      //   readStatus: dr.Value(ReadStatus.read.index),
      // );

      // listMessages[messageIndex] = messageData;
      // await database.updateMessage(messageData);
      /// Audio Message
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      List<AudioData> audioList =
          (jsonDecode(groupTextMessageData.message ?? "") is List
                  ? jsonDecode(groupTextMessageData.message ?? "") as List
                  : [jsonDecode(groupTextMessageData.message ?? "")])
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
      var updateAudioData = getMessageJson(jsonEncode(updatedAudioList));
      var messageData = message.copyWith(
        message: dr.Value(updateAudioData),
        readStatus: dr.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.voice.index + 1) {
      ///Voice Message
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      AudioData audioData =
          AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
      // AudioData audioData = AudioData.fromJson(jsonDecode(message.message ?? ""));
      // Log.debug("GetAudioData Chat Provider: ${audioData.toJson()}");

      var updateAudioData = getMessageJson(jsonEncode(AudioData(
        audioLocalPath: downloadPaths.first,
        audioName: audioData.audioName,
        audioServerPath: audioData.audioServerPath,
        duration: audioData.duration,
        chat: audioData.chat,
      )));
      var messageData = message.copyWith(
        message: dr.Value(updateAudioData),
        readStatus: dr.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.video.index + 1) {
      ///Video Message
      // GroupTextMessageData groupTextMessageData =
      //     GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      // VideoData videoData =
      //     VideoData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
      List<VideoData> videoList = [];
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      videoList = (jsonDecode(groupTextMessageData.message ?? "") is List
              ? jsonDecode(groupTextMessageData.message ?? "") as List
              : [jsonDecode(groupTextMessageData.message ?? "")])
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
      var updateVideoData = getMessageJson(jsonEncode(updatedVideoList));
      var messageData = message.copyWith(
        message: dr.Value(updateVideoData),
        readStatus: dr.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    } else if (message.msgType == MessageType.document.index + 1) {
      //   ///Document Message
      //   GroupTextMessageData groupTextMessageData =
      //       GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      //   DocumentData documentData =
      //       DocumentData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
      //   // Log.debug("GetDocumentData: ${documentData.toJson()}");

      //   var updateDocumentData = getMessageJson(jsonEncode(DocumentData(
      //       docsLocalPath: downloadPaths.first,
      //       docsName: documentData.docsName,
      //       serverDocsName: documentData.serverDocsName)));
      //   var messageData = message.copyWith(
      //     message: dr.Value(updateDocumentData),
      //     readStatus: dr.Value(ReadStatus.read.index),
      //   );

      //   listMessages[messageIndex] = messageData;
      //   await database.updateMessage(messageData);
      // }
      /// Document Message
      GroupTextMessageData groupTextMessageData =
          GroupTextMessageData.fromJson(jsonDecode(message.message ?? ""));
      List<DocumentData> documentList =
          (jsonDecode(groupTextMessageData.message ?? "") is List
                  ? jsonDecode(groupTextMessageData.message ?? "") as List
                  : [jsonDecode(groupTextMessageData.message ?? "")])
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
      var updateDocumentData = getMessageJson(jsonEncode(updatedDocumentList));
      var messageData = message.copyWith(
        message: dr.Value(updateDocumentData),
        readStatus: dr.Value(ReadStatus.read.index),
      );

      listMessages[messageIndex] = messageData;
      await database.updateMessage(messageData);
    }

    notifyListeners();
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
          final uniqueId = const Uuid().v4();

          DateTime currentTime;
          //* Get the current UTC time and set it in the currentTime variable
          currentTime = await setCurrentTime();

          var message = Message(
              id: uniqueId,
              mId: uniqueId,
              message: getMessageJson(jsonEncode(contactDataResponse)),
              msgType: MessageType.contact.index + 1,
              groupId: group.id,
              convType: ConvType.group.index + 1,
              chatId: inboxDetails.chatId,
              readStatus: ReadStatus.pending.index,
              deletedStatus: 0,
              senderId: pref.userData?.id,
              // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
              geoTag: getGeoTagLocation(group.private),
              receiverId: group.id,
              createdDate: currentTime,
              updatedDate: currentTime,
              replyMessage: isReply ? await getReplyMessage() : null,
              readDetails: generateEmptyDetails(),
              deliveryDetails: generateEmptyDetails(),
              userName: pref.userData?.fullName,
              userPhoto: getUserPhoto());
          addAndSendMessage(message);
          sendMessage(message);
        }
      });
    }
  }

  Future<void> sendMessage(Message message) async {
    socket.emitWithAck("groupMessage", data: message.toJson(),
        handler: (data) async {
      message = message.copyWith(
          readStatus: dr.Value(ReadStatus.sent.index),
          messageId: dr.Value(data['messageId']));
      await database.insertMessage(message);
      var index =
          listMessages.indexWhere((element) => element.id == message.id);
      listMessages[index] = message;

      if (failMessagesList.isNotEmpty) {
        if (failMessagesList.last.mId == message.mId) {
          failMessagesList = [];
        }
      }

      textFormFieldKey.currentState?.controller?.clear();
      textFormFieldKey.currentState?.controller?.selection =
          const TextSelection(baseOffset: 0, extentOffset: 0);
      // messageController.clear();
      // messageController.selection =
      //     const TextSelection(baseOffset: 0, extentOffset: 0);
      PrimaryScrollController.of(context)?.animateTo(0,
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    });
  }

  Future getContacts({bool showLoading = false}) async {
    List<PostContact> contactList = [];
    List<PostContact> emailList = [];
    var checkPermission =
        await PermissionHelper.contact(context).checkPermission();

    if (checkPermission) {
      var contacts = await fc.FlutterContacts.getContacts(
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
            // Log.debug("CheckNumberInIos: ${element.displayName} $number");

            number = number.replaceAll(RegExp('[^0-9+]'), '');
            number = checkMobileNumber(number);

            // Log.debug("CheckNumberInIos: $number");

            if (!number.startsWith("+")) {
              number = "${details.dialCode ?? "+27"}$number";
            }

            // Log.debug("CheckNumberInIos: $number");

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
            child: Consumer<GroupChatProvider>(builder: (context, provider, _) {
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
      await fc.FlutterContacts.insertContact(
        fc.Contact(
          displayName: name,
          name: fc.Name(first: name),
          phones: [
            fc.Phone(
              mobileNumber,
            ),
          ],
        ),
      ).then((value) {
        commonSnackBar(S.of(context).pleaseWaitAMinuteForProcessing);
        getContacts(showLoading: true);
        notifyListeners();
      });
    }
  }

  onLongPress({bool isMessage = true, Message? message}) {
    if (!isSearch && !isSearchEnable) {
      isLongPress = isMessage;
      selectedCount = 0;

      if (!isMessage) {
        listMessages = listMessages.map((e) {
          return e.copyWith(
            isSelected: const dr.Value(0),
          );
        }).toList();
      } else {
        onMessageTap(message: message!);
      }

      notifyListeners();
    }
  }

  void onMessageTap({required Message message}) {
    // Log.debug("onMessageTap");
    int selectIndex =
        listMessages.indexWhere((element) => element.id == message.id);

    var messageData = listMessages[selectIndex].copyWith(
      isSelected: dr.Value(message.isSelected == 1 ? 0 : 1),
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

    var forwardIndex = listMessages.indexWhere((element) =>
        ((element.deletedStatus == DeleteStatus.deleteForEveryOne.index) ||
            (element.readStatus == ReadStatus.pending.index) ||
            (element.readStatus == ReadStatus.fail.index)) &&
        element.isSelected == 1);
    isForward = forwardIndex == -1;
    // Log.debug("ForwardMessageIndex: $forwardIndex");

    /*var editIndex = listMessages.indexWhere((element) =>
        (element.msgType == MessageType.text.index + 1) &&
        element.isSelected == 1 &&
        selectedCount == 1 &&
        element.senderId == pref.userData?.id &&
        element.deletedStatus != DeleteStatus.deleteForEveryOne.index &&
        isMyGrp);*/
    var editIndex = listMessages.indexWhere((element) =>
        (element.msgType == MessageType.text.index + 1) &&
        element.isSelected == 1 &&
        selectedCount == 1 &&
        element.senderId == pref.userData?.id &&
        (element.readStatus != ReadStatus.pending.index &&
            element.readStatus != ReadStatus.fail.index) &&
        element.deletedStatus != DeleteStatus.deleteForEveryOne.index &&
        isMyGrp);

    isEdit = editIndex != -1;
    // Log.debug("editMsgStatus: $isEdit, $editIndex");

    /*var deleteIndex = listMessages.indexWhere((element) =>
        (element.senderId != pref.userData?.id || element.deletedStatus == DeleteStatus.deleteForEveryOne.index || !isMyGrp) &&
        element.isSelected == 1);*/
    var deleteIndex = listMessages.indexWhere((element) =>
        (element.senderId != pref.userData?.id ||
            element.deletedStatus == DeleteStatus.deleteForEveryOne.index ||
            element.readStatus == ReadStatus.pending.index ||
            element.readStatus == ReadStatus.fail.index ||
            !isMyGrp) &&
        element.isSelected == 1);
    isDeleteForEveryOne = deleteIndex == -1;
    // Log.debug("DeleteMsgStatus: $isDeleteForEveryOne, $deleteIndex");

    if (selectedCount == 0) {
      isLongPress = false;
    }
    notifyListeners();
  }

  Future<void> copyToClipBoard({Message? message}) async {
    List<Message> selectedList = [];
    if (message == null) {
      selectedList =
          listMessages.where((element) => element.isSelected == 1).toList();
    } else {
      selectedList = [message];
    }

    if (selectedList.isNotEmpty) {
      if (selectedList.length == 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(
                jsonDecode(selectedList.first.message ?? ""));
        await Clipboard.setData(
            ClipboardData(text: "${groupTextMessageData.message}"));
      } else {
        var copyString = "";
        for (var element in selectedList) {
          GroupTextMessageData groupTextMessageData =
              GroupTextMessageData.fromJson(jsonDecode(element.message ?? ""));
          copyString =
              "$copyString \n ${element.createdDate!.toLocalString("[dd/MM, hh:mm a]")} ${element.senderId == pref.userData?.id ? pref.userData?.fullName : element.userName}: ${groupTextMessageData.message}";
        }
        await Clipboard.setData(ClipboardData(text: copyString));
      }
    }
    isEdit = false;
    notifyListeners();
    onLongPress(isMessage: false);
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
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

  String formatMessage(String msg) {
    final mentionPattern =
        RegExp(r'<:(\w+(\s\w+)*)>'); // Matches <: firstName lastName>
    return msg.replaceAllMapped(mentionPattern, (match) {
      final name = match.group(1)!;
      return '@$name'; // Replace with @firstName lastName
    });
  }

  void onTapEditIcon({Message? message}) {
    if (message == null) {
      editedMessage = listMessages
          .where((element) => element.isSelected == 1)
          .toList()
          .first;
      GroupTextMessageData groupTextMessageData = GroupTextMessageData.fromJson(
          jsonDecode(editedMessage?.message ?? ""));
      textFormFieldKey.currentState?.controller?.text =
          groupTextMessageData.message ?? "";
      // messageController.text = groupTextMessageData.message ?? "";
      onLongPress(isMessage: false);
    } else {
      isEdit = true;
      isSelfTyping = true;
      editedMessage =
          listMessages.firstWhere((element) => element.id == message.id);
      GroupTextMessageData groupTextMessageData = GroupTextMessageData.fromJson(
          jsonDecode(editedMessage?.message ?? ""));

      try {
        final decodedMessage = jsonDecode(groupTextMessageData.message ?? '');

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
        //* If decoding fails, treat it as a normal text message
        print('Message: $message');
      }

      textFormFieldKey.currentState?.controller?.text = (editMessageImageList
                  .isNotEmpty &&
              editMessageImageList.first.chat != null &&
              editMessageImageList.first.chat!.isNotEmpty)
          ? formatMessage(editMessageImageList.first.chat ?? '')
          : (editMessageVideoList.isNotEmpty &&
                  editMessageVideoList.first.chat != null &&
                  editMessageVideoList.first.chat!.isNotEmpty)
              ? formatMessage(editMessageVideoList.first.chat ?? '')
              : (editMessageAudioList.isNotEmpty &&
                      editMessageAudioList.first.chat != null &&
                      editMessageAudioList.first.chat!.isNotEmpty)
                  ? formatMessage(editMessageAudioList.first.chat ?? '')
                  : (editMessageDocumentList.isNotEmpty &&
                          editMessageDocumentList.first.chat != null &&
                          editMessageDocumentList.first.chat!.isNotEmpty)
                      ? formatMessage(editMessageDocumentList.first.chat ?? '')
                      : formatMessage(groupTextMessageData.message ?? "");
      // messageController.text = groupTextMessageData.message ?? "";
      notifyListeners();
    }
  }

  void sendEditMessage() async {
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

    // var editMessageString =
    //     (textFormFieldKey.currentState?.controller?.text ?? '').trim();
    var editMessageStringSend = getMessageJson(editMessageString);
    // var editMessageStringSend = getMessageJson(
    //     (textFormFieldKey.currentState?.controller?.text ?? '').trim());

    var mId = editedMessage?.id ?? "";
    print("$mId MID In EDIT MESSAGE-----------------------------------");
    clearMessage();
    print(
        "$editMessageString editMessageString-----------------------------------");
    // edit Message---------------
    socket.emitWithAck("editMessage", data: {
      "mId": mId,
      //"message": getMessageJson(editMessageString),
      "message": editMessageStringSend,
      "userId": pref.userData?.id,
    }, handler: (data) async {
      print("EditMessageResponse:-------------------------- $data");
      updateEditMessage(
          messageIndex: messageIndex, editMessageString: editMessageString);
    });
  }

  void updateEditMessage({
    required int messageIndex,
    required String editMessageString,
  }) {
    var messageValue = getMessageJson(editMessageString);
    print(
        "$messageValue messageValu updateEditMessagee updateEditMessage==============");
    var messageData = listMessages[messageIndex].copyWith(
      message: dr.Value(messageValue),
      isSelected: const dr.Value(0),
      isEdited: const dr.Value(true),
    );
    print("$messageData messageData--------------Update------------");
    listMessages[messageIndex] = messageData;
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
    // messageController.clear();
    // messageController.selection =
    //     const TextSelection(baseOffset: 0, extentOffset: 0);
    PrimaryScrollController.of(context)?.animateTo(0,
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
      // isDeleteForEveryOne = message.senderId == pref.userData?.id && message.deletedStatus == 0;

      Log.debug("GetDeleteMessageObject: ${message.toJson()}");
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
                        Navigator.of(context).pop();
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
      /*for (var selectedElement in messageList) {
        var messageData = selectedElement.copyWith(
          isSelected: const dr.Value(0),
          deletedStatus: dr.Value(type),
        );
        Log.debug("SelectedMessageDelete: ${selectedElement.toJson()}");
        var messageIndex = listMessages.indexWhere((element) => element.id == selectedElement.id);
        if (messageData.deletedStatus == DeleteStatus.deleteForMe.index) {
          listMessages.removeAt(messageIndex);
        } else {
          listMessages[messageIndex] = messageData;
        }
        notifyListeners();
        database.updateMessage(messageData);
      }*/
    });
  }

  void locallyDeleteMessageFromDBAndList(
      {required List<Message> messageList, required int type}) {
    for (var selectedElement in messageList) {
      var messageData = selectedElement.copyWith(
        isSelected: const dr.Value(0),
        deletedStatus: dr.Value(type),
      );
      // Log.debug("SelectedMessageDelete: ${selectedElement.toJson()}");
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
      deletedStatus: dr.Value(DeleteStatus.deleteForEveryOne.index),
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

  void onTapClearChat() {
    showDeleteConfirmation(
        title: S.of(context).areYouSureYouWantToClearTheChat,
        onTap: () async {
          Navigator.of(context).pop();
          listMessages.clear();
          socket.emit('deleteConversation', {
            "userId": pref.userData?.id,
            "receiverIds": [group.id],
            "chatId": inboxDetails.chatId,
            "isPersonalChat": false
          });
          await database.deleteGroupMessages(group.id);
          notifyListeners();
        });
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
    // isSelfTyping = messageController.text.trim().isNotEmpty;
    notifyListeners();
  }

  void setEmpty() {
    // Log.debug("SetEmptyFromGroup");
    currentChatId = "";
    // changeReadStatus();
    inboxDetails = inboxDetails.copyWith(groupId: "");
    record.stop();
    timer?.cancel();
    timer = null;
    isRecording = false;
    _timer?.cancel();
    notifyListeners();
  }

  void showDeleteConfirmation(
      {required String title, required VoidCallback onTap, String? heading}) {
    showDialog(
      context: context,
      builder: (ctx) => DeleteMessageConfirmationDialog(
        heading: heading,
        subtitle: title,
        negativeButton: onTap,
      ),
    );
  }

  generateEmptyDetails() {
    Map<String, dynamic> readDetails = <String, dynamic>{};

    List<ChatUser> list = [...?inboxDetails.members, ...?inboxDetails.admins];

    for (var e in list) {
      if (e.id != pref.userData!.id!) {
        readDetails[e.id] = null;
      }
    }

    return readDetails;
  }

  void openMessageInfo(Message message) {
    List<ChatUser> list = [...?inboxDetails.members, ...?inboxDetails.admins]
        .where((element) => element.id != pref.userData!.id!)
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.45,
          maxChildSize: 0.45,
          minChildSize: 0.40,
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
                  const Gap(12),
                  Expanded(
                    child: ListView.separated(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: list.length,
                      separatorBuilder: (context, index) {
                        return Column(
                          children: const [
                            Gap(8),
                            Divider(
                              thickness: 0.5,
                              color: AppColor.enable,
                            ),
                            Gap(8)
                          ],
                        );
                      },
                      itemBuilder: (BuildContext context, int index) {
                        var userData = list[index];
                        return InkWell(
                          onTap: () {},
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 0,
                                right: 12,
                                bottom: index == (list.length - 1) ? 0 : 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  userData.name,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Gap(4),
                                Text(
                                  S.of(context).deliveredAt,
                                  textAlign: TextAlign.start,
                                  style: context.textTheme.labelLarge
                                      ?.copyWith(fontSize: 16),
                                ),
                                const Gap(4),
                                Text(
                                  message.deliveryDetails == null ||
                                          message.deliveryDetails?[
                                                  userData.id] ==
                                              null
                                      ? "-"
                                      : DateTime.fromMillisecondsSinceEpoch(
                                              message.deliveryDetails?[
                                                  userData.id])
                                          .toLocalString("MM/dd/yyyy hh:mm a"),
                                  textAlign: TextAlign.start,
                                  style:
                                      context.textTheme.labelMedium?.copyWith(
                                    fontSize: 14,
                                  ),
                                ),
                                const Gap(8),
                                Text(
                                  S.of(context).readAt,
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.labelLarge
                                      ?.copyWith(fontSize: 16),
                                ),
                                const Gap(4),
                                Text(
                                  message.readDetails == null ||
                                          message.readDetails?[userData.id] ==
                                              null
                                      ? "-"
                                      : DateTime.fromMillisecondsSinceEpoch(
                                              message.readDetails?[userData.id])
                                          .toLocalString("MM/dd/yyyy hh:mm a"),
                                  textAlign: TextAlign.start,
                                  style:
                                      context.textTheme.labelMedium?.copyWith(
                                    fontSize: 14,
                                  ),
                                ),
                                const Gap(4),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Gap(12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void onDeleteMessages() {
    showDeleteConfirmation(
        heading: "delete all group messages?",
        title:
            "this will delete all messages for all group members. are you sure?",
        onTap: () async {
          Navigator.of(context).pop();
          deleteAllMessages();
          socket.emitWithAck("deleteAllChat", data: {
            "groupId": group.id,
          }, handler: (data) async {
            // Log.debug("GetDeleteAllMessagesResponse: $data");
          });
        });
  }

  Future<void> deleteAllMessages() async {
    listMessages.clear();
    // todo : it will only clear all message from both end. not required to delete the conversion so second method is not required.
    await database.deleteGroupMessages(group.id);
    // await database.deleteConversation(inboxDetails.chatId);
    notifyListeners();
  }

  void editGroupInfo(AddEditGroupData addEditGroupData) {
    group = Group(
      name: addEditGroupData.title,
      image: addEditGroupData.image,
      description: addEditGroupData.description,
      geoTag: addEditGroupData.geoTag,
      private: addEditGroupData.isPrivate,
      userId: group.userId,
      id: group.id,
    );
    inboxDetails.groupData = inboxDetails.groupData?.copyWith(
      name: addEditGroupData.title,
      image: addEditGroupData.image,
      description: addEditGroupData.description,
      geoTag: addEditGroupData.geoTag,
      private: addEditGroupData.isPrivate,
    );
    notifyListeners();
  }

  String getMessageJson(String editMessageString) {
    return jsonEncode(
      GroupTextMessageData(
        message: editMessageString,
        type: GroupAction.normalMessage.value,
      ),
    );
  }

  String getLocationJson() {
    return jsonEncode(
      GeoTag(
          name: (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
          address:
              (textFormFieldKey.currentState?.controller?.text ?? '').trim(),
          // name: messageController.text.trim(),
          // address: messageController.text.trim(),
          location: LocationData(
            type: "Point",
            coordinates: [long, lat],
          )),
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
      // setLatLong();
    }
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

  getUserProfile({required Message message, required MyActivity myActivity}) {
    processData<OtherUserDataResponse>(
        _authRepository.getOtherUserProfile(message.senderId ?? ""),
        onSuccess: (data) {
      otherDataResponse = data;
      openLocationView(myActivity: myActivity, message: message);
    });
  }

  GeoTag? getGeoTagLocation(bool privateGroup) {
    // Log.debug("CheckGroupType: $privateGroup");
    // geoTag: (pref.userData?.permissions?.location.whileUsingApp ?? false) ? null : pref.geoTag,
    if (((pref.userData?.permissions?.location.withPublic ?? false)) &&
        !privateGroup) {
      return pref.geoTag;
    } else {
      return null;
    }
  }

  Future<void> onRightSwipe(Message message) async {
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
    // Log.success("Close Chat 1 ::- ${replyMessage?.message}");
    notifyListeners();
  }

  void closeReplyMode() {
    isReply = false;
    replyMessage = null;
    //  Log.success("Close Chat 2 ::- ${replyMessage?.message}");
    notifyListeners();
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

  void sendReactMessage(Object reaction, Message message) {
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

    if (alreadyReactIndex != -1) {
      reactionList.removeAt(alreadyReactIndex);
    } else {
      reactionList.add(reactionData);
    }

    var messageData = listMessages[selectIndex].copyWith(
      isSelected: const dr.Value(0),
      reaction: dr.Value(reactionList),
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
      "convTypes:": message.convType,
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
      friendStatus: /*otherDataResponse?.friendStatus ??*/ 3,
      followStatus: /*otherDataResponse?.isFollow ??*/ 1,
    )
        ? (pref.userData?.profilePic ?? "")
        : "";
  }
}

class GroupChatDetails {
  String? id;
  String? name;
  String? image;

  GroupChatDetails({this.id, this.name, this.image});
}
