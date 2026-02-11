// ignore_for_file: use_build_context_synchronously

part of 'feed_view.dart';

class FeedProvider extends BaseProvider {
  List<TrustRating> ratingList = [
    TrustRating(id: 1),
    TrustRating(id: 2),
    TrustRating(id: 3),
    TrustRating(id: 4),
    TrustRating(id: 5),
  ];

  // List<VisibilityData> visibilityList = [];
  bool isFilterApply = false;
  bool isCustomDistance = false;
  bool publicSwitch = true;
  bool withoutLocation = true;
  bool withLocation = true;
  bool privateSwitch = false;
  bool linkListCheckBox = false;
  bool followListCheckBox = false;
  bool isFromProfile = true;
  double filterDistance = 6500;
  int privateList = 1;
  String trustLevel = "";
  String visibilityData = "";
  int notificationCount = 0;
  final List<StreamSubscription> listStreamSubscription = [];
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();

  String viewPostId = "";

  FeedProvider(BuildContext context,
      {String? postId, required this.isFromProfile})
      : super(context) {
    Timer.run(() {
      listStreamSubscription.addAll([
        eventBus.listen(_onBusEvent),
      ]);
    });

    viewPostId = postId ?? "";
    scrollController = ScrollController()..addListener(scrollListener);
  }

  @override
  void onCreate() {
    _getUserLocation();
    if (!viewPostId.isNullOrEmpty) {
      _userPostView();
    } else {
      if (pref.isBusinessSelect) {
        feedLimitation = pref.limitationData?.businessFeed;
      } else {
        feedLimitation = pref.limitationData?.personalFeed;
      }
      _getUserLocation();
    }
    unReadNotificationCount();
    super.onCreate();
  }

  TabController? tabController;
  bool like = false;
  final GlobalKey menuKey = GlobalKey();
  List<SocialsData> postList = [];

  List<LikeUserData> likeUserData = [];
  LatLng? currentLatLng;
  String? selectedRange;
  int visibility = 0;
  String userCurrentAddress = "";

  bool isPostNoFound = false;
  bool videoPostPlay = false;
  bool isSearchEnable = false;

  TextEditingController postTitleController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  late ScrollController scrollController;
  String lastId = "";
  bool isReachEnd = false;
  bool isRandomStart = false;
  bool isRandomLoading = false;
  bool isPostLoading = false;
  int pageNumber = 0;

  var refreshKey = GlobalKey<RefreshIndicatorState>();
  List<MediaClass> media = [];
  FeedLimitation? feedLimitation;

  // TextEditingController reportController = TextEditingController();

  void _getUserLocation() async {
    if (pref.postFilterData?.isOpenFromCategory ?? false) {
      // Log.debug("CallFromFilterPosts: ${pref.postFilterData?.toJson()}");
      trustLevel = pref.postFilterData?.trustLevel ?? "";
      filterDistance = pref.postFilterData?.filterDistance ?? 3;
      isFilterApply = trustLevel.isNotEmpty;
      searchController.text = pref.postFilterData?.searchText ?? "";
      isSearchEnable = (pref.postFilterData?.searchText ?? "").isNotEmpty;
      isCustomDistance = pref.postFilterData?.isCustomDistance ?? false;
      ratingList =
          List<TrustRating>.from(pref.postFilterData?.ratingList ?? []);
      pref.postFilterData =
          pref.postFilterData?.copyWith(isOpenFromCategory: false);

      getPostList(lastId: lastId, applyFilter: trustLevel.isNotEmpty);
    } else {
      pref.postFilterData = PostFilterData();
    }

    // var position = await GeolocatorPlatform.instance.getCurrentPosition(
    //     locationSettings:
    //         const LocationSettings(accuracy: LocationAccuracy.high));
    currentLatLng = LatLng(lat, long);
    if (currentLatLng == null) return;
    List<geo.Placemark> placeMarksAddress = await geo.placemarkFromCoordinates(
        currentLatLng!.latitude, currentLatLng!.longitude);
    if (placeMarksAddress.isNullOrEmpty) {
      return;
    }
    userCurrentAddress =
        "${placeMarksAddress.first.locality}, ${placeMarksAddress.first.administrativeArea}, ${placeMarksAddress.first.isoCountryCode}";

    if (!(pref.postFilterData?.isOpenFromCategory ?? false)) {
      await getPostList(lastId: lastId, applyFilter: trustLevel.isNotEmpty);
    }

    // await getPostList(lastId: lastId,applyFilter: trustLevel.isNotEmpty);
  }

  Future<void> _onBusEvent(BusEvent event) async {
    // Log.success("_onBusEvent Profile :${event.tag}");

    switch (event.tag) {
      case "notificationCountUpdating":
        unReadNotificationCount();
        break;
      case AppConstants.followUnfollowUser:
        var updateData = event.data;
        // Log.debug("GetUpdateData: $updateData");
        var followerId = updateData["userId"];
        if (updateData["isBusiness"] == true) {
          var index = postList
              .indexWhere((element) => element.businessId == followerId);
          if (index != -1) {
            updateView(followerId, index);
          }
        } else {
          var index =
              postList.indexWhere((element) => element.userId == followerId);
          if (index != -1) {
            updateView(followerId, index);
          }
        }
        break;
    }
  }

  void applyFilter({required Map<String, dynamic> data}) {
    selectedRange = data['km'];
    visibility = data['visibility'];
    isReachEnd = false;
    getPostList(lastId: "", applyFilter: true);
    notifyListeners();
  }

  void openProfile() {
    if (isFromProfile) {
      Navigator.of(context).pop();
      return;
    }
    if (pref.isLogin) {
      // pref.isBusinessSelect = false;
      Navigator.of(context).pushNamed(ProfileView.routeName).then((value) {
        notifyListeners();
      });
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  List<PopupMenuData> postListMenu = [
    /*  PopupMenuData(
      id: 1,
      name: S.current.create,
    ),*/
    PopupMenuData(
      id: 2,
      name: S.current.post,
    ),
    PopupMenuData(
      id: 3,
      name: S.current.liveStream,
    ),
    /*  PopupMenuData(
      id: 4,
      name: S.current.myPost,
    ),*/
  ];

  selectAttachment(
      {required int id, required String postId, required int index}) async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify = false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          switch (id) {
            case 1:
              await onTapReportDialog(postId: postId);
              break;
            case 2:
              SocialsData data =
                  postList.firstWhere((element) => element.id == postId);

              // /  Log.debug("data :::${jsonEncode(data)}");

              var result = await Navigator.pushNamed(
                  context, CreatePost.routeName,
                  arguments: data);
              //   Log.success("result :$result");
              if (result == 1) {
                scrollController.jumpTo(0);
                getPostList(lastId: "");
              }
              break;
            case 3:
              showDialog(
                context: context,
                builder: (ctx) => AppDialog(
                  title: S.of(context).deletePost,
                  subTitle: "are you sure want to delete post?",
                  positiveButton: AppDialogButton(
                      label: S.of(context).cancel,
                      onPressed: () {
                        Navigator.pop(context);
                      }),
                  negativeButton: AppDialogButton(
                    label: S.of(context).delete,
                    onPressed: () {
                      context.navigator.pop();
                      deletePost(postId: postId);
                    },
                  ),
                ),
              );
              break;
          }
        }
      } else {
        switch (id) {
          case 1:
            await onTapReportDialog(postId: postId);
            break;
          case 2:
            SocialsData data =
                postList.firstWhere((element) => element.id == postId);

            // /  Log.debug("data :::${jsonEncode(data)}");

            var result = await Navigator.pushNamed(
                context, CreatePost.routeName,
                arguments: data);
            //   Log.success("result :$result");
            if (result == 1) {
              scrollController.jumpTo(0);
              getPostList(lastId: "");
            }
            break;
          case 3:
            showDialog(
              context: context,
              builder: (ctx) => AppDialog(
                title: S.of(context).deletePost,
                subTitle: "are you sure want to delete post?",
                positiveButton: AppDialogButton(
                    label: S.of(context).cancel,
                    onPressed: () {
                      Navigator.pop(context);
                    }),
                negativeButton: AppDialogButton(
                  label: S.of(context).delete,
                  onPressed: () {
                    context.navigator.pop();
                    deletePost(postId: postId);
                  },
                ),
              ),
            );
            break;
        }
      }
    }
  }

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

  void showSuccessMessage(BuildContext context, String message) {
    commonSnackBar(message);
  }

// MOBILEAUTH2@yopmail.com
// Test123

  void createPost(int id) async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          switch (id) {
            case 2:
              var result =
                  await Navigator.of(context).pushNamed(CreatePost.routeName);
              // Log.debug("result :${jsonEncode(result)}");
              if (result == 1) {
                scrollController.jumpTo(0);
                getPostList(lastId: "");
              }
              break;
            case 4:
              Navigator.of(context).pushNamed(MyPostView.routeName);
          }
        }
      } else {
        switch (id) {
          case 2:
            var result =
                await Navigator.of(context).pushNamed(CreatePost.routeName);
            // Log.debug("result :${jsonEncode(result)}");
            if (result == 1) {
              scrollController.jumpTo(0);
              getPostList(lastId: "");
            }
            break;
          case 4:
            Navigator.of(context).pushNamed(MyPostView.routeName);
        }
      }
    }
  }

  void init(TickerProvider vsync) {
    tabController = TabController(length: 2, vsync: vsync);
  }

  onTapReportDialog({required String postId}) {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          Navigator.of(context).pushNamed(ReportIssueView.routeName,
              arguments: ReportTypeArgsModel(
                  reportToTypeId: ReportToType.post.index, reportId: postId));
        }
      } else {
        Navigator.of(context).pushNamed(ReportIssueView.routeName,
            arguments: ReportTypeArgsModel(
                reportToTypeId: ReportToType.post.index, reportId: postId));
      }
    }
  }

  List<String> streamData = [
    "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSD8r54g86MEGRzywLkkTTu8CVFuhz3XdIGGA&usqp=CAU",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQs0UBh6SYtyIhCLI6SFzPKkPZzpgycQDGdgA&usqp=CAU",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLHvzyqlpe7Aw_qH5ZR5fvjErwjzNuqIlc6A&usqp=CAU",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBwgu1A5zgPSvfE83nurkuzNEoXs9DMNr8Ww&usqp=CAU",
  ];

  Future<void> likeDislike(int index) async {
    Map<String, dynamic> map = {};
    map["postId"] = postList[index].id;

    if (postList[index].isLike == 1 && postList[index].totalLikes! > 0) {
      postList[index] = postList[index]
          .copyWith(totalLikes: (postList[index].totalLikes!) - 1, isLike: 0);
    } else {
      postList[index] = postList[index]
          .copyWith(totalLikes: (postList[index].totalLikes!) + 1, isLike: 1);
    }
    notifyListeners();
    await processData<dynamic>(
      _socialsRepository.likePost(data: map),
      onSuccess: (response) {},
      showLoading: false,
      onFailure: (exception) {
        if (postList[index].isLike == 1 && postList[index].totalLikes! > 0) {
          postList[index] = postList[index].copyWith(
              totalLikes: (postList[index].totalLikes!) - 1, isLike: 0);
        } else {
          postList[index] = postList[index].copyWith(
              totalLikes: (postList[index].totalLikes!) + 1, isLike: 1);
        }
        notifyListeners();
      },
    );
  }

  Future<void> viewPost(int index) async {
    if (index < 0 || index >= postList.length) {
      return;
    }
    Map<String, dynamic> map = {};
    map["postId"] = postList[index].id ?? 0;
    await processData<dynamic>(
      _socialsRepository.viewPost(data: map),
      onSuccess: (response) {},
      showLoading: false,
      onFailure: (exception) {},
    );
  }

  Future<void> comment(int index,
      {SocialsData? postData, bool? isRepost}) async {
    var result = await Navigator.of(context).pushNamed(CommentView.routeName,
        arguments: CommentViewArgument(
          isRepost: isRepost,
          postData: postData,
        )) as int?;
    // Log.debug("RESULT :$result");
    if (result != null) {
      postList[index] = postList[index].copyWith(totalComments: result);
      notifyListeners();
    }
  }

  void moveLive() {
    Navigator.of(context).pushNamed(LiveView.routeName);
  }

  Future<void> getPostList(
      {required String lastId,
      bool showLoader = true,
      bool applyFilter = false,
      bool isRefreshShow = true}) async {
    if (lastId.isEmpty) {
      isRandomStart = false;
      pageNumber = 0;
    }
    var map = getPostListMap(applyFilter: applyFilter);

    isPostLoading = true;
    isPostNoFound = false;
    notifyListeners();
    await processData<List<SocialsData>>(_socialsRepository.postList(data: map),
        onSuccess: (data) {
      isPostLoading = false;
      if (!isRefreshShow) {
        scrollController.animateTo(
          0, //scroll offset to go
          duration: const Duration(milliseconds: 50), //duration of scroll
          curve: Curves.fastOutSlowIn,
        );
      }
      if (lastId.isEmpty) {
        if (data.isEmpty) {
          isPostNoFound = true;
        }
        postList.clear();
      } else {
        var index = postList.indexWhere((element) => element.id == lastId);
        if (index != -1) {
          postList[index] = postList[index].copyWith(isLoading: false);
        }
      }
      print(data.length);
      print("Without Filter-----------------------------------------");
      var response = getFilterPostList(data);
      print(response.length);
      print("with Filter---------------------------------------------------");

      if (response.isNotEmpty) {
        postList.addAll(response);
        postData = postList;
      } else {
        isRandomStart = true;
        isPostNoFound = false;
        getRandomPost(
            lastId: lastId, showLoader: showLoader, applyFilter: applyFilter);
      }
      notifyListeners();
    }, showLoading: showLoader);
  }

  List<SocialsData> getFilterPostList(List<SocialsData> data) {
    return List<SocialsData>.from(data
        .where((element) =>
            (element.userName ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.title ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.description ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.physicalAddress ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.businessName ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.repost?.title ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()) ||
            (element.repost?.fullName ?? "")
                .toLowerCase()
                .contains(searchController.text.trim().toLowerCase()))
        .toList());
  }

  Map<String, dynamic> getPostListMap({required applyFilter}) {
    Map<String, dynamic> map = {};
    map["lat"] = pref.globalSearchLocation?.latitude ?? currentLatLng?.latitude;
    map["long"] =
        pref.globalSearchLocation?.longitude ?? currentLatLng?.longitude;
    //map["type"] = 1;
    /*map["minRange"] = "0";
    map["maxRange"] = filterDistance;*/
    if (!isRandomStart) {
      map["lastId"] = lastId;
    } else {
      map["pageNumber"] = pageNumber + 1;
    }

    if (searchController.text.trim().isNotEmpty) {
      map["search"] = searchController.text.trim();
    }

    if (applyFilter || isFilterApply) {
      map["minRange"] = "0";
      map["maxRange"] = filterDistance;
      map["visibility"] = visibilityData;
      map["trustLevel"] = trustLevel;
      if (!withoutLocation || !withLocation) {
        map["type"] = withLocation ? 1 : 2;
      }
    }
    return map;
  }

  getRandomPost(
      {required String lastId,
      required bool showLoader,
      bool applyFilter = false}) async {
    var map = getPostListMap(applyFilter: applyFilter);
    isRandomLoading = true;

    await processData<List<SocialsData>>(_socialsRepository.postList(data: map),
        onSuccess: (data) {
      //  _socialsRepository.randomPostList(data: map), onSuccess: (data) {
      isRandomLoading = false;
      // Log.debug("GetRandomPostList: ${data.length}");
      if (lastId.isNotEmpty) {
        var index = postList.indexWhere((element) => element.id == lastId);
        if (index != -1) {
          postList[index] = postList[index].copyWith(isLoading: false);
        }
      }
      var response = getFilterPostList(data);
      pageNumber = pageNumber + 1;
      postList.addAll(response);
      if (response.length < 10 && response.isNotEmpty) {
        isReachEnd = true;
        postList.add(SocialsData(isLast: true));
      } else if (response.isEmpty && postList.isEmpty) {
        isPostNoFound = true;
      }
      notifyListeners();
    }, showLoading: showLoader);
  }

  Future<void> postReport({required String postId}) async {
    Map<String, dynamic> map = {};
    map["postId"] = postId;
    // map["reason"] = reportController.text.trim();

    await processData<dynamic>(_socialsRepository.postReport(data: map),
        onSuccess: (response) {
      // reportController.clear();
      Navigator.pop(context, true);
    });
  }

  Future<void> deletePost({required String postId}) async {
    await processData<dynamic>(
        _socialsRepository.deletePost(
          postId: postId,
        ), onSuccess: (response) {
      postList.removeWhere((element) => element.id == postId);
      notifyListeners();
    });
  }

  Future<void> scrollListener() async {
    if ((scrollController.position.pixels ==
        scrollController.position.maxScrollExtent)) {
      // Log.debug("GetLastPositionFromScroll: ${scrollController.position.pixels} == ${scrollController.position.maxScrollExtent}");
      /*if (isReachEnd) return;
      lastId = postList.last.id ?? '';
      getPostList(lastId: lastId, showLoader: false);*/

      if (!isReachEnd) {
        lastId = postList.last.id ?? '';
        var index = postList.indexWhere((element) => element.id == lastId);
        if (index != -1) {
          postList[index] = postList[index].copyWith(isLoading: true);
          notifyListeners();
        }

        if (isRandomStart) {
          if (!isRandomLoading) {
            // Log.debug("IsCallRandomPostListFromScroll");
            getRandomPost(lastId: lastId, showLoader: false);
          }
        } else {
          if (!isPostLoading) {
            getPostList(lastId: lastId, showLoader: false);
          }
        }
      }
    }
    //notifyListeners();
  }

  Future<void> onRefresh(
      {bool showLoader = true, bool isRefreshShow = true}) async {
    if (isRefreshShow) {
      refreshKey.currentState?.show(atTop: false);
    }
    pageNumber = 0;
    isReachEnd = false;
    isRandomStart = false;
    isRandomLoading = false;
    lastId = "";

    var index = postList.indexWhere((element) => element.isLast);
    if (index != -1) {
      postList.removeAt(index);
    }
    return await getPostList(
        lastId: "", showLoader: showLoader, isRefreshShow: isRefreshShow);
  }

  void sharePost(int index) {
    Share.share(
        '${postList[index].businessName ?? postList[index].userName} has shared something from beɘmz\nhttps://api.beemxyz.com/socials/${postList[index].id}',
        subject: S.of(context).appName);
  }

  /*handleVideo(int currentIndex) {
    var playingIndex = postList.indexWhere((p1) => p1.isVideoPlay);

    if (playingIndex != -1) postList[currentIndex].copyWith(isVideoPlay: false);
    postList[currentIndex] = postList[currentIndex].copyWith(isVideoPlay: true);
    notifyListeners();
  }*/

  _userPostView() async {
    await processData<List<SocialsData>>(
      _socialsRepository.userPost(postId: viewPostId),
      onSuccess: (response) {
        postList.addAll(response);
        notifyListeners();
      },
    );
  }

  void repost(int index) {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          TextEditingController descriptionController = TextEditingController();
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(S.of(context).repost,
                          style: context.theme.dialogTheme.titleTextStyle,
                          textAlign: TextAlign.center),
                      /*const Gap(12),
                Text(
                  "are you sure want to repost ${postList[index].title ?? ""}",
                  style: context.theme.dialogTheme.contentTextStyle,
                  textAlign: TextAlign.center,
                ),*/
                      const Gap(12),
                      TextFormField(
                        controller: descriptionController,
                        minLines: 1,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: S.of(context).shareYourThoughtsOnThisPost,
                          helperStyle: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                        ),
                      ),
                      const Gap(20),
                      Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: AppColor.lightCard,
                              ).copyWith(shape: MaterialStateProperty
                                  .resolveWith<OutlinedBorder>((_) {
                                return RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0));
                              })),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Center(
                                  child: Text(S.of(context).cancel,
                                      style: context.textTheme.displayMedium
                                          ?.copyWith(
                                        color: AppColor.beige,
                                      ))),
                            ),
                          ),
                          const Gap(12),
                          Expanded(
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: AppColor.beige,
                              ).copyWith(shape: MaterialStateProperty
                                  .resolveWith<OutlinedBorder>((_) {
                                return RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0));
                              })),
                              onPressed: () {
                                Map<String, dynamic> map = {};
                                map['repostId'] = postList[index].id;
                                map['description'] = descriptionController.text;
                                processData(
                                  _socialsRepository.repostPost(data: map),
                                  onSuccess: (data) {
                                    Navigator.of(context).pop();
                                    scrollController.jumpTo(0);
                                    _getUserLocation();
                                  },
                                );
                              },
                              child: Center(
                                  child: Text(
                                S.of(context).repost,
                                style:
                                    context.textTheme.displayMedium?.copyWith(
                                  color: AppColor.white,
                                ),
                              )),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }
      } else {
        TextEditingController descriptionController = TextEditingController();
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(S.of(context).repost,
                        style: context.theme.dialogTheme.titleTextStyle,
                        textAlign: TextAlign.center),
                    /*const Gap(12),
                Text(
                  "are you sure want to repost ${postList[index].title ?? ""}",
                  style: context.theme.dialogTheme.contentTextStyle,
                  textAlign: TextAlign.center,
                ),*/
                    const Gap(12),
                    TextFormField(
                      controller: descriptionController,
                      minLines: 1,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: S.of(context).shareYourThoughtsOnThisPost,
                        helperStyle: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                      ),
                    ),
                    const Gap(20),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: AppColor.lightCard,
                            ).copyWith(shape: MaterialStateProperty.resolveWith<
                                OutlinedBorder>((_) {
                              return RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0));
                            })),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Center(
                                child: Text(S.of(context).cancel,
                                    style: context.textTheme.displayMedium
                                        ?.copyWith(
                                      color: AppColor.beige,
                                    ))),
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: AppColor.beige,
                            ).copyWith(shape: MaterialStateProperty.resolveWith<
                                OutlinedBorder>((_) {
                              return RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0));
                            })),
                            onPressed: () {
                              Map<String, dynamic> map = {};
                              map['repostId'] = postList[index].id;
                              map['description'] = descriptionController.text;
                              processData(
                                _socialsRepository.repostPost(data: map),
                                onSuccess: (data) {
                                  Navigator.of(context).pop();
                                  scrollController.jumpTo(0);
                                  _getUserLocation();
                                },
                              );
                            },
                            child: Center(
                                child: Text(
                              S.of(context).repost,
                              style: context.textTheme.displayMedium?.copyWith(
                                color: AppColor.white,
                              ),
                            )),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      }
    }
  }

  void followUnFollowPostUser(int index, [String? userId]) {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      Map<String, dynamic> map = {};
      // map['toUserfollow'] = userId.isNullOrEmpty ? postList[index].userId : userId;
      var followerId = (postList[index].businessName ?? "").isNotEmpty
          ? postList[index].businessId
          : postList[index].userId ?? "";
      map['toUserfollow'] = followerId;
      map['isBusiness'] =
          (postList[index].businessName ?? "").isNotEmpty ? 1 : 0;
      processData(
        _socialsRepository.followUnFollowUser(data: map),
        onSuccess: (data) {
          if (userId.isNullOrEmpty) {
            // updateView(followerId ?? "", index);
            eventBus.fire(AppConstants.followUnfollowUser, {
              "userId": followerId,
              "isBusiness": (postList[index].businessName ?? "").isNotEmpty,
            });
          } else {
            int pos =
                likeUserData.indexWhere((element) => element.userId == userId);
            // Log.debug(likeUserData[pos].toJson());
            likeUserData[pos] = likeUserData[pos]
                .copyWith(isFollow: likeUserData[pos].isFollow == 0 ? 1 : 0);
            if (userId == postList[index].userId) {
              postList[index] = postList[index]
                  .copyWith(isFollow: postList[index].isFollow == 0 ? 1 : 0);
            }
            notifyListeners();
          }

          commonSnackBar(
              "${postList[index].isFollow == 1 ? "you are not following" : "you are now following"} ${postList[index].businessName ?? postList[index].userName ?? ""}");
        },
      );
    }
  }



  void followUnFollow(
    int index,
    int? isFollow, [
    String? userId,
    String? name,
  ]) {
    Map<String, dynamic> map = {};
  
    map['toUserfollow'] = userId;
    map['isBusiness'] =  0;

    processData(
      _socialsRepository.followUnFollowUser(data: map),
      onSuccess: (data) {
        if (userId.isNullOrEmpty) {
          eventBus.fire(AppConstants.followUnfollowUser, {
            "userId": userId,
            "isBusiness": (postList[index].businessName ?? "").isNotEmpty,
          });
        } else {
          int pos =
              likeUserData.indexWhere((element) => element.userId == userId);
          likeUserData[pos] = likeUserData[pos]
              .copyWith(isFollow: likeUserData[pos].isFollow == 0 ? 1 : 0);
          if (userId == postList[index].userId) {
            postList[index] = postList[index]
                .copyWith(isFollow: postList[index].isFollow == 0 ? 1 : 0);
          }
          notifyListeners();
        }
        commonSnackBar(
            "${isFollow == 1 ? "you are now following" : "you are not following"} ${name ?? ""}");
      },
    );
  }

  Future<void> checkLikeList(SocialsData socialData) async {
    await processData<List<LikeUserData>>(
      _socialsRepository.getPostLikeList(postId: socialData.id ?? ""),
      onSuccess: (data) {
        likeUserData = data;
        notifyListeners();
        openPostLikeList();
      },
    );
  }

  void viewOtherProfile(String userId, {bool isBusiness = false}) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userId, isBusiness: isBusiness));
  }

  void openPostLikeList() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: context.height * 0.35,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                color: context.colorScheme.primary.withOpacity(0.8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "liked by",
                        style: context.textTheme.displayMedium
                            ?.copyWith(color: AppColor.white),
                      ),
                      Text("${likeUserData.length} likes",
                          style: context.textTheme.displayMedium
                              ?.copyWith(color: AppColor.white)),
                    ],
                  ),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(14),
                physics: const NeverScrollableScrollPhysics(),
                itemCount: likeUserData.length,
                itemBuilder: (context, index) {
                  return ChangeNotifierProvider.value(
                    value: this,
                    child:
                        Consumer<FeedProvider>(builder: (context, provider, _) {
                      return UserLikeList(
                        likeUserData: provider.likeUserData[index],
                        onFollowUnfollow: () {
                          if (provider.likeUserData[index].userId !=
                              Singletons.I.pref.userData?.id) {
                              provider.followUnFollow(
                              postList.indexOf(postList.firstWhere((element) =>
                                  element.id == likeUserData[index].postId)),
                              likeUserData[index].isFollow,
                              likeUserData[index].userId,
                              likeUserData[index].fullName,
                            );
                          }
                        },
                        onOtherProfile: () {
                          provider.viewOtherProfile(
                              likeUserData[index].userId ?? "");
                        },
                      );
                    }),
                  );
                },
              )
            ],
          ),
        );
      },
    );
  }

  Future pickImageVideo() async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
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

                if (result != null) {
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
              FilePickerResult? result = await ImagePicker(
                      imageSource: image_picker.ImageSource.gallery)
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
      } else {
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

              if (result != null) {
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
  //            final resultPath = result.path.toString();
  //               print("iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
  //         handleLoader(true);
  //         setMedia(FilePickerResult([
  //           PlatformFile(
  //               path: resultPath,
  //               name: path.basename(resultPath),
  //               size: File(resultPath).readAsBytesSync().lengthInBytes)
  //         ])).then((value) {

  //           print(value);
  //           handleLoader(false);
  //           media = value;
  //           notifyListeners();
  //         });          }
  //       }
  //     } else {
  //       FilePickerResult? result =
  //           await ImagePicker(imageSource: image_picker.ImageSource.gallery)
  //               .pickMultipleImageVideo(context, isShowDialog: false);
  //       if (result != null) {
  //         handleLoader(true);
  //         setMedia(result).then((value) {
  //           // Log.debug("media is set");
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

  Future<List<MediaClass>> setMedia(FilePickerResult result) async {
    // Log.debug("GetVideoPath123: $result");
    List<MediaClass> mediaClass = media;

    for (var path in result.paths) {
      var index = result.paths.indexOf(path);
      var imageLength =
          int.parse(feedLimitation?.noOfAttachment.toString() ?? "5");
      if (index < imageLength && mediaClass.length < imageLength) {
        var extensionName = path?.split(".").last.toLowerCase();
        // Log.debug("path = $path");
        if (extensionName == "png" ||
            extensionName == "jpeg" ||
            extensionName == "jpg") {
          if (isFileLarge(path ?? "",
              maxMb: (pref.limitationData?.event?.images ?? "5").toInt())) {
            commonSnackBar(
                "event photo size should be up to ${pref.limitationData?.event?.images} mb");
          } else {
            mediaClass.add(MediaClass(
                imageOrVideoPath: path!, postUploadType: PostUploadType.image));
          }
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

            MediaInfo? mediaInfo = await VideoCompressV2.compressVideo(
              path!,
              quality: VideoQuality.Res1280x720Quality,
              deleteOrigin: false,
              includeAudio: true,
            );

            // Log.debug("MediaInfo: $mediaInfo");

            final fileName = await VideoThumbnail.thumbnailFile(
              video: mediaInfo!.path!,
              thumbnailPath: Platform.isIOS
                  ? (await path_provider.getApplicationDocumentsDirectory())
                      .path
                  : (await path_provider.getExternalStorageDirectory())!.path,
              imageFormat: ImageFormat.JPEG,
              maxHeight: 64,
              quality: 100,
            );

            // Log.debug("FileName: $fileName");

            media.add(MediaClass(
                imageOrVideoPath: mediaInfo.file!.path,
                postUploadType: PostUploadType.video,
                thumbnail: fileName));
            commonSnackBar("compress completed");
          }
        }
      } else {
        commonSnackBar("please select upto $imageLength image or video.");

        break;
      }
    }
    return mediaClass;
  }

  // Future<List<MediaClass>> setMedia(FilePickerResult result) async {
  //   List<MediaClass> mediaClass = media;
  // print("feedLimitation!.noOfAttachment ggggggggggggggggggggggggggggggggggggggggggg:::${feedLimitation}");
  //    print("mediaClass.lengthggggggggggggggggggggggggggggggggggggggggggggggggggggggg :::${media}");

  //   for (var path in result.paths) {
  //     print(path);
  //     print("oooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo");
  //     int index = result.paths.indexOf(path);
  //    print(index);
  //      print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
  //     if (feedLimitation != null  && feedLimitation!.noOfAttachment != null && index < int.parse(feedLimitation!.noOfAttachment.toString()) &&
  //         mediaClass.length < int.parse(feedLimitation!.noOfAttachment.toString())) {
  //       var extensionName = path?.split(".").last.toLowerCase();

  //       if (extensionName == "png" ||
  //           extensionName == "jpeg" ||
  //           extensionName == "jpg") {
  //         int sizeInBytes = File(path ?? "").readAsBytesSync().lengthInBytes;
  //         double sizeInMb = sizeInBytes / (1024 * 1024);
  //         if (sizeInMb < int.parse(pref.limitationData!.posts!.images ?? "")) {
  //           mediaClass.add(MediaClass(
  //               imageOrVideoPath: path!, postUploadType: PostUploadType.image));
  //         } else {
  //           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //             content: Text(
  //                 "post image size should be up to ${pref.limitationData?.posts?.images} mb."),
  //           ));
  //         }
  //       } else if (extensionName == "mpg" ||
  //           extensionName == "m4v" ||
  //           extensionName == "mkv" ||
  //           extensionName == "webm" ||
  //           extensionName == "mov" ||
  //           extensionName == "avi" ||
  //           extensionName == "mp4") {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(
  //             content: Text("please wait...compressing video"),
  //           ),
  //         );

  //         MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //           path!,
  //           quality: VideoQuality.Res1280x720Quality,
  //           deleteOrigin: false,
  //           includeAudio: true,
  //         );

  //         if (mediaInfo!.filesize! / (1024 * 1024) <
  //             int.parse(pref.limitationData!.posts!.video!)) {
  //           final fileName = await VideoThumbnail.thumbnailFile(
  //             video: mediaInfo.path!,
  //             thumbnailPath: Platform.isIOS
  //                 ? (await path_provider.getApplicationDocumentsDirectory())
  //                     .path
  //                 : (await path_provider.getExternalStorageDirectory())!.path,
  //             imageFormat: ImageFormat.JPEG,
  //             maxHeight: 64,
  //             quality: 100,
  //           );
  //           ScaffoldMessenger.of(context).showSnackBar(
  //             const SnackBar(
  //               content: Text("compress completed"),
  //             ),
  //           );
  //           media.add(MediaClass(
  //               imageOrVideoPath: mediaInfo.file!.path,
  //               postUploadType: PostUploadType.video,
  //               thumbnail: fileName));
  //         } else {
  //           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //             content: Text(
  //                 "post video size should be up to ${pref.limitationData?.posts?.video} mb."),
  //           ));
  //         }
  //       }
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //             content: Text(S.of(context).pleaseSelectUptoThreeImageOrVideo(
  //                 feedLimitation!.noOfAttachment!))),
  //       );
  //       break;
  //     }
  //   }

  //   return mediaClass;
  // }

  Future<void> createTitlePost([MultipleImageVideoResponse? data]) async {
    Map<String, dynamic> map = {};

    map["visibility"] = 0;
    map["description"] = postTitleController.text;
    map["isComment"] = 1;
    if (pref.isBusinessSelect) {
      map["businessId"] = pref.businessData?.id;
      map["isBusiness"] = 1;
    }
    if (!(pref.userData?.permissions?.location.notShared ?? false) &&
        !(pref.userData?.permissions?.location.whileUsingApp ?? false)) {
      map["latitude"] = currentLatLng?.latitude;
      map["longitude"] = currentLatLng?.longitude;
      map["address"] = [
        {
          "name": userCurrentAddress,
          "location": {
            "type": "Point",
            "coordinates": [
              currentLatLng?.longitude ?? 0.0,
              currentLatLng?.latitude ?? 0.0
            ]
          }
        }
      ];
    }
    if (data != null) {
      if (data.images.isNotEmpty) map["image"] = data.images;
      if (data.video.isNotEmpty) {
        map["video"] = data.video.map((e) => e.toJson()).toList();
      }
    }
    map['userid'] = Singletons.I.pref.userData?.id;
    await processData<dynamic>(
      _socialsRepository.createPost(data: map),
      onSuccess: (response) {
        print(
            "${map}mapppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppppp");
        print("${response}responseresponseresponseresponse");
        commonSnackBar("upload complete");

        postTitleController.clear();
        media.clear();
        // scrollController.jumpTo(0);
        getPostList(lastId: "");
      },
    );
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

  Future<void> uploadImageVideo() async {
    //  Log.success("Video length => ${media.where((e) => e.postUploadType == PostUploadType.video).map((e) => e.imageOrVideoPath).toList().length}");
    //  Log.success("Image length => ${media.where((e) => e.postUploadType == PostUploadType.image).map((e) => e.imageOrVideoPath).toList().length}");
    handleLoader(true);
    commonSnackBar("uploading…please wait");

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
        commonSnackBar("upload complete");

        createTitlePost(data);
      },
    );
  }

  void removeMedia(int index) {
    media.removeAt(index);
    notifyListeners();
  }

  void viewRepostContent(String postId) {
    getPostList(lastId: lastId);
    context.navigator.pushNamed(OtherPostView.routeName,
        arguments: OtherPostArgument(postId: postId, isRepost: true));
  }

  void createShortPost() async {
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      if (pref.isBusinessSelect) {
        if (pref.isBusinessVerify == false) {
          ShowVerifyBusinessDialog.showVerifyBusinessDialog(context);
        } else {
          postPass();
        }
      } else {
        postPass();
      }
    }
  }

  void postPass() {
    if (media.isNotEmpty) {
      print("i am in short post hit button image ");
      uploadImageVideo();
    } else {
      print("i am in the shorttitle post");

      createTitlePost();
    }
  }

  // void navigateMap(double latitude, double longitude) {
  void navigateMap(SocialsData socialsData, {bool isFromRepost = false}) {
    // Log.debug("GetSelectedSocial: ${socialsData.toJson()}");
    MyActivity myActivity = MyActivity(
      id: socialsData.userId,
      formattedDate:
          (DateTime.parse(socialsData.createdAt ?? DateTime.now().toString()))
              .toLocalString("dd/MM/yyyy"),
      formattedTime:
          (DateTime.parse(socialsData.createdAt ?? DateTime.now().toString()))
              .toLocalString("hh:mm a"),
      /*locations: ActivityLocation(
        type: "",
        address: (socialsData.address ?? []).isNotEmpty ? socialsData.address?.first.name : "",
        location: Location(
          coordinates: [
            socialsData.address?.first.location?.coordinates.last ?? 0.0,
            socialsData.address?.first.location?.coordinates.first ?? 0.0,
          ],
        ),
      ),*/
      locations: ActivityLocation(
        type: "",
        address: (socialsData.physicalAddress ?? "").isNotEmpty
            ? socialsData.physicalAddress
            : "",
        location: Location(
          coordinates: [
            !isFromRepost
                ? socialsData.location?.coordinates.first ?? 0.0
                : socialsData.repost?.repostAddress?.first.location?.coordinates
                        .first ??
                    0.0,
            !isFromRepost
                ? socialsData.location?.coordinates.last ?? 0.0
                : socialsData.repost?.repostAddress?.first.location?.coordinates
                        .last ??
                    0.0,
          ],
        ),
      ),
    );

    // Log.debug("GetPostLocation: ${myActivity.locations?.toJson()}");

    Navigator.of(context).pushNamed(
      MyLocationMapView.routeName,
      arguments: LocationMapArgument(
        myData: [myActivity],
        type: 'fromPost',
        name: socialsData.userName,
        userImage: (socialsData.image ?? []).isNotEmpty
            ? socialsData.image?.first
            : "",
        userId: socialsData.userId,
      ),
    );

    /*Navigator.of(context).pushNamed(
      MapRouteView.routeName,
      arguments: MapRouteArgument(
          source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0, pref.geoTag?.location?.coordinates.first ?? 0),
          destination: LatLng(
            socialsData.repost?.repostAddress?.first.location?.coordinates.first ?? 0.0,
            socialsData.repost?.repostAddress?.first.location?.coordinates.last ?? 0.0,
          ),
          cluster: null),
    );*/
  }

  Future<void> openFilterView() async {
    dynamic result =
        await Navigator.of(context).pushNamed(FilterView.routeName, arguments: {
      "ratingList": ratingList,
      "distance": filterDistance,
      "isFilterApply": isFilterApply,
      "isCustomDistance": isCustomDistance,
      "isFromFeed": true,
      "privatePost": privateList,
      "publicPost": publicSwitch,
      "withoutLocation": withoutLocation,
      "withLocation": withLocation,
    });

    if (result != true) {
      // Log.debug("GetFilterData: $result");
      isFilterApply = result["isFilterApply"];
      isCustomDistance = result["isCustomDistance"];
      ratingList = result["ratingList"];
      publicSwitch = result["publicSwitch"];
      withoutLocation = result["withoutLocation"];
      withLocation = result["withLocation"];
      privateSwitch = result["privateSwitch"];
      linkListCheckBox = result["linkListCheckBox"];
      followListCheckBox = result["followListCheckBox"];

      if (isFilterApply) {
        for (var element in ratingList) {
          // Log.debug("RatingData: ${element.id} ${element.isSelected}");
        }

        var selectedDistance = result["distance"].toString().split(" ").first;

        if (isCustomDistance) {
          filterDistance = result["distance"].toString().toDouble();
          // Log.debug("CheckFilterDistance: $filterDistance");
        } else {
          if (selectedDistance.equalsIgnoreCase('1')) {
            filterDistance = 1;
          } else if (selectedDistance.equalsIgnoreCase('3')) {
            filterDistance = 3;
          } else if (selectedDistance.equalsIgnoreCase('5')) {
            filterDistance = 5;
          } else if (selectedDistance.equalsIgnoreCase('10')) {
            filterDistance = 10;
          } else if (selectedDistance.equalsIgnoreCase('20')) {
            filterDistance = 20;
          } else if (selectedDistance.equalsIgnoreCase('30')) {
            filterDistance = 30;
          } else if (selectedDistance.equalsIgnoreCase('6500')) {
            filterDistance = 6500;
          }
        }

        List<TrustRating> selectedList = List<TrustRating>.from(
            ratingList.where((e) => e.isSelected).toList());
        trustLevel = selectedList.map((e) => e.id).join(",");

        if (!privateSwitch) {
          privateList = 0;
        } else if (linkListCheckBox && followListCheckBox) {
          privateList = 1;
        } else if (linkListCheckBox) {
          privateList = 2;
        } else if (followListCheckBox) {
          privateList = 3;
        }

        if (publicSwitch) {
          visibilityData = privateList.toString();
          if (visibilityData != "0") {
            visibilityData = "0,$visibilityData";
          }
        } else {
          if (privateSwitch) {
            visibilityData = privateList.toString();
          } else {
            visibilityData = "";
          }
        }

        getPostList(lastId: "", applyFilter: isFilterApply);
      } else {
        filterDistance = 3;
        privateList = 1;
        publicSwitch = true;
        withoutLocation = true;
        withLocation = true;
        getPostList(lastId: "");
        visibilityData = "";
      }
    }
  }

  Future<void> onTapNotification() async {
    var result = await Navigator.of(context)
            .pushNamed(NotificationView.routeName, arguments: notificationCount)
        as String?;
    if (result!.contains("other")) {
      // Log.debug("result onTapNotification :$result");
      var count = result.replaceAll("other", "");
      // Log.debug("result onTapNotification :$count");
      notificationCount = count.toInt();
      notifyListeners();
    } else if (result.contains("all")) {
      notificationCount = 0;
      notifyListeners();
    }
  }

  unReadNotificationCount() {
    Map<String, dynamic> map = {'isRead': false};
    processData<Notifications>(_userRepository.notificationList(data: map),
        onSuccess: (response) {
      // Log.debug("GetNotificationListData: ${response.toJson()}");
      var unReadCount = getUnReadNotificationCount(notificationList: response);
      // Log.debug("GetUnreadCount: $unReadCount");
      notificationCount = unReadCount;
      notifyListeners();
    }, showLoading: false);
  }

  void disableSearch() {
    searchController.text = "";
    isSearchEnable = !isSearchEnable;
    if (!isSearchEnable) {
      getPostList(lastId: "");
    }
    notifyListeners();
  }

  void updateView(String followerId, int index) {
    postList = List<SocialsData>.from(postList.map((e) {
      if ((postList[index].businessName ?? "").isNotEmpty) {
        if (followerId == e.businessId) {
          return e.copyWith(isFollowBusiness: e.isFollowBusiness == 0 ? 1 : 0);
        } else {
          return e;
        }
      } else {
        if (followerId == e.userId) {
          return e.copyWith(isFollow: e.isFollow == 0 ? 1 : 0);
        } else {
          return e;
        }
      }
    }).toList());
    notifyListeners();
  }
}

enum FeedPostType {
  text,
  photos,
  videos;
}

class PopupMenuData {
  final int id;
  final String name;

  const PopupMenuData({
    required this.id,
    required this.name,
  });
}
