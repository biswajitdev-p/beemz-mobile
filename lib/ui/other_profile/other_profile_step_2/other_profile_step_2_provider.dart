part of 'other_profile_step_2.dart';

class OtherProfileStep2Provider extends BaseProvider {
  // String userId;
  OtherDataArguments otherDataArguments;
  double latitude = 0;
  double longitude = 0;
  String? businessAddressId;
  List<LocationUserData> nearestPeopleList = [];
  List<SubjectListData> filterSubjectListData = [];
  List<Members> membersList = [];
  GroupMembers? groupData;
  bool isMyGroup = false;
  bool isAddressSelected = false;
  int selectedIndex = 0;

  OtherDataResponse? otherDataResponse;
  OtherBusinessDataResponse? otherBusinessDataResponse;
  List<BusinessSubjectCategoryData> businesssubjectcategoryListData = [];

  List<SocialsData> socialsFeedBackDataList = [];
  List<SocialsData> allFeedList = [];
  List<EventModel> eventList = [];
  List<PhotosVideoData> allPhotosVideoList = [];
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final EventListRepository _eventListRepository =
      Singletons.I<EventListRepository>();
  TextEditingController reasonController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  BusinessWorkingHours? businessWorkingHours;
  String closedTime = "";

  String selectedMessageSubject = "";
  var locationPermission = false;

  final List<StreamSubscription> listStreamSubscription = [];

  OtherProfileStep2Provider(super.context, {required this.otherDataArguments}) {
    debugPrint('22222222-------------------->>>>>>>>>');
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });
    getBusinesssubjectcategorylist();
    if (otherDataArguments.notificationData != null) {
      readNotification(
          otherDataArguments.notificationData?.notificationId ?? "");
    }
    debugPrint('3333333333333-------------------->>>>>>>>>');

    if (otherDataArguments.groupData == null) {
      debugPrint('44444444444-------------------->>>>>>>>>');

      getOtherUserProfile();

      if (otherDataArguments.isBusiness) {
        businessAddressId = otherDataArguments.businessAddressId;
        getUserList(
            id: otherDataArguments.userId,
            businessId: otherDataArguments.businessAddressId);
      } else {
        getLocation();
      }
    } else {
      debugPrint('5555555555-------------------->>>>>>>>>');

      groupData = otherDataArguments.groupData;
      otherDataResponse = OtherDataResponse(
        userId: groupData?.sId ?? "",
        name: groupData?.name,
        profilePic: groupData?.image,
        bio: groupData?.description,
        trust: 0,
        userStatus: "created by ${groupData?.createdBy?.name}",
        address: groupData?.addressData?.name,
      );
      notifyListeners();
      getGroupMember(otherDataArguments.groupData?.sId);
    }
  }

  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  List<AddEmployeeResponse> assignEmployee = [];
  List<BusinessAddress> addressList = [];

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

  void getBusinesssubjectcategorylist() {
    processData<List<BusinessSubjectCategoryData>>(
        _authRepository.getBusinesssubjectcategorylist(),
        showLoading: false, onSuccess: (onSuccess) {
      businesssubjectcategoryListData =
          List<BusinessSubjectCategoryData>.from(onSuccess);

      notifyListeners();
    });
  }

  void _onBusEvent(BusEvent event) {
    switch (event.tag) {
      case AppConstants.updateEvent:
        if (otherDataArguments.groupData == null &&
            !otherDataArguments.isBusiness) {
          getMyEventList();
        }
        break;
      case AppConstants.updateOtherPostList:
        getFeedList();
        break;
      case AppConstants.followUnfollowUser:
        var updateData = event.data;
        //Log.debug("GetUpdateDataFromOther: $updateData");
        var followerId = updateData["userId"];
        debugPrint('followerId---------------->>>>> ${followerId}');

        if (otherDataArguments.userId == followerId) {
          debugPrint(
              'followerId------111111---------->>>>> ${updateData["isBusiness"]}');

          // updateView(updateData["isBusiness"]);
        }
        /*if (updateData["isBusiness"] == true) {
            if(event.businessId == followerId){
              updateView();
            }
          } else {
            if(event.userId == followerId){
              updateView();
            }
          }*/
        break;
      case AppConstants.updateMyProfile:
        if (pref.userData?.id == otherDataArguments.userId) {
          getOtherUserProfile(showLoader: false);
        }
        break;
      case AppConstants.updateMyBusinessProfile:
        if (pref.userData?.businessId == (otherDataArguments.userId ?? "")) {
          getOtherUserProfile(showLoader: false);
        }
        break;
    }
  }

  void getGroupMember(String? id) async {
    await processData<GroupMember>(_chatRepository.getGroup(id: id ?? ""),
        showLoading: false, onSuccess: (data) {
      data.admins?.forEach((element) {
        element.isAdmin = true;
      });
      membersList = List<Members>.from(data.admins ?? [])
        ..addAll(data.members ?? []);
      var index = membersList
          .indexWhere((element) => element.sId == (pref.userData?.id ?? ""));
      print("${index}ic==dsfdfnknfkrenfkewrfnkewfnkewfnkew");
      isMyGroup = index != -1;
      notifyListeners();
    });
  }

  getOtherUserProfile(
      {bool showLoader = true, String? userId, String? addressId}) {
    debugPrint('66666666666666666-------------------->>>>>>>>>');

    //Log.debug(
    // "Address Id Are ::- ${otherDataArguments.businessAddressId} and ${otherDataArguments.isBusiness}");
    if (otherDataArguments.isBusiness) {
      debugPrint('777777777777-------------------->>>>>>>>>');

      //Log.debug(
      // "GetBusinessAddressId: ${otherDataArguments.businessAddressId}");
      processData<OtherBusinessDataResponse>(
        _authRepository.getOtherBusinessProfile(
          userId ?? otherDataArguments.userId,
          addressId ?? otherDataArguments.businessAddressId,
        ),
        showLoading: showLoader,
        onSuccess: (businessData) {
          debugPrint(
              '8888888888888-------------------->>>>>>>>>${businessData.isFollowBusiness}');
          debugPrint(
              '9999999999-------------------->>>>>>>>>${businessData.isFollowBusiness}');

          print(
              "${businessData.followerBusinessCount} businessData.followerBusinessCount---------------------------------");
          print(
              "BusinessData===============================================================================: ${businessData.toJson()}");
          print(
              "BusinessData===============================================================================: ${businessData.businessIsApprove}");
          // otherBusinessDataResponse = data;
          otherBusinessDataResponse = businessData;
          otherDataResponse = OtherDataResponse(
              userId: businessData.id,
              ownerId: businessData.userId,
              businessId: businessData.address?.businessId ?? "",
              // name: businessData.address?.businessName ??
              //     otherDataArguments.locationBusinessData?.fullName ??
              //     otherDataArguments.locationBusinessData?.name,
              name: businessData.address?.businessName ?? businessData.name,
              profilePic: businessData.address?.image,
              bio: businessData.bio,
              categoryId: businessData.categoryId,
              trust: 0,
              linkedUserCount: businessData.linkedUserCount,
              friendStatus: businessData.friendStatus,
              followerBusinessCount: businessData.followerBusinessCount,
              postCount: 0,
              docsUploadStatus: businessData.docsUploadStatus,
              openCloseBusiness: businessData.openCloseBusiness,
              workingBusinessDays: businessData.workingBusinessDays,
              isTempClose: businessData.isTempClose,
              eventsCount: 0,
              bannerImage: businessData.bannerImage ?? "",
              // photos: businessData.photos ?? [],
              photos: (otherDataArguments.isBusiness &&
                      otherDataResponse?.ownerId != pref.userData?.id)
                  ? getPhotosFilterList(
                      photosVideoList: businessData.photos ?? [],
                      friendStatus: 0,
                      //followStatus: businessData.isFollowBusiness,
                      followStatus: businessData.isFollowBusiness,
                    )
                  : businessData.photos ?? [],
              contact: businessData.contact,
              isFollowBusiness: businessData.isFollowBusiness,
              isFollowBusinesss: businessData.isFollowBusinesss,
              location: LocationData(
                  type: businessData.address?.location?.type ?? "",
                  coordinates:
                      businessData.address?.location?.coordinates ?? []),
              userStatus: businessData.businessStatus,
              // address: otherDataArguments.locationBusinessData?.address,
              address: businessData.address?.physicalAddress,
              addressId: businessData.address?.id,
              permissionData: businessData.permissions,
              businessIsApprove: businessData.businessIsApprove);

          businessAddressId = businessData.address?.id;
          allPhotosVideoList =
              List<PhotosVideoData>.from(businessData.photos ?? []);
          businessWorkingHours =
              getBusinessWorkingStatus(businessData.workingBusinessDays ?? []);
          /*if (businessWorkingHours != null) {
            getNextDayOpeningHour(businessWorkingHours!);
          }*/
          //Log.debug("CheckBusinessUserID: $userId");
          if ((userId ?? "").isEmpty) {
            getBusinessEmployee();
            getFeedList();
            getMyEventList();
            notifyListeners();
          }
          notifyListeners();
        },
      );
    } else {
      debugPrint('1000000000-------------------->>>>>>>>>');

      processData<OtherUserDataResponse>(
        _authRepository.getOtherUserProfile(otherDataArguments.userId),
        showLoading: showLoader,
        onSuccess: (data) {
          // otherUserDataResponse = data;
          debugPrint(
              '111 111 111 111-------------------->>>>>>>>>${data.isFollowBusiness}');

          otherDataResponse = OtherDataResponse(
              userId: data.userId!,
              name: data.fullName ?? data.name,
              profilePic: data.profilePic,
              bio: data.bio,
              trust: data.trust,
              linkedUserCount: data.linkedUserCount + data.linkedBusinessCount,
              followers: data.followers,
              following: data.following,
              userStatus: data.userStatus,
              friendStatus: data.friendStatus,
              postCount: data.postCount,
              isFollowBusiness: data.isFollowBusiness,
              eventsCount: data.eventsCount,
              contact: data.contact,
              address: data.address,
              employee: data.employee,
              location: data.location,
              isFollow: data.isFollow,
              bannerImage: data.bannerImage ?? "",
              isFollowBusinesss: data.isFollowBusinesss,
              // photos: data.photos ?? [],
              photos:
                  otherDataArguments.userId != Singletons.I.pref.userData?.id
                      ? getPhotosFilterList(
                          photosVideoList: data.photos ?? [],
                          friendStatus: data.friendStatus,
                          followStatus: data.isFollow,
                        )
                      : data.photos ?? [],
              permissionData: PermissionData(
                  acceptMessage: data.chatPermission,
                  location: data.locationPermission,
                  visibility: data.visibility,
                  profilePicturePermission: data.profilePicturePermission,
                  bannerImgPermission: data.bannerImgPermission,
                  designation: data.designation));
          allPhotosVideoList = List<PhotosVideoData>.from(data.photos ?? []);
          notifyListeners();
          getFeedList();
          getMyEventList();
          //Log.debug("businessData.bannerImage :: ${data.bannerImage}");
          //Log.debug("businessData.profilePic :: ${data.profilePic}");
        },
      );
      notifyListeners();
    }
  }

  void getBusinessEmployee() {
    processData<List<BusinessAddress>>(
        _authRepository.getAllBusinessAddresses(id: otherDataArguments.userId),
        onSuccess: (data) {
      addressList.clear();
      addressList.addAll(data);
      addressList.sort((a, b) {
        if (b.primaryAddress) {
          return 1;
        }
        return -1;
      });
      notifyListeners();
    });
  }

  Future<void> getLocation() async {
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
          setLatLong();
        });
      } else {
        locationPermission = await PermissionHelper.location(context)
            .checkPermission(showDeniedDialog: true);
        setLatLong();
      }
    } else {
      locationPermission = true;
      setLatLong();
    }
  }

  void setLatLong() async {
    // var locationPermission = await PermissionHelper.location(context).checkPermission(showDeniedDialog: false);
    if (locationPermission) {
      if (!pref.isLocationTimerStart) {
        eventBus.fire(AppConstants.locationPermissionGranted);
      }
      Position position = await Geolocator.getCurrentPosition();
      longitude = position.longitude;
      latitude = position.latitude;
    } else {
      latitude = -26.204444;
      longitude = 28.045556;
    }
    getNearestProfile();
    notifyListeners();
  }

  void getUserList({required String id, required String businessId}) {
    /*processData<List<UserSuggestionModel>>(
      _authRepository.getBusinessUserSuggestionList(otherDataArguments.userId),
      onSuccess: (data) {
        linkUserList = List<UserSuggestionModel>.from(data);
        notifyListeners();
      },
    );*/

    processData<List<AddEmployeeResponse>>(
        _authRepository.employeeList(id, businessId), onSuccess: (data) {
      var businessEmployee = List<AddEmployeeResponse>.from(data);
      assignEmployee = businessEmployee
          .where((element) => element.status == 2 || element.creator == 1)
          .toList();
      notifyListeners();
    });
  }

  void getNearestProfile() {
    var locationData = LocationDataReq(
      lat: pref.globalSearchLocation?.latitude ?? latitude,
      long: pref.globalSearchLocation?.longitude ?? longitude,
      range: 100,
      skipId: otherDataArguments.userId,
      search: "",
    );
    processData<List<LocationUserData>>(
      _authRepository.getUserListFromLocation(locationData),
      showLoading: false,
      onSuccess: (data) {
        // pref.currentLocation  = LocationInterval(longitude: longitude, latitude: latitude);
        nearestPeopleList = List<LocationUserData>.from(data);
        notifyListeners();
      },
    );
  }

  void onLinkedOpen() {
    if (pref.isLogin) {
      if ((otherDataResponse?.linkedUserCount ?? 0) > 0) {
        Navigator.of(context).pushNamed(LinkedContactView.routeName,
            arguments: LinkData(
              userId: otherDataArguments.userId,
              type: otherDataArguments.isBusiness ? 2 : 1,
              businessOwnerId: otherDataResponse?.ownerId ?? "",
              isLoginUser: pref.userData?.id == otherDataResponse?.userId,
            ));
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void onFollowers() {
    if (pref.isLogin) {
      if ((otherDataResponse?.followers ?? 0) > 0) {
        Navigator.of(context).pushNamed(FollowerAndFollowingView.routeName,
            arguments: FollowersData(
                userId: otherDataArguments.userId, type: "follower"));
      } else if ((otherDataResponse?.followerBusinessCount ?? 0) > 0) {
        Navigator.of(context).pushNamed(FollowerAndFollowingView.routeName,
            arguments: FollowersData(
                userId: otherDataArguments.userId, type: "businessFollower"));
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void onFollowing() {
    if (pref.isLogin) {
      if ((otherDataResponse?.following ?? 0) > 0) {
        Navigator.of(context).pushNamed(FollowerAndFollowingView.routeName,
            arguments: FollowersData(
                userId: otherDataArguments.userId, type: "following"));
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void openOtherUserProfile(String userId) {
    Navigator.of(context).pushNamed(
      OtherProfileViewStep2.routeName,
      arguments: OtherDataArguments(userId: userId),
    );
  }

  Future<void> onChatTap(
      [String userId = "",
      int convType = 1,
      int employee = 0,
      String employeeId = "",
      String businessAddressId = "",
      String selectMessage = '',
      String businessChatCategoryId = '']) async {
    print("on chat other profile-------------------------------");
    print(
        "${selectMessage}  yyon chat other profile-------------------------------");
    print(
        "${businessAddressId} hhhon chat other profile-------------------------------");
    print(
        "${businessChatCategoryId} jjjjon chat other profile-------------------------------");
    if (pref.isLogin) {
      if (otherDataArguments.isBusiness || employee == 1) {
        print(
            "${pref.userData?.id},pref.userData?.id-------------------------------");
        print("${userId},userId-----------Pro-------------------");
        print("${convType},convType-----------Pro-------------------");
        print(
            "${selectMessage},selectMessage-----------Pro-------------------");
        print(
            "${employee},employee---!!!!-----------HProooooooe-------------------");
        // var inbox = await database.getBusinessInboxData(
        //     pref.userData!.id!, userId, selectMessage);
        var hasConversation = employee == 1 && employeeId.isNotEmpty
            ? await database
                .getEmployeeBusinessConversation(pref.userData?.id, userId,
                    convType, employeeId, selectMessage)
                .getSingleOrNull()
            : await database
                .getBusinessConversation(
                  pref.userData?.id,
                  userId,
                  convType,
                )
                .getSingleOrNull();

        print(
            "${hasConversation},hasConversation chat other profile-------------------------------");
        if (hasConversation == null) {
          print(
              "${hasConversation},hasConversation chat other profile------ifffffffffffffff-------------------------");
          print(
              "${businessChatCategoryId},businessChatCategoryId------------------------------------------------");
          createBusinessChat(
              userId: userId,
              convType: convType,
              employee: employee,
              employeeId: employeeId,
              businessAddressId: businessAddressId,
              selectMessage: selectMessage,
              businessChatCategoryId: businessChatCategoryId);
          // createBusinessChat(
          //     userId: userId,
          //     convType: convType,
          //     employee: employee,
          //     employeeId: employeeId,
          //     selectedMessageSubject:selectedMessageSubject
          //     );
        } else {
          print(
              "${hasConversation},hasConversation chat other profile------elseeeeeeeeeeeeee-------------------------");
          var inbox = await database.getBusinessInboxData(
              pref.userData!.id!, userId, selectMessage);
          inbox = inbox?.copyWith(message: selectMessage);
          //  Log.success("INBOX DETAILS____ ${inbox?.toJson()}");
          if (!(inbox?.active ?? false)) {
            print("If====================");
            createBusinessChat(
                userId: userId,
                convType: convType,
                employee: employee,
                employeeId: employeeId,
                businessAddressId: businessAddressId,
                selectMessage: selectMessage,
                businessChatCategoryId: businessChatCategoryId);
          } else {
            Navigator.of(context)
                .pushNamed(BusinessChatView.routeName, arguments: inbox);
          }
        }
      } else {
        var conversation = await database
            .getConversation(pref.userData?.id, otherDataArguments.userId,
                ConvType.user.index + 1)
            .getSingleOrNull();

        //Log.debug("GetConversation: $conversation");

        if (conversation == null) {
          socket.emitWithAck("createConversation", data: {
            "to": otherDataArguments.userId,
            "from": pref.userData?.id,
            "type": ConvType.user.index + 1
          }, handler: (data) async {
            //   print("MainProvider._handleOnMessage: $data");
            if (data["success"]) {
              data["user"] = ChatUser.fromJson(data["user"]);

              if (data["createdDate"] == 0) {
                data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
              }

              if (data["updatedDate"] == 0) {
                data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
              }

              data["employee"] = null;
              data["members"] = null;
              data["admins"] = null;

              Conversation conversation = Conversation.fromJson(data);
              await database.insertConversation(conversation);
              socket.join([conversation.receiverId ?? ""]);

              var inbox = await database.getInboxData(
                  pref.userData!.id!, otherDataArguments.userId);

              Navigator.of(context)
                  .pushNamed(ChatView.routeName, arguments: inbox);
            } else {
              // TODO
              // MESSAGE LIMIT FOR CURRENT PLAN
              /*showAppDialog(
                                                context: context,
                                                title: "PLAN",
                                                content: "Today chat limit over",
                                                positiveButton: AppDialogButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    label: "OKAY"));*/
            }
          });
        } else {
          var inbox = await database.getInboxData(
              pref.userData!.id!, otherDataArguments.userId);
          Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
        }
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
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

  void followUnfollow() {
    Map<String, dynamic> map = {};
    map['toUserfollow'] = otherDataResponse?.userId;
    map['isBusiness'] = (otherDataArguments.isBusiness == true ? 1 : 0);
    // inspect(otherDataResponse);
    // inspect(otherDataArguments);
    //map['isBusiness'] = 0;
    processData(
      _socialsRepository.followUnFollowUser(data: map),
      onSuccess: (data) {
        //Log.debug("DATA ::$data");
        eventBus.fire(AppConstants.followUnfollowUser, {
          "userId": otherDataArguments.userId,
          "isBusiness": otherDataArguments.isBusiness
        });
        print(
            "${otherDataResponse?.isFollow},-----------------isFollow--------------ttttttttttttttttttttttttttttttttttttttttttttttttt");
        print(
            "${otherDataArguments.isBusiness} otherDataArguments.isBusinessotherDataArguments.isBusiness");
        print(
            "${otherDataResponse?.isFollowBusiness} otherDataResponse?.isFollowBusiness otherDataResponse?.isFollowBusiness");
        otherDataArguments.isBusiness == true
            ? commonSnackBar(
                "${otherDataResponse?.isFollowBusinesss.length == 0 ? "you are now following" : "you are not following"} ${otherDataResponse?.name ?? ""}")
            : commonSnackBar(
                "${otherDataResponse?.isFollow == 0 ? "you are now following" : "you are not following"} ${otherDataResponse?.name ?? ""}");
        //  if (otherDataArguments.isBusiness == true) {
        //   updateView(true);
        //  }
      },
    ).then((value) {
      getOtherUserProfile();
    });
  }

  void updateView(bool isBusiness) {
    otherDataResponse = otherDataResponse?.copyWith(
      isFollow: isBusiness
          ? otherDataResponse?.isFollow
          : otherDataResponse?.isFollow == 0
              ? 1
              : 0,
      isFollowBusiness: isBusiness
          ? otherDataResponse?.isFollowBusiness
          : otherDataResponse?.isFollowBusiness == 0
              ? 1
              : 0,
      followerBusinessCount: otherDataResponse?.isFollowBusiness == 1
          ? (otherDataResponse!.followerBusinessCount - 1)
          : (otherDataResponse!.followerBusinessCount + 1),
      followers: otherDataResponse?.isFollow == 1
          ? (otherDataResponse!.followers - 1)
          : (otherDataResponse!.followers + 1),
    );
    if (otherDataArguments.userId != Singletons.I.pref.userData?.id ||
        (otherDataArguments.isBusiness &&
            otherDataResponse?.ownerId != Singletons.I.pref.userData?.id)) {
      otherDataResponse?.photos = List<PhotosVideoData>.from(
        getPhotosFilterList(
          photosVideoList: allPhotosVideoList,
          friendStatus: isBusiness ? 0 : otherDataResponse?.friendStatus ?? 0,
          // followStatus: isBusiness
          //     ? otherDataResponse?.isFollowBusiness ?? 0
          //     : otherDataResponse?.isFollow ?? 0,
          followStatus: isBusiness
              ? otherDataResponse?.isFollowBusiness ?? 0
              : otherDataResponse?.isFollow ?? 0,
        ),
      );
    }
    notifyListeners();
  }

  void userLink() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isLogin) {
        if (otherDataResponse!.friendStatus == 0 ||
            otherDataResponse!.friendStatus == 4) {
          if (otherDataArguments.isBusiness) {
            processData(
              _linkListRepository.linkedBusiness(
                  businessId: otherDataArguments.userId),
              onSuccess: (data) {
                otherDataResponse = otherDataResponse?.copyWith(
                    friendStatus: 3,
                    linkedUserCount:
                        (otherDataResponse?.linkedUserCount ?? 0) + 1);
                eventBus.fire(AppConstants.friendStatusChanged,
                    otherDataArguments.userId);
                notifyListeners();
              },
            );
          } else {
            processData(
              _linkListRepository.linkedUser(userId: otherDataArguments.userId),
              onSuccess: (data) {
                otherDataResponse!.friendStatus = 1;
                eventBus.fire(AppConstants.friendStatusChanged,
                    otherDataArguments.userId);
                notifyListeners();
              },
            );
          }
        }
      } else {
        showDialog(
          context: context,
          builder: (ctx) => const LoginDialog(),
        );
      }
    }
  }

  void viewPost(List<SocialsData>? socialsFeedBackDataList) {
    if (pref.isLogin) {
      context.navigator.pushNamed(OtherPostView.routeName,
          arguments: OtherPostArgument(
            postList: socialsFeedBackDataList ?? [],
            userName: otherDataResponse?.userId != pref.userData?.id
                ? otherDataResponse?.name
                : "",
          ));
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void viewEvents() {
    if (pref.isLogin) {
      commonSnackBar(S.of(context).thisFeaturesIsNotAvailable);
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  getMyEventList() async {
    try {
      // return await processData<List<EventModel>>(_userRepository.getEventList(id: otherDataArguments.userId), onSuccess: (data) {
      return await processData<List<EventModel>>(
          _userRepository.getUserBusinessEventList(
            userId:
                otherDataArguments.isBusiness ? "" : otherDataResponse?.userId,
            businessId:
                otherDataArguments.isBusiness ? otherDataResponse?.userId : "",
          ), onSuccess: (data) {
        //Log.debug("data Are ::- ${jsonEncode(data)}");
        eventList.clear();
        eventList.addAll(data);
        notifyListeners();
      });
    } catch (e) {
      //   Log.error("Error Are ::- ${e.toString()}");
    }
  }

  void onTapMap() {
    if (!(Singletons.I.pref.userData?.permissions?.location.notShared ??
            false) ||
        (otherDataArguments.isBusiness &&
            otherDataResponse?.ownerId == Singletons.I.pref.userData?.id)) {
      var tempAddressList = List<BusinessAddress>.from(addressList);
      if ((businessAddressId ?? "").isNotEmpty) {
        var data = tempAddressList
            .firstWhere((element) => element.id == businessAddressId);
        tempAddressList.remove(data);
        tempAddressList.insert(0, data);
      }
      Navigator.of(context).pushNamed(AllBusinessLocationMapView.routeName,
          arguments:
              AllBusinessMapArgument(businessAddressList: tempAddressList));
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
    }
  }

  void onChatButtonTap() {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
    if (pref.isBusinessSelect) {
      if (pref.isBusinessVerify == false) {
        ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
      } else {
        if (otherDataArguments.isBusiness) {
          print("i am in the fffffffffffffffffffffffffffffff");
          showBusinessSubjectDialog();
        } else if (!(otherDataResponse?.employee?.businessId ?? "")
            .isNullOrEmpty) {
          print("i am in the felseeeeeeffffffffffffffffffffffffffffff");
          showEmployeeSubjectDialog();
        } else {
          print("i am in the elseeeeeeeeeeeeeeeeeee");
          onChatTap();
        }
      }
    }else{
      if (otherDataArguments.isBusiness) {
          print("i am in the fffffffffffffffffffffffffffffff");
          showBusinessSubjectDialog();
        } else if (!(otherDataResponse?.employee?.businessId ?? "")
            .isNullOrEmpty) {
          print("i am in the felseeeeeeffffffffffffffffffffffffffffff");
          showEmployeeSubjectDialog();
        } else {
          print("i am in the elseeeeeeeeeeeeeeeeeee");
          onChatTap();
        }
      }
    }
  }

  void showBusinessSubjectDialog() {
    manageSubjectFilterList(otherDataResponse?.categoryId ?? "");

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
                          S.of(context).selectMessageSubject,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      // itemCount: subjectList.length,
                      itemCount: filterSubjectListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            // onChatTap();
                            selectedMessageSubject =
                                filterSubjectListData[index].name.toString();
                            print(
                                "${selectedMessageSubject},selectedMessageSubject ==============================================");
                            print(
                                "${filterSubjectListData[index].subjectId.toString()},jjjjjjjjjjjjjjjjjjjjjjjjj ===================!!!!!!!!!===========================");
                            //    otherDataResponse?.employee?.businessId ?? "",
                            // ConvType.business.index + 1,
                            // 1,
                            // otherDataResponse?.userId ?? "",
                            // "",
                            // filterSubjectListData[index].name.toString(),
                            // filterSubjectListData[index]
                            //     .subjectId
                            //     .toString());
                            onChatTap(
                                otherDataResponse?.userId ?? "",
                                ConvType.business.index + 1,
                                1,
                                '',
                                '',
                                filterSubjectListData[index].name.toString(),
                                filterSubjectListData[index]
                                    .subjectId
                                    .toString());
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 12,
                                right: 12,
                                bottom:
                                    index == (filterSubjectListData.length - 1)
                                        ? 0
                                        : 12),
                            child: Text(
                              filterSubjectListData[index].name.toString(),
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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

  void showEmployeeSubjectDialog() {
    manageSubjectFilterList(otherDataResponse?.employee?.categoryId ?? "");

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
                          S.of(context).selectMessageSubject,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: filterSubjectListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        print(
                            "ttttttttttttttttttttttttttttttttttttttttttttttt");
                        print(
                            filterSubjectListData[index].subjectId.toString());
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            //onChatTap();
                            selectedMessageSubject =
                                filterSubjectListData[index].name.toString();

                            onChatTap(
                                otherDataResponse?.employee?.businessId ?? "",
                                ConvType.business.index + 1,
                                1,
                                otherDataResponse?.userId ?? "",
                                "",
                                filterSubjectListData[index].name.toString(),
                                filterSubjectListData[index]
                                    .subjectId
                                    .toString());
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 12,
                                right: 12,
                                bottom:
                                    index == (filterSubjectListData.length - 1)
                                        ? 0
                                        : 12),
                            child: Text(
                              filterSubjectListData[index].name.toString(),
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      print("Tap on Personal");
                      Navigator.of(context).pop();
                      onChatTap();
                    },
                    child: Text(
                      S.of(context).personalMessage,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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

  void manageSubjectFilterList(String categoryId) {
    var isSubjectSelect = false;
    var subjectListData = pref.subjectData?.subjectCategoryList ?? [];
    for (var element in subjectListData) {
      if (!isSubjectSelect) {
        if (element.categoryId == categoryId) {
          filterSubjectListData.clear();
          filterSubjectListData.addAll(element.child);
          isSubjectSelect = true;
        }
      }
    }

    //Log.debug("SubjectListLength: ${subjectListData.length}");
    //Log.debug("SubjectListLength123: ${subjectListData[0].toJson()}");

    if (filterSubjectListData.isEmpty) {
      filterSubjectListData.clear();
      if (subjectListData.isNotEmpty) {
        filterSubjectListData
            .addAll(List<SubjectListData>.from(subjectListData[0].child));
      }
    }
    notifyListeners();
  }

  Future<void> joinGroup() async {
    /*if (isMyGroup) {
      InboxDetails? inboxDetails = await Singletons.I.database.getGroupInboxData(pref.userData!.id!, groupData?.sId ?? "");
      if (inboxDetails != null) {
        Navigator.of(context).pushNamed(
          GroupChatView.routeName,
          arguments: inboxDetails,
        );
      }
    } else {
      processData<dynamic>(_chatRepository.addGroupMember(groupId: groupData?.sId ?? "", userId: pref.userData?.id ?? ""), onSuccess: (data) {
        isMyGroup = true;
        notifyListeners();
      });
    }*/

    //var hasConversation = await database.getGroupConversation(pref.userData?.id, groupData?.sId).getSingleOrNull();
    var hasConversation1 =
        database.getGroupConversation(pref.userData?.id, groupData?.sId);
    //Log.debug("GetConversation: ${hasConversation1.get()}");
    var conversationData = await hasConversation1.get();

    // if (hasConversation == null) {
    if (conversationData.isEmpty) {
      socket.emitWithAck("createGroupConversation", data: {
        "userId": pref.userData?.id,
        "groupId": groupData?.sId,
      }, handler: (data) async {
        //Log.debug("MainProvider.createGroupConversation: $data");

        data["senderId"] = pref.userData?.id;
        data["groupData"] = Group.fromJson(data["groupData"]);
        if (data["members"] != null) {
          data["members"] = (data["members"] as List)
              .map((e) => ChatUser.fromJson(e))
              .toList();
        }
        if (data["admins"] != null) {
          data["admins"] = (data["admins"] as List)
              .map((e) => ChatUser.fromJson(e))
              .toList();
        }
        if (data["createdDate"] == 0) {
          data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
        }

        if (data["updatedDate"] == 0) {
          data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
        }
        Conversation conversation = Conversation.fromJson(data);
        await database.insertConversation(conversation);
        socket.join([conversation.chatId ?? ""]);

        getGroupMember(otherDataArguments.groupData?.sId);

        var inbox = await database.getGroupInboxData(
            pref.userData!.id!, groupData?.sId ?? "");
        print("iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
        print(inbox);
        // inbox = inbox?.copyWith(message: selectedMessageSubject);
        //  Log.success("INBOX DETAILS ${inbox?.toJson()}");
        Navigator.of(context)
            .pushNamed(GroupChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getGroupInboxData(
          pref.userData!.id!, groupData?.sId ?? "");
      // inbox = inbox?.copyWith(message: selectedMessageSubject);
      // Log.success("INBOX DETAILS ${inbox?.toJson()}");
      Navigator.of(context)
          .pushNamed(GroupChatView.routeName, arguments: inbox);
    }
  }

  String getButtonName() {
    var index = membersList
        .indexWhere((element) => element.sId == (pref.userData?.id ?? ""));
    isMyGroup = index != -1;
    return index == -1 ? "join group" : "open chat";
  }

  void openNavigateRoute() {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      //Log.debug(
      // "DestinationLatLng: Lat: ${otherDataResponse?.location?.coordinates.last}, Long: ${otherDataResponse?.location?.coordinates.last}");
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
          source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0.0,
              pref.geoTag?.location?.coordinates.first ?? 0.0),
          destination: LatLng(
              otherDataResponse?.location?.coordinates.last ?? 0.0,
              otherDataResponse?.location?.coordinates.first ?? 0.0),
        ),
      );
    } else {
      commonSnackBar(S.of(context).yourLocationPermissionIsDisabled);
    }
  }

  void openReportIssue() {
    //Log.debug(
    // "otherDataArguments.businessId1 :${otherBusinessDataResponse?.address?.businessId}");
    //Log.debug(
    //"otherDataArguments.groupId1 :${otherDataArguments.groupData?.sId}");
    //Log.debug("otherDataArguments.userId1 :${otherDataArguments?.userId}");
    //TODO :Confirm this id
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (otherDataArguments.isBusiness) {
        Navigator.of(context).pushNamed(ReportIssueView.routeName,
            arguments: ReportTypeArgsModel(
                reportToTypeId: ReportToType.business.index,
                reportId: otherBusinessDataResponse?.address?.businessId));
      } else if (otherDataArguments.groupData != null) {
        Navigator.of(context).pushNamed(ReportIssueView.routeName,
            arguments: ReportTypeArgsModel(
                reportToTypeId: ReportToType.group.index,
                reportId: otherDataArguments.groupData?.sId));
      } else {
        Navigator.of(context).pushNamed(ReportIssueView.routeName,
            arguments: ReportTypeArgsModel(
                reportToTypeId: ReportToType.user.index,
                reportId: otherDataArguments.userId));
      }
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void createBusinessChat(
      {required String userId,
      required int convType,
      required int employee,
      required String employeeId,
      required String businessAddressId,
      required String businessChatCategoryId,
      String? selectMessage}) {
    socket.emitWithAck("createBusinessConversation", data: {
      "to": userId,
      "from": pref.userData?.id,
      "type": convType,
      "employee": employee,
      "employeeId": employeeId,
      "businessAddressId": businessAddressId,
      "businessChatCategoryId": businessChatCategoryId,
      "chatCategory": selectMessage,
    }, handler: (data) async {
      print("${data} data-------------------------");
      print(
          "data-------------------------${Business.fromJson(data["business"]).businessLocationName}");

      //Log.debug("MainProvider.createConversation: $data");

      data["senderId"] = pref.userData?.id;
      data["businessAddressId"] = businessAddressId;
      data["businessChatCategoryId"] = businessChatCategoryId;
      data["business"] = Business.fromJson(data["business"]);
      data["user"] = ChatUser.fromJson(data["user"]);
      if (data["employee"] != null) {
        // data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
        data["employee"] = (data["employeeData"] as List)
            .map((e) => ChatUser.fromJson(e))
            .toList();
      }

      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      data["chatCategory"] = selectMessage;
      // inspect(data);
      // database.alterTable('conversations', "businessChatCatgoryId");
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.receiverId ?? ""]);
      print(selectMessage);
      print("7777777--------");

      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, userId, selectMessage!);
      // inspect(inbox);
      print("${inbox?.chatId} ----------inbox----------------------inbox");
      inbox = inbox?.copyWith(message: selectMessage);

      Navigator.of(context)
          .pushNamed(BusinessChatView.routeName, arguments: inbox);
      print('------------------->>>>>>>>ssssssssss-----${inbox?.chatCategory}');
    });
  }

//   void createBusinessChat({
//     required String userId,
//     required int convType,
//     required int employee,
//     required String employeeId,
//      required String selectedMessageSubject,
//      required String businessChatCategoryId,
//   }) {
//     print("i ma  hereeeeeeeeeeeeeeeeeeeeeeeeeeeeeeefffffffffffffffffffffffffffeeeeeeeeeeeee");
//     socket.emitWithAck("createBusinessConversation", data: {
//       "to": userId,
//       "from": pref.userData?.id,
//       "type": convType,
//       "employee": employee,
//       "employeeId": employeeId,
//       "chatCategory": selectedMessageSubject,
//       "businessChatCategoryId": businessChatCategoryId,
//     }, handler: (data) async {
//       //Log.debug("MainProvider.createConversation: $data");
// print("i ma  hereeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
//       data["senderId"] = pref.userData?.id;
//       data["business"] = Business.fromJson(data["business"]);
//       data["user"] = ChatUser.fromJson(data["user"]);
//       if (data["employee"] != null) {
//         // data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
//         data["employee"] = (data["employeeData"] as List)
//             .map((e) => ChatUser.fromJson(e))
//             .toList();
//       }

//       if (data["createdDate"] == 0) {
//         data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
//       }

//       if (data["updatedDate"] == 0) {
//         data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
//       }
//       Conversation conversation = Conversation.fromJson(data);
//       await database.insertConversation(conversation);
//       socket.join([conversation.receiverId ?? ""]);

//       var inbox = await database.getBusinessInboxData(
//           pref.userData!.id!, userId, selectedMessageSubject);
//           print("asckkashkklshasklhaskclhsaklhasklhas");
//       inbox = inbox?.copyWith(message: selectedMessageSubject);

//       // Navigator.of(context)
//       //     .pushNamed(BusinessChatView.routeName, arguments: inbox);
//     });
//   }

  void onTapSelectLocation(int index) {
    if (addressList[index].id != businessAddressId) {
      addressList[index].isAddressSelected = false;
      getUserList(
          id: otherDataArguments.userId,
          businessId: addressList[index].id ?? "");
      getOpenProfileFromAddress(index);

      notifyListeners();
    } else {
      addressList[index].isAddressSelected = true;
      notifyListeners();
    }
  }

  getOpenProfileFromAddress(int index) {
    getOtherUserProfile(
      userId: otherDataArguments.userId,
      addressId: addressList[index].id ?? "",
    );
    /*processData<OtherBusinessDataResponse>(
      _authRepository.getOtherBusinessProfile(
        otherDataArguments.userId,
        addressList[index].id ?? "",
      ),
      onSuccess: (businessData) {
        //Log.debug("BusinessData: ${businessData.toJson()}");
        // otherBusinessDataResponse = data;
        businessAddressId = businessData.address?.id ?? "";
        //Log.debug("Id are ::- $businessAddressId");
        otherDataResponse = OtherDataResponse(
            userId: businessData.id,
            ownerId: businessData.userId,
            name: businessData.address?.businessName ?? otherDataArguments.locationBusinessData?.fullName ?? otherDataArguments.locationBusinessData?.name,
            profilePic: businessData.image,
            bio: businessData.bio,
            trust: 0,
            linkedUserCount: businessData.linkedUserCount,
            friendStatus: businessData.friendStatus,
            postCount: 0,
            eventsCount: 0,
            contact: businessData.contact,
            location: LocationData(type: businessData.address?.location?.type ?? "", coordinates: businessData.address?.location?.coordinates ?? []),
            userStatus: businessData.businessStatus,
            // address: otherDataArguments.locationBusinessData?.address,
            address: businessData.address?.physicalAddress,
            permissionData: businessData.permissions);

        notifyListeners();
      },
    );*/
  }

  void getFeedList() {
    /*processData<List<SocialsData>>(
      _authRepository.getFeedBackList(userId: otherDataResponse?.userId),
      onSuccess: (data) {
        socialsFeedBackDataList =
            // List<SocialsData>.from(data.where((element) => (element.image ?? []).isNotEmpty || (element.video ?? []).isNotEmpty).toList());
            List<SocialsData>.from(data);
        // feedbackList= socialsFeedBackDataList.first.image ??[];
        // //Log.debug("SocialsData ::- $feedbackList");
        Log.success("SocialsData ::- ${jsonEncode(data)}");
        notifyListeners();
      },
    );*/

    processData<List<SocialsData>>(
      _authRepository.userBusinessPost(
        userId: otherDataArguments.isBusiness ? "" : otherDataResponse?.userId,
        businessId:
            otherDataArguments.isBusiness ? otherDataResponse?.userId : "",
      ),
      onSuccess: (data) {
        allFeedList = List<SocialsData>.from(data);
        socialsFeedBackDataList = List<SocialsData>.from(data
            .where((element) =>
                (element.image ?? []).isNotEmpty ||
                (element.video ?? []).isNotEmpty ||
                (element.repost?.image ?? []).isNotEmpty ||
                (element.repost?.video ?? []).isNotEmpty)
            .toList());
        //List<SocialsData>.from(data);
        // feedbackList= socialsFeedBackDataList.first.image ??[];
        // //Log.debug("SocialsData ::- $feedbackList");
        //Log.success("AllFeedList: ${allFeedList.length}");
        // Log.success("ImageVideoFeedList: ${socialsFeedBackDataList.length}");
        notifyListeners();
      },
    );
  }

  void viewPhotos() {
    Navigator.push(context, MaterialPageRoute(
      builder: (context) {
        return PhotoGridView(otherDataResponse?.photos ?? []);
      },
    ));
  }

  void interestedOrRsvpEvent(String eventId,
      {required int status, required String isFrom}) {
    Map<String, dynamic> map = {};
    map["eventId"] = eventId;
    map["status"] = status;

    processData(
      _eventListRepository.eventJoin(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventId, status: status);
        /*var allIndex = eventList.indexWhere((element) => element.eId == eventId);
        if (allIndex != -1) {
          eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
          if (status == EventActionStatus.youRsvpMemberForEvent.value) {
            eventList[allIndex] = eventList[allIndex].copyWith(rsvpUserCount: eventList[allIndex].rsvpUserCount + 1);
          } else if (status == EventActionStatus.youInterestedForEvent.value) {
            eventList[allIndex] = eventList[allIndex].copyWith(interestedUserCount: eventList[allIndex].interestedUserCount + 1);
          }
        }
        notifyListeners();*/
      },
    );
  }

  void interestedToRsvp(
    String eventId, {
    required int status,
    required String isFrom,
    required String rsvpDate,
  }) {
    if (isRsvpDateCheck(rsvpDate: rsvpDate) &&
        status == EventActionStatus.youRsvpMemberForEvent.value) {
      commonSnackBar("rsvp date is over for this event");

      return;
    }

    Map<String, dynamic> map = {};
    map["eventId"] = eventId;
    map["status"] = status;

    processData(
      _eventListRepository.interestedToRsvp(data: map),
      onSuccess: (data) {
        manageInterestedToRsvpStatus(eventId,
            status: status, isFromInterestedToRsvp: true);
      },
    );
  }

  void manageInterestedToRsvpStatus(String eventId,
      {required int status, bool isFromInterestedToRsvp = false}) {
    ///All Event List
    var allIndex = eventList.indexWhere((element) => element.eId == eventId);
    if (allIndex != -1) {
      eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[allIndex] = eventList[allIndex].copyWith(
          rsvpUserCount: eventList[allIndex].rsvpUserCount + 1,
          interestedUserCount: isFromInterestedToRsvp
              ? eventList[allIndex].interestedUserCount - 1
              : eventList[allIndex].interestedUserCount,
        );
      } else if (status == EventActionStatus.youInterestedForEvent.value) {
        eventList[allIndex] = eventList[allIndex].copyWith(
            interestedUserCount: eventList[allIndex].interestedUserCount + 1);
      }
    }
    joinGrpChat(eventId);
    notifyListeners();
  }

  rejectDialog(String invitedUserId,
      {required int status, required String isFrom}) {
    showDialog(
        context: context,
        builder: (context) {
          return Form(
            key: formKey,
            child: Dialog(
              insetPadding: const EdgeInsets.only(
                left: 24,
                right: 24,
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 31,
                  bottom: 26,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      S.of(context).reason,
                      style: context.textTheme.headlineLarge?.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const Gap(20),
                    TextFormField(
                      controller: reasonController,
                      /*validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "enter the reason";
                        }
                        return null;
                      },*/
                      decoration: InputDecoration(
                        hintText: S.of(context).writeReason,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          decoration: TextDecoration.none,
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const Gap(31),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.lightCard,
                              elevation: 0,
                            ),
                            child: FittedBox(
                              child: Text(
                                S.of(context).cancel,
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              rejectEvent(invitedUserId,
                                  status: status, isFrom: isFrom);
                            },
                            child: FittedBox(
                              fit: BoxFit.fill,
                              child: Text(
                                S.of(context).decline,
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  color: context.colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  void rejectEvent(String invitedUserId,
      {required int status, required String isFrom}) {
    if (formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      processData<MessageResponse>(
          _eventListRepository.acceptAndRejectEventRequest(
              id: invitedUserId,
              acceptAndRejectRequest: AcceptAndRejectRequest(
                  status: 2, rejectReason: reasonController.text.trim())),
          onSuccess: (data) {
        manageAcceptRejectStatus(invitedUserId, 2);
      });
    }
    reasonController.clear();
  }

  void manageAcceptRejectStatus(String invitedUserId, int status) {
    var allIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (allIndex != -1) {
      eventList[allIndex] = eventList[allIndex].copyWith(invitedStatus: status);
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[allIndex] = eventList[allIndex]
            .copyWith(rsvpUserCount: eventList[allIndex].rsvpUserCount + 1);
      }
    }

    var upcomingIndex = eventList
        .indexWhere((element) => element.invitedUserId == invitedUserId);
    if (upcomingIndex != -1) {
      eventList[upcomingIndex].invitedStatus = status;
      if (status == EventActionStatus.youRsvpMemberForEvent.value) {
        eventList[upcomingIndex].rsvpUserCount =
            eventList[upcomingIndex].rsvpUserCount + 1;
      }
    }
    notifyListeners();
  }

  void acceptEventRequest(String invitedUserId,
      {required String eventId,
      required int status,
      required String isFrom,
      required String rsvpDate}) {
    if (isRsvpDateCheck(rsvpDate: rsvpDate)) {
      commonSnackBar("rsvp date is over for this event");

      return;
    }

    processData<MessageResponse>(
        _eventListRepository.acceptAndRejectEventRequest(
            id: invitedUserId,
            acceptAndRejectRequest: AcceptAndRejectRequest(status: status)),
        onSuccess: (data) {
      //Log.debug("accept : $data");
      joinGrpChat(eventId);
      manageAcceptRejectStatus(invitedUserId, status);
    });
  }

  void openAllEvent() {
    Navigator.of(context).pushNamed(MyEventListView.routeName,
        arguments: EventDataArguments(
          userId: otherDataResponse?.userId ?? "",
          userName: otherDataResponse?.name ?? "",
          isBusiness: otherDataArguments.isBusiness,
        ));
  }

  openProfileView() {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Navigator.of(context).pushNamed(PersonalProfileComplete.routeName);
    }
  }

  openBusinessProfileView() {
    Navigator.of(context)
        .pushNamed(BusinessProfile.routeName, arguments: pref.businessData);
  }

  List<SocialsData> getOnlyImageVideoPostList() {
    return List<SocialsData>.from(socialsFeedBackDataList
        .where((element) =>
            (element.image ?? []).isNotEmpty ||
            (element.video ?? []).isNotEmpty ||
            isRepostImageVideoNotEmpty(element))
        .toList());
  }

  bool isRepostImageVideoNotEmpty(SocialsData element) {
    if (element.repost == null) {
      return false;
    } else {
      if ((element.repost?.image ?? []).isNotEmpty) {
        return true;
      } else if ((element.repost?.video ?? []).isNotEmpty) {
        return true;
      } else {
        return false;
      }
    }
  }

  String getImageVideo(SocialsData data) {
    if ((data.image ?? []).isNotEmpty) {
      return Singletons.I.environment.config.postImageVideo + data.image!.first;
    } else if ((data.video ?? []).isNotEmpty) {
      return Singletons.I.environment.config.postVideoThumbnail +
          data.video!.first.thumbnail;
    } else if (data.repost != null) {
      if ((data.repost?.image ?? []).isNotEmpty) {
        return Singletons.I.environment.config.postImageVideo +
            ((data.repost?.image ?? []).first);
      } else if ((data.repost?.video ?? []).isNotEmpty) {
        return Singletons.I.environment.config.postVideoThumbnail +
            (data.repost?.video ?? []).first.thumbnail;
      } else {
        return "";
      }
    } else {
      return "";
    }
  }

  bool isVideo(SocialsData data) {
    if ((data.video ?? []).isNotEmpty) {
      return true;
    } else if (data.repost != null) {
      if ((data.repost?.video ?? []).isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  List<PhotosVideoData> getPhotosFilterList(
      {required List<PhotosVideoData> photosVideoList,
      required int friendStatus,
      required int followStatus}) {
    List<PhotosVideoData> list = [];

    for (var element in (photosVideoList)) {
      if (element.permission == PhotoVideoPermission.public.value ||
          (element.permission == PhotoVideoPermission.linkAndFollowList.value &&
              (friendStatus == 3 && followStatus == 1)) ||
          (element.permission == PhotoVideoPermission.linkList.value &&
              friendStatus == 3) ||
          (element.permission == PhotoVideoPermission.followList.value &&
              followStatus == 1)) {
        list.add(element);
      }
    }
    return list;
  }

  void onEdit(EventModel eventDetail) {
    Navigator.of(context).pushNamed(
      CreateEventView.routeName,
      arguments: eventDetail,
    );
  }

  /*getNextDayOpeningHour(BusinessWorkingHours businessHoursData) {
    var currentDayIndex = (otherDataResponse?.workingBusinessDays ?? []).indexWhere((element) => element.id == businessHoursData.id);
    //Log.debug("currentDayIndex: $currentDayIndex");
    if (currentDayIndex != -1) {
      if (currentDayIndex < 6) {
        var newData = (otherDataResponse?.workingBusinessDays ?? [])[currentDayIndex == 0 ? currentDayIndex : currentDayIndex + 1];
        if (newData.isOpenDay == 1) {
          if ((newData.openUtcTime ?? "").isNotEmpty) {
            //Log.debug("LastFromUtcNotEmpty");
            closedTime = "closed - opens ${getConvertTime(newData.openUtcTime ?? "", format: "hh:mm a")} (${getDayNameFromId(newData)})";
          } else {
            //Log.debug("LastFromUtcEmpty");
            closedTime = "today closed - opens 24 hours (${getDayNameFromId(newData)})";
          }
        } else {
          //Log.debug("LastFromOpenDay0");
          getNextDayOpeningHour((otherDataResponse?.workingBusinessDays ?? [])[currentDayIndex + 1]);
        }
      } else {
        if (currentDayIndex == 6) {
          //Log.debug("LastFrom6");
          getNextDayOpeningHour((otherDataResponse?.workingBusinessDays ?? [])[0]);
        } else {
          //Log.debug("LastFromAbove6");
          getNextDayOpeningHour((otherDataResponse?.workingBusinessDays ?? [])[currentDayIndex + 1]);
        }
      }
    }
    notifyListeners();
  }*/

  /*getNextDayOpeningHour(BusinessWorkingHours businessHoursData) {
    var currentDayIndex = (otherDataResponse?.workingBusinessDays ?? []).indexWhere((element) => element.id == businessHoursData.id);
    //Log.debug("currentDayIndex: $currentDayIndex");
    if (businessHoursData.isOpenDay == 1 && (businessHoursData.openUtcTime ?? "").isNotEmpty) {
      var currentTime = DateTime.now();
      var currentBusinessLocalTime = DateTime.parse(businessHoursData.openUtcTime ?? "").toLocal();
      var difference = (currentBusinessLocalTime).difference(currentTime);
      //Log.debug("IsTodayDataDifference: $difference");
      if (!difference.isNegative) {
        closedTime = "closed - opens ${getConvertTime(businessHoursData.openUtcTime ?? "", format: "hh:mm a")} (today)";
      } else {
        nextDateHours(currentDayIndex);
      }
    } else {
      nextDateHours(currentDayIndex);
    }
    notifyListeners();
  }

  void nextDateHours(int currentDayIndex) {
    var newData = (otherDataResponse?.workingBusinessDays ?? [])[currentDayIndex == 6 ? 0 : currentDayIndex + 1];
    if (newData.isOpenDay == 1 && (newData.openUtcTime ?? "").isNotEmpty) {
      //Log.debug("LastFromUtcNotEmpty");
      closedTime = "closed - opens ${getConvertTime(newData.openUtcTime ?? "", format: "hh:mm a")} (${getDayNameFromId(newData)})";
    } else {
      closedTime = "closed";
    }
  }*/

  String getWorkingStatus(BusinessWorkingHours businessHoursData) {
    if (otherDataResponse?.isTempClose == 1) {
      return "temporary closed";
    } else if (otherDataArguments.isBusiness &&
        (otherDataResponse?.workingBusinessDays ?? []).isNotEmpty &&
        businessHoursData != null) {
      /// Open for today or closed
      if ((businessHoursData.openUtcTime ?? "").isNotEmpty) {
        if (isValidTimeRange(businessHoursData.openUtcTime ?? "",
                businessHoursData.closeUtcTime ?? "") &&
            businessHoursData.isOpenDay == 1) {
          return "open - closes ${getConvertTime(businessHoursData.closeUtcTime ?? "", format: "hh:mm a").toLowerCase()}";
        } else {
          return getNextDayOpeningHour(businessHoursData);
        }
      }

      /// AlwaysOpen
      else if (businessHoursData.isAlwaysOpen == 1) {
        return "open 24 hours";
      }

      /// Closed
      else if (businessHoursData.isAlwaysOpen == 0) {
        return "closed";
      }
    }
    return "";
  }

  String getNextDayOpeningHour(BusinessWorkingHours businessHoursData) {
    var currentDayIndex = (otherDataResponse?.workingBusinessDays ?? [])
        .indexWhere((element) => element.id == businessHoursData.id);
    //Log.debug("currentDayIndex: $currentDayIndex");
    if (businessHoursData.isOpenDay == 1 &&
        (businessHoursData.openUtcTime ?? "").isNotEmpty) {
      var currentTime = DateTime.now();
      var currentBusinessLocalTime =
          DateTime.parse(businessHoursData.openUtcTime ?? "").toLocal();
      var difference = (currentBusinessLocalTime).difference(currentTime);
      //Log.debug("IsTodayDataDifference: $difference");
      if (!difference.isNegative) {
        return "closed - opens ${getConvertTime(businessHoursData.openUtcTime ?? "", format: "hh:mm a")} (today)";
      } else {
        return nextDateHours(currentDayIndex);
      }
    } else {
      return nextDateHours(currentDayIndex);
    }
  }

  String nextDateHours(int currentDayIndex) {
    var newData = (otherDataResponse?.workingBusinessDays ??
        [])[currentDayIndex == 6 ? 0 : currentDayIndex + 1];
    if (newData.isOpenDay == 1 && (newData.openUtcTime ?? "").isNotEmpty) {
      //Log.debug("LastFromUtcNotEmpty");
      return "closed - opens ${getConvertTime(newData.openUtcTime ?? "", format: "hh:mm a")} (${getDayNameFromId(newData)})";
    } else {
      return "closed";
    }
  }

  void joinGrpChat(String eventId) {
    // handleLoader(true);
    joinGroupConversation(
        eventId: eventId,
        onSuccess: (inboxData) {
          /*handleLoader(false);
      Navigator.of(context).pushNamed(GroupChatView.routeName, arguments: inboxData);*/
        });
  }

  Future<void> readNotification(String notificationId) async {
    processData<dynamic>(
      _userRepository.readNotification(id: notificationId),
      onSuccess: (response) async {
        eventBus.fire("notificationCountUpdating");
      },
    );
  }
}
