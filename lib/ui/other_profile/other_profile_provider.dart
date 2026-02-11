part of 'other_profile_view.dart';

class OtherProfileProvider extends BaseProvider {
  // String userId;
  OtherDataArguments otherDataArguments;
  double latitude = 0;
  double longitude = 0;
  String? businessAddressId;
  List<LocationUserData> nearestPeopleList = [];
  List<SubjectListData> filterSubjectListData = [];
  List<BusinessSubjectCategoryData> businesssubjectcategoryListData = [];
  List<Members> membersList = [];
  GroupMembers? groupData;
  bool isMyGroup = false;
  bool isAddressSelected = false;
  int selectedIndex = 0;

  OtherBusinessDataResponse? otherBusinessDataResponse;

  // List<UserSuggestionModel> linkUserList = [];

  /*OtherUserDataResponse? otherUserDataResponse;
  OtherBusinessDataResponse? otherBusinessDataResponse;*/
  OtherDataResponse? otherDataResponse;
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final ChatRepository _chatRepository = Singletons.I<ChatRepository>();

  String selectedMessageSubject = "";
  var locationPermission = false;

  OtherProfileProvider(super.context, {required this.otherDataArguments}) {
    //Log.debug("otherDataArguments ::${otherDataArguments.groupData?.sId}");
    getBusinesssubjectcategorylist();
    if (otherDataArguments.groupData == null) {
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
      isMyGroup = index != -1;
      notifyListeners();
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

  getOtherUserProfile() {
    //Log.debug("Address Id Are ::- ${otherDataArguments.businessAddressId} and ${otherDataArguments.isBusiness}");
    if (otherDataArguments.isBusiness) {
      //Log.debug("GetBusinessAddressId: ${otherDataArguments.businessAddressId}");
      processData<OtherBusinessDataResponse>(
        _authRepository.getOtherBusinessProfile(
          otherDataArguments.userId,
          otherDataArguments.businessAddressId,
        ),
        onSuccess: (businessData) {
          //Log.debug("BusinessData: ${businessData.toJson()}");
          otherBusinessDataResponse = businessData;
          otherDataResponse = OtherDataResponse(
            userId: businessData.id,
            ownerId: businessData.userId,
            // name: businessData.address?.businessName ??
            //     otherDataArguments.locationBusinessData?.fullName ??
            //     otherDataArguments.locationBusinessData?.name,
            name: businessData.address?.businessName ?? businessData.name,
            profilePic: businessData.image,
            bio: businessData.bio,
            trust: 0,
            linkedUserCount: businessData.linkedUserCount,
            friendStatus: businessData.friendStatus,
            postCount: 0,
            eventsCount: 0,
            contact: businessData.contact,
            location: LocationData(
                type: businessData.address?.location?.type ?? "",
                coordinates: businessData.address?.location?.coordinates ?? []),
            userStatus: businessData.businessStatus,
            // address: otherDataArguments.locationBusinessData?.address,
            address: businessData.address?.physicalAddress,
            permissionData: businessData.permissions,
            businessId: businessData.address?.businessId,
            docsUploadStatus: businessData.docsUploadStatus,
          );

          getBusinessEmployee();

          notifyListeners();
        },
      );
    } else {
      processData<OtherUserDataResponse>(
        _authRepository.getOtherUserProfile(otherDataArguments.userId),
        onSuccess: (data) {
          // otherUserDataResponse = data;

          otherDataResponse = OtherDataResponse(
              userId: data.userId!,
              name: data.fullName ?? data.name,
              profilePic: data.profilePic,
              bio: data.bio,
              trust: data.trust,
              linkedUserCount: data.linkedUserCount + data.linkedBusinessCount,
              userStatus: data.userStatus,
              friendStatus: data.friendStatus,
              postCount: data.postCount,
              eventsCount: data.eventsCount,
              contact: data.contact,
              address: data.address,
              employee: data.employee,
              location: data.location,
              permissionData: PermissionData(
                acceptMessage: data.chatPermission,
                location: data.locationPermission,
                visibility: data.visibility,
              ));
          notifyListeners();
        },
      );
    }
  }

  void getBusinessEmployee() {
    processData<List<BusinessAddress>>(
        _authRepository.getAllBusinessAddresses(id: otherDataArguments.userId),
        onSuccess: (data) {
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
      lat: latitude,
      long: longitude,
      range: 100,
      skipId: otherDataArguments.userId,
      search: "",
    );
    processData<List<LocationUserData>>(
      _authRepository.getUserListFromLocation(locationData),
      showLoading: false,
      onSuccess: (data) {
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
                businessOwnerId: otherDataResponse?.ownerId ?? ""));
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
      String selectedMessageSubject = ""]) async {
    if (pref.isLogin) {
      if (otherDataArguments.isBusiness || employee == 1) {
        /*var hasConversation =
            await database.getBusinessConversation(pref.userData?.id, otherDataArguments.userId, ConvType.business.index + 1).getSingleOrNull();

        if (hasConversation == null) {
          socket.emitWithAck("createBusinessConversation",
              data: {"to": otherDataArguments.userId, "from": pref.userData?.id, "type": ConvType.business.index + 1}, handler: (data) async {
            print("MainProvider.createConversation: $data");

            data["senderId"] = pref.userData?.id;
            data["business"] = Business.fromJson(data["business"]);
            data["user"] = ChatUser.fromJson(data["user"]);
            if (data["employee"] != null) {
              // data["employee"] = ChatUser.fromJson(data["employee"]);
              data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
            }

            if (data["members"] != null) {
              data["members"] = (data["members"] as List).map((e) => ChatUser.fromJson(e)).toList();
            }
            if (data["admins"] != null) {
              data["admins"] = (data["admins"] as List).map((e) => ChatUser.fromJson(e)).toList();
            }

            if (data["createdDate"] == 0) {
              data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
            }

            if (data["updatedDate"] == 0) {
              data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
            }
            Conversation conversation = Conversation.fromJson(data);
            await database.insertConversation(conversation);
            socket.join([conversation.receiverId ?? ""]);

            var inbox = await database.getBusinessInboxData(pref.userData!.id!, otherDataArguments.userId);

            Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);
          });
        } else {
          var inbox = await database.getBusinessInboxData(pref.userData!.id!, otherDataArguments.userId);

          Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);
        }*/
        var hasConversation = employee == 1
            ? await database
                .getEmployeeBusinessConversation(
                    pref.userData?.id, userId, convType, employeeId, '')
                .getSingleOrNull()
            : await database
                .getBusinessConversation(pref.userData?.id, userId, convType)
                .getSingleOrNull();

        if (hasConversation == null) {
          createBusinessChat(
              userId: userId,
              convType: convType,
              employee: employee,
              employeeId: employeeId,
              selectedMessageSubject: selectedMessageSubject);
        } else {
          var inbox = await database.getBusinessInboxData(
              pref.userData!.id!, userId, selectedMessageSubject);
          inbox = inbox?.copyWith(message: selectedMessageSubject);
          //  Log.success("INBOX DETAILS____ ${inbox?.toJson()}");
          if (!(inbox?.active ?? false)) {
            createBusinessChat(
                userId: userId,
                convType: convType,
                employee: employee,
                employeeId: employeeId,
                selectedMessageSubject: selectedMessageSubject);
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
            //  print("MainProvider._handleOnMessage: $data");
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

  void userLink() {
    if (pref.isLogin) {
      if ((otherDataResponse!.friendStatus == 0 ||
              otherDataResponse!.friendStatus == 4) &&
          otherDataResponse?.userId != pref.userData?.id) {
        if (otherDataArguments.isBusiness) {
          processData(
            _linkListRepository.linkedBusiness(
                businessId: otherDataArguments.userId),
            onSuccess: (data) {
              otherDataResponse!.friendStatus = 3;
              eventBus.fire(
                  AppConstants.friendStatusChanged, otherDataArguments.userId);
              notifyListeners();
            },
          );
        } else {
          processData(
            _linkListRepository.linkedUser(userId: otherDataArguments.userId),
            onSuccess: (data) {
              otherDataResponse!.friendStatus = 1;
              eventBus.fire(
                  AppConstants.friendStatusChanged, otherDataArguments.userId);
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

  void viewPost() {
    if (pref.isLogin) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
      );
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void viewEvents() {
    if (pref.isLogin) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
      );
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void onTapMap() {
    if (!(Singletons.I.pref.userData?.permissions?.location.notShared ??
        false)) {
      var tempAddressList = List<BusinessAddress>.from(addressList);
      var data = tempAddressList
          .firstWhere((element) => element.id == businessAddressId);
      tempAddressList.remove(data);
      tempAddressList.insert(0, data);
      Navigator.of(context).pushNamed(AllBusinessLocationMapView.routeName,
          arguments:
              AllBusinessMapArgument(businessAddressList: tempAddressList));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
    }
  }

  void onChatButtonTap() {
    if (otherDataArguments.isBusiness) {
      showBusinessSubjectDialog();
    } else if (!(otherDataResponse?.employee?.businessId ?? "").isNullOrEmpty &&
        isValidTimeRange(otherDataResponse?.employee?.workHour?.startTime ?? "",
            otherDataResponse?.employee?.workHour?.endTime ?? "") &&
        isTodayAvailable(otherDataResponse?.employee?.workDays ?? []) &&
        calculateDistance(
              latitude,
              longitude,
              otherDataResponse?.location?.coordinates.last,
              otherDataResponse?.location?.coordinates.first,
            ) <=
            1) {
      showEmployeeSubjectDialog();
    } else {
      onChatTap();
    }
  }

  void showBusinessSubjectDialog() {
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
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            // onChatTap();
                            selectedMessageSubject =
                                filterSubjectListData[index].name.toString();
                            onChatTap(
                                otherDataResponse?.userId ?? "",
                                ConvType.business.index + 1,
                                1,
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
                      itemCount: businesssubjectcategoryListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            //onChatTap();
                            selectedMessageSubject =
                                businesssubjectcategoryListData[index]
                                    .name
                                    .toString();
                            onChatTap(
                                otherDataResponse?.employee?.businessId ?? "",
                                ConvType.business.index + 1,
                                1,
                                otherDataResponse?.userId ?? "",
                                businesssubjectcategoryListData[index]
                                    .name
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
                              businesssubjectcategoryListData[index]
                                  .name
                                  .toString(),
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
                      //  selectedMessageSubject = "personal message";
                      Navigator.of(context).pop();
                      onChatTap();
                      //  onChatTap(userId, ConvType.business.index + 1, 1, employeeId);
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
    print(
        "GetConversation555555555555555555555555555555555555555555555555555: ${hasConversation1.get()}");
    var conversationData = await hasConversation1.get();
    inspect("conversationData: ${conversationData}");

    // if (hasConversation == null) {
    if (conversationData.isEmpty) {
      print("dataaaaaaaaaaaa: ");

      socket.emitWithAck("createGroupConversation", data: {
        "userId": pref.userData?.id,
        "groupId": groupData?.sId,
      }, handler: (data) async {
        // inspect(data);
        //Log.debug("MainProvider.createGroupConversation: $data");

        // inspect(data);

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
        // inbox = inbox?.copyWith(message: selectedMessageSubject);
        print("INBOX DETAILS ${inbox?.toJson()}");
        Navigator.of(context)
            .pushNamed(GroupChatView.routeName, arguments: inbox);
      });
    } else {
      print("dataaaaaaaaaaaaaaaaaaaaaaelseeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
      var inbox = await database.getGroupInboxData(
          pref.userData!.id!, groupData?.sId ?? "");
      print("inboxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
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
          source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0,
              pref.geoTag?.location?.coordinates.first ?? 0),
          destination: LatLng(
              otherDataResponse?.location?.coordinates.last ?? 0,
              otherDataResponse?.location?.coordinates.first ?? 0),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
    }
  }

  void openReportIssue() {
    //TODO : Confirm this Id

    //Log.debug("otherDataArguments.businessId :${otherDataArguments.businessId}");
    //Log.debug("otherDataArguments.groupId :${otherDataArguments.groupData?.sId}");
    //Log.debug("otherDataArguments.userId :${otherDataArguments.userId}");

    if (otherDataArguments.isBusiness) {
      Navigator.of(context).pushNamed(ReportIssueView.routeName,
          arguments: ReportTypeArgsModel(
              reportToTypeId: ReportToType.business.index,
              reportId: otherDataArguments.businessId));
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

  void openProfileImage(String image) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void createBusinessChat({
    required String userId,
    required int convType,
    required int employee,
    required String employeeId,
    required String selectedMessageSubject,
  }) {
    socket.emitWithAck("createBusinessConversation", data: {
      "to": userId,
      "from": pref.userData?.id,
      "type": convType,
      "employee": employee,
      "employeeId": employeeId,
      "selectedMessageSubject": selectedMessageSubject,
    }, handler: (data) async {
      //Log.debug("MainProvider.createConversation: $data");

      data["senderId"] = pref.userData?.id;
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
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.receiverId ?? ""]);

      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, userId, data["chatCategory"]);
      inbox = inbox?.copyWith(message: selectedMessageSubject);

      Navigator.of(context)
          .pushNamed(BusinessChatView.routeName, arguments: inbox);
    });
  }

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
    processData<OtherBusinessDataResponse>(
      _authRepository.getOtherBusinessProfile(
        otherDataArguments.userId,
        addressList[index].id ?? "",
      ),
      onSuccess: (businessData) {
        //Log.debug("BusinessData: ${businessData.toJson()}");
        // otherBusinessDataResponse = data;
        businessAddressId = businessData.address!.id;
        //Log.debug("Id are ::- $businessAddressId");
        otherDataResponse = OtherDataResponse(
            userId: businessData.id,
            ownerId: businessData.userId,
            name: businessData.address?.businessName ??
                otherDataArguments.locationBusinessData?.fullName ??
                otherDataArguments.locationBusinessData?.name,
            profilePic: businessData.image,
            bio: businessData.bio,
            trust: 0,
            linkedUserCount: businessData.linkedUserCount,
            friendStatus: businessData.friendStatus,
            postCount: 0,
            eventsCount: 0,
            contact: businessData.contact,
            location: LocationData(
                type: businessData.address?.location?.type ?? "",
                coordinates: businessData.address?.location?.coordinates ?? []),
            userStatus: businessData.businessStatus,
            // address: otherDataArguments.locationBusinessData?.address,
            address: businessData.address?.physicalAddress,
            permissionData: businessData.permissions);
        notifyListeners();
      },
    );
  }
}

class TrustLevelCorrectionModel {
  String profileImage;
  String userName;

  TrustLevelCorrectionModel({
    required this.profileImage,
    required this.userName,
  });
}

class OtherDataArguments {
  final String userId;
  final bool isBusiness;
  final bool isGoogle;
  final bool isEmployee;
  final bool isValidTime;
  final String? groupId;
  final LocationBothData? locationBusinessData;
  final GroupMembers? groupData;
  final String businessAddressId;
  final String businessId;
  final NotificationData? notificationData;

  const OtherDataArguments({
    required this.userId,
    this.isBusiness = false,
    this.isGoogle = false,
    this.isEmployee = false,
    this.isValidTime = false,
    this.groupId,
    this.locationBusinessData,
    this.notificationData,
    this.groupData,
    this.businessAddressId = "",
    this.businessId = "",
  });

  @override
  String toString() {
    return 'OtherDataArguments{userId: $userId, isBusiness: $isBusiness, isGoogle: $isGoogle, isEmployee: $isEmployee, isValidTime: $isValidTime, groupId: $groupId, locationBusinessData: $locationBusinessData, groupData: $groupData, businessAddressId: $businessAddressId, businessId: $businessId, notificationData: $notificationData}';
  }
}
