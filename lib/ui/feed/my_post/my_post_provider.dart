part of 'my_post.dart';

class MyPostViewProvider extends BaseProvider {
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  MyPostViewProvider(BuildContext context) : super(context) {
    scrollController = ScrollController()..addListener(scrollListener);
  }

  late ScrollController scrollController;
  String lastId = "";
  bool isLoadedAllData = false;
  bool isVideoPlay = false;
  List<SocialsData> myPostList = [];

  var refreshKey = GlobalKey<RefreshIndicatorState>();

  //VideoPlayerController? videoPlayerController;
  List<VideoPlayerController?> videoPlayerController = [];

  @override
  void onCreate() {
    getMyPostList(lastId: "");
    super.onCreate();
  }

  @override
  void dispose() {
    videoPlayerController.forEach((element) {
      element?.dispose();
    });
    super.dispose();
  }

  selectAttachment(
      {required int id, required String postId, required int index}) async {
    switch (id) {
      case 2:
        SocialsData data =
            myPostList.firstWhere((element) => element.id == postId);
        //  Log.debug("DATA >${jsonEncode(data)}");

        var result = await Navigator.pushNamed(context, CreatePost.routeName,
            arguments: data) as SocialsData?;
        //  Log.success("result :${jsonEncode(result)}");
        if (result != null) {
          ///update post
          myPostList[index] = result;
          notifyListeners();
        }
        break;
      case 3:
        deleteMyPost(postId: postId);
        break;
    }
  }

  Future<void> deleteMyPost({required String postId}) async {
    await processData<dynamic>(
        _socialsRepository.deletePost(
          postId: postId,
        ), onSuccess: (response) {
      myPostList.removeWhere((element) => element.id == postId);
      notifyListeners();
    });
  }

/*  handleVideo(int currentIndex) {
    var playingIndex = myPostList.indexWhere((p1) => p1.isVideoPlay);

    if (playingIndex != -1 && playingIndex != currentIndex) myPostList[playingIndex].copyWith(isVideoPlay: false);
    myPostList[currentIndex] = myPostList[currentIndex].copyWith(isVideoPlay: true);
    notifyListeners();
  }*/

  Future<void> getMyPostList(
      {required String lastId, bool showLoader = true}) async {
    Map<String, dynamic> map = {};
    map["userId"] = pref.userData?.id;
    map["lastId"] = lastId;

    await processData<List<SocialsData>>(_socialsRepository.postList(data: map),
        onSuccess: (response) {
      if (lastId.isEmpty) myPostList.clear();
      if (response.isNotEmpty) {
        isLoadedAllData = response.length < 10;
        myPostList.addAll(response);
        notifyListeners();
      } else {
        isLoadedAllData = true;
      }
      // Log.debug(jsonEncode(response));
      notifyListeners();
    }, showLoading: showLoader);
  }

  Future<void> likeDislike(int index) async {
    Map<String, dynamic> map = {};
    map["postId"] = myPostList[index].id;

    if (myPostList[index].isLike == 1 && myPostList[index].totalLikes! > 0) {
      myPostList[index] = myPostList[index]
          .copyWith(totalLikes: (myPostList[index].totalLikes!) - 1, isLike: 0);
    } else {
      myPostList[index] = myPostList[index]
          .copyWith(totalLikes: (myPostList[index].totalLikes!) + 1, isLike: 1);
    }
    notifyListeners();
    await processData<dynamic>(
      _socialsRepository.likePost(data: map),
      onSuccess: (response) {},
      showLoading: false,
      onFailure: (exception) {
        if (myPostList[index].isLike == 1 &&
            myPostList[index].totalLikes! > 0) {
          myPostList[index] = myPostList[index].copyWith(
              totalLikes: (myPostList[index].totalLikes!) - 1, isLike: 0);
        } else {
          myPostList[index] = myPostList[index].copyWith(
              totalLikes: (myPostList[index].totalLikes!) + 1, isLike: 1);
        }
        notifyListeners();
      },
    );
  }

  void comment(int index) async {
    var result = await Navigator.of(context)
        .pushNamed(CommentView.routeName, arguments: myPostList[index]) as int?;
    if (result != null) {
      myPostList[index] = myPostList[index].copyWith(totalComments: result);
      notifyListeners();
    }
  }

  Future<void> scrollListener() async {
    if ((scrollController.position.pixels ==
        scrollController.position.maxScrollExtent)) {
      if (isLoadedAllData) return;
      lastId = myPostList.last.id ?? "";

      getMyPostList(lastId: lastId, showLoader: false);
    }
    notifyListeners();
  }

  Future<void> onRefresh() async {
    refreshKey.currentState?.show(atTop: false);
    return await getMyPostList(lastId: "", showLoader: false);
  }

  void sharePost(int index) {
    Share.share(
        '${myPostList[index].businessName ?? myPostList[index].userName} has shared something from beɘmz\n${environment.config.baseUrl}socials.php?postId=${myPostList[index].id}',
        subject: S.of(context).appName);
  }

  void repost(int index) {}
}
