part of 'other_post_view.dart';

class OtherPostProvider extends BaseProvider {
  final OtherPostArgument args;
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  bool isNotificaiton = false;
  List<SocialsData> postList = [];
  var isLoading = false;
  String loadingPostMsg = "loading posts...";

  OtherPostProvider(BuildContext context, this.args) : super(context) {
    if (args.isFromNotification) {
      isNotificaiton = true;
      if (args.notificationId != null) {
        readNotification();
      }
      isLoading = true;
      getRepost(args.postId);
    } else if (args.isRepost) {
      isLoading = true;
      getRepost(args.postId);
    } else {
      postList = args.postList;
    }
  }

  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  List<LikeUserData> likeUserData = [];
  var refreshKey = GlobalKey<RefreshIndicatorState>();

  Future<void> readNotification() async {
    processData<dynamic>(
      _userRepository.readNotification(id: args.notificationId ?? ""),
      onSuccess: (response) async {
        eventBus.fire("notificationCountUpdating");
      },
    );
  }

  selectAttachment(
      {required int id, required String postId, required int index}) async {
    switch (id) {
      case 1:
        Navigator.of(context).pushNamed(ReportIssueView.routeName,
            arguments: ReportTypeArgsModel(
                reportToTypeId: ReportToType.post.index, reportId: postId));
        break;
      case 2:
        SocialsData data =
            postList.firstWhere((element) => element.id == postId);
        var result = await Navigator.pushNamed(context, CreatePost.routeName,
            arguments: data);
        //     Log.success("result :$result");
        if (result == 1) {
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

  Future<void> deletePost({required String postId}) async {
    if ((postList.first.businessId ?? "").isEmpty) {
      eventBus.fire(AppConstants.updateMyProfile);
    } else {
      eventBus.fire(AppConstants.updateMyBusinessProfile,
          postList.first.businessId ?? "");
    }
    await processData<dynamic>(
        _socialsRepository.deletePost(
          postId: postId,
        ), onSuccess: (response) {
      postList.removeWhere((element) => element.id == postId);
      notifyListeners();
    });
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
      eventBus.fire(AppConstants.updateOtherPostList);
      notifyListeners();
    }
  }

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
      onSuccess: (response) {
        eventBus.fire(AppConstants.updateOtherPostList);
      },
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

  void sharePost(int index) {
    Share.share(
        '${postList[index].businessName ?? postList[index].userName} has shared something from beɘmz\nhttps://api.beemxyz.com/socials/${postList[index].id}',
        subject: S.of(context).appName);
  }

  void repost(int index) {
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
                Text(S.of(context).repostPost,
                    style: context.theme.dialogTheme.titleTextStyle,
                    textAlign: TextAlign.center),
                const Gap(12),
                Text(
                  "are you sure want to repost ${postList[index].title ?? ""}",
                  style: context.theme.dialogTheme.contentTextStyle,
                  textAlign: TextAlign.center,
                ),
                const Gap(12),
                TextFormField(
                  controller: descriptionController,
                  minLines: 1,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: S.of(context).writeSomething,
                    helperStyle: context.textTheme.bodyMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                ),
                const Gap(20),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: AppColor.lightCard,
                        ).copyWith(shape:
                            MaterialStateProperty.resolveWith<OutlinedBorder>(
                                (_) {
                          return RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0));
                        })),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Center(
                            child: Text(S.of(context).cancel,
                                style:
                                    context.textTheme.displayMedium?.copyWith(
                                  color: AppColor.beige,
                                ))),
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: AppColor.beige,
                        ).copyWith(shape:
                            MaterialStateProperty.resolveWith<OutlinedBorder>(
                                (_) {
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




  void followUnfollow(int index, int? isFollow,[String? userId, String? name,]) {
    Map<String, dynamic> map = {};
    print('index${userId}');
     print('index=${index}');
   
    map['toUserfollow'] = userId;
    map['isBusiness'] = 0;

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
            "${isFollow == 1 ? "you are now following" : "you are not following"} ${name ??  ""}");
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
                    child: Consumer<OtherPostProvider>(
                        builder: (context, provider, _) {
                      return UserLikeList(
                        likeUserData: provider.likeUserData[index],
                        onFollowUnfollow: () {
                          if (provider.likeUserData[index].userId !=
                              Singletons.I.pref.userData?.id) {
                            provider.followUnfollow(
                                postList.indexOf(postList.firstWhere(
                                    (element) =>
                                        element.id ==
                                        likeUserData[index].postId)),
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

  void pop() {
    context.navigator.pop();
  }

  void viewOtherProfile(String userId) {
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userId));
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

  Future<void> getRepost(String postId) async {
    print("verify details == ${pref.isVerifyShow}");
    if (pref.isVerifyShow == false) {
      ShowVerifyMailDialog.showVerifyMailDialog(context, onPressed);
    } else {
      await processData<SocialsData>(
        _socialsRepository.getPostDetail(postId: postId),
        onSuccess: (response) {
          if (response.id != null) {
            postList.add(response);
          }
          isLoading = false;
          notifyListeners();
        },
        onFailure: (exception) {
          //  Log.debug("exception :$exception");
          var exceptions = exception as ApiResponseException;
          if (exceptions.statusCode == 422) {
            //   Log.debug("exceptions.errors!.values.first :${exceptions.message}");
            loadingPostMsg = exceptions.message.toString();
            notifyListeners();
          }
        },
      );
    }
  }

  // void navigateMap(double latitude, double longitude) {
  void navigateMap(SocialsData socialsData, {bool isFromRepost = false}) {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      /*Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
            source: LatLng(pref.geoTag?.location?.coordinates.last ?? 0, pref.geoTag?.location?.coordinates.first ?? 0),
            destination: LatLng(
              latitude,
              longitude,
            ),
            cluster: null),
      );*/

      //   Log.debug("GetSelectedSocial: ${socialsData.toJson()}");
      MyActivity myActivity = MyActivity(
        id: socialsData.userId,
        formattedDate:
            (DateTime.parse(socialsData.createdAt ?? DateTime.now().toString()))
                .toLocalString("dd/MM/yyyy"),
        formattedTime:
            (DateTime.parse(socialsData.createdAt ?? DateTime.now().toString()))
                .toLocalString("hh:mm a"),
        locations: ActivityLocation(
          type: "",
          address: (socialsData.physicalAddress ?? "").isNotEmpty
              ? socialsData.physicalAddress
              : "",
          location: Location(
            coordinates: [
              !isFromRepost
                  ? socialsData.address?.first.location?.coordinates.first ??
                      0.0
                  : socialsData.repost?.repostAddress?.first.location
                          ?.coordinates.first ??
                      0.0,
              !isFromRepost
                  ? socialsData.address?.first.location?.coordinates.last ?? 0.0
                  : socialsData.repost?.repostAddress?.first.location
                          ?.coordinates.last ??
                      0.0,
            ],
          ),
        ),
      );

      //  Log.debug("GetPostLocation: ${myActivity.locations?.toJson()}");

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
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
    }
  }

  String getTitleName() {
    /* (context.read<OtherPostProvider>().args.userName ?? "").isNotEmpty
        ? "${(context.read<OtherPostProvider>().args.userName ?? "")}'s posts"
        : S.of(context).myPost)*/
    //  Log.debug("GetPostListFromOther: ${args.postList.length}");

    if (postList.isNotEmpty) {
      if (postList.first.userId == pref.userData?.id) {
        return S.of(context).myPost;
      } else {
        return "${postList.first.businessName ?? postList.first.userName}'s posts";
      }
    } else {
      return "";
    }
  }

  void getPostList({required String lastId}) {
    if ((postList.first.businessId ?? "").isEmpty) {
      eventBus.fire(AppConstants.updateMyProfile);
      processData<List<SocialsData>>(
        _authRepository.userBusinessPost(
          userId: pref.userData?.id,
          businessId: "",
        ),
        onSuccess: (data) {
          postList = List<SocialsData>.from(data);
          notifyListeners();
        },
      );
    } else {
      eventBus.fire(AppConstants.updateMyBusinessProfile,
          postList.first.businessId ?? "");
      processData<List<SocialsData>>(
        _authRepository.userBusinessPost(
          userId: "",
          businessId: postList.first.businessId ?? "",
        ),
        onSuccess: (data) {
          postList = List<SocialsData>.from(data);
          notifyListeners();
        },
      );
    }
  }

  Future<void> viewPost(int index) async {
    //if (postList[index].userId == pref.userData?.id) return;

    Map<String, dynamic> map = {};
    map["postId"] = postList[index].id;

    await processData<dynamic>(
      _socialsRepository.viewPost(data: map),
      onSuccess: (response) {},
      showLoading: false,
      onFailure: (exception) {},
    );
  }
}

class OtherPostArgument {
  final String postId;
  final List<SocialsData> postList;
  final bool isRepost;
  final bool isFromNotification;
  final String? userName;
  final String? notificationId;

  OtherPostArgument({
    this.postId = "",
    this.userName = "",
    this.postList = const [],
    this.isRepost = false,
    this.isFromNotification = false,
    this.notificationId,
  });
}
