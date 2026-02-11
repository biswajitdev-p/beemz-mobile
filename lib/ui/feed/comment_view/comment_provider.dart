part of 'comment_view.dart';

class CommentProvider extends BaseProvider {
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();

  CommentViewArgument? data;
  int? totalComment;
  bool isSelectBusiness = false;
  String? selectedCommentId;
  String? selectedUserId;
  int? selectedCommentIndex;

  CommentProvider(BuildContext context, {required this.data}) : super(context) {
    scrollController = ScrollController()..addListener(scrollListener);
  }

  @override
  void onCreate() {
    getCommentList();
    super.onCreate();
  }

  bool reachAtEnd = false;

  TextEditingController commentController = TextEditingController();
  FocusNode commentFocus = FocusNode();

  List<CommentData> listOfComment = [];
  List<ReplyLIst> replyList = [];

  late ScrollController scrollController;
  String lastId = "";

  void viewOtherProfile(String userId, {bool isBusiness = false}) {
    // Log.debug("GetOtherUserId: $userId");
    Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
        arguments: OtherDataArguments(userId: userId, isBusiness: isBusiness));
  }

  Future<void> addComment() async {
    if (commentController.text.isNotEmpty) {
      Map<String, dynamic> map = {};
      if (!selectedCommentId.isNullOrEmpty) {
        map["commentId"] = selectedCommentId; //643fdaca9451cb1573036526
      }

      // Log.debug("data?.postData?.userId :${data?.postData?.userId}");
      // Log.debug("data?.postData?.userId :$selectedUserId");

      if (!selectedUserId.isNullOrEmpty &&
          pref.userData?.id != selectedUserId) {
        map["replyUserId"] = selectedUserId; //63ad32099e2adae71a8799b0
      }

      map["postId"] = data?.postData?.id ?? "";
      map["comment"] = commentController.text.trim();
      /*listOfComment.insert(
          0,
          CommentData(
            userName: pref.userData?.fullName,
            userId: pref.userData?.id,
            comment: commentController.text,
            userImage: pref.userData?.profilePic,
            commentCount: 0,
            trust: (pref.userData?.trust ?? 0).toDouble(),
            createdAt: DateTime.now().toString(),
          ));*/
      commentController.clear();
      notifyListeners();
      await processData<dynamic>(
        _socialsRepository.postComment(data: map),
        onSuccess: (response) {
          totalComment = response['commentCount'];
          if (selectedCommentId.isNullOrEmpty) {
            getCommentList();
          } else {
            getCommentList(index: selectedCommentIndex);
            selectedCommentIndex = null;
            selectedCommentId = "";
            selectedUserId = "";
          }
          notifyListeners();
          /* ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).commentAddSuccessfully)));*/
        },
        showErrorMsg: true,
        onFailure: (exception) {
          listOfComment.removeAt(0);
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(S.of(context).somethingWantWrong)));
          notifyListeners();
        },
      );
    }
  }

  Future<void> getCommentList({
    String lastId = "",
    bool showLoader = true,
    int? index,
  }) async {
    await processData<List<CommentData>>(
        _socialsRepository.getCommentList(
            postId: data?.postData?.id ?? "",
            lastId: lastId,
            commentId: (index?.toString().isNullOrEmpty ?? true)
                ? ""
                : listOfComment[index!].id), onSuccess: (response) {
      totalComment = response.length;

      if (pref.isBusinessSelect) {
        isSelectBusiness = true;
      }
      if (!response.isNullOrEmpty) {
        if (!((index?.toString().isNullOrEmpty ?? true))) {
          listOfComment[index!] =
              listOfComment[index].copyWith(replyList: response);
        } else {
          listOfComment.clear();
          listOfComment.addAll(response);
        }
        reachAtEnd = response.length < 10;
      } else {
        reachAtEnd = true;
      }
      notifyListeners();
    }, showLoading: showLoader);
  }

  void scrollListener() async {
    // Log.debug("SCROLL :${scrollController.position.pixels == scrollController.position.maxScrollExtent}");

    if (reachAtEnd) return;
    if ((scrollController.position.pixels ==
        scrollController.position.maxScrollExtent)) {
      lastId = listOfComment.last.id ?? "";
      getCommentList(lastId: lastId);
    }
  }

  Future<bool> onBack() async {
    // Log.debug("TOTO :$totalComment");
    Navigator.pop(context, totalComment);
    return true;
  }

  void onCommentReply(CommentData data, int index, {CommentData? replyData}) {
    FocusScope.of(context).requestFocus(commentFocus);
    // Log.debug("GetSelectedCommentData: ${data.toJson()}");
    // Log.debug("GetSelectedReplyData: ${replyData?.toJson()}");
    selectedCommentId = data.id;
    if (replyData != null) {
      selectedUserId = replyData.userId;
    }
    selectedCommentIndex = index;
    notifyListeners();
  }

  void removeSelectedComment() {
    selectedCommentId = "";
    selectedUserId = "";
    selectedCommentIndex = null;
    notifyListeners();
  }

  void deleteComment(CommentData data, bool isCommentReply, [int? index]) {
    showDialog(
      context: context,
      builder: (context) {
        return AppDialog(
          title: S.of(context).deleteComment,
          subTitle: S.of(context).areYouSureDeleteThisComment,
          negativeButton: AppDialogButton(
            label: S.of(context).delete,
            onPressed: () async {
              if (isCommentReply) {
                await processData<dynamic>(
                  _socialsRepository.deleteCommentReply(id: data.id ?? ""),
                  onSuccess: (response) {
                    Navigator.pop(context);
                    listOfComment[index!].replyList.remove(data);
                    (listOfComment[index].commentCount ?? 0) != 0
                        ? listOfComment[index].commentCount! - 1
                        : null;
                    notifyListeners();
                  },
                );
              } else {
                await processData<dynamic>(
                  _socialsRepository.deleteComment(id: data.id ?? ""),
                  onSuccess: (response) {
                    totalComment = (totalComment ?? 1) - 1;
                    Navigator.pop(context);
                    listOfComment.remove(data);
                    notifyListeners();
                  },
                );
              }
            },
          ),
          positiveButton: AppDialogButton(
            label: S.of(context).cancel,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  Future<void> likeComment(int index, [int? pos]) async {
    Map<String, dynamic> map = {};
    if (pos != null) {
      map["commentId"] = listOfComment[index].replyList[pos].id;
      if (listOfComment[index].replyList[pos].isCommentLike == 1 &&
          listOfComment[index].replyList[pos].commentLikeCount! > 0) {
        listOfComment[index].replyList[pos] = listOfComment[index]
            .replyList[pos]
            .copyWith(
                commentLikeCount:
                    (listOfComment[index].replyList[pos].commentLikeCount!) - 1,
                isCommentLike: 0);
      } else {
        listOfComment[index].replyList[pos] = listOfComment[index]
            .replyList[pos]
            .copyWith(
                commentLikeCount:
                    (listOfComment[index].replyList[pos].commentLikeCount!) + 1,
                isCommentLike: 1);
      }
    } else {
      map["commentId"] = listOfComment[index].id;
      if (listOfComment[index].isCommentLike == 1 &&
          listOfComment[index].commentLikeCount! > 0) {
        listOfComment[index] = listOfComment[index].copyWith(
            commentLikeCount: (listOfComment[index].commentLikeCount!) - 1,
            isCommentLike: 0);
      } else {
        listOfComment[index] = listOfComment[index].copyWith(
            commentLikeCount: (listOfComment[index].commentLikeCount!) + 1,
            isCommentLike: 1);
      }
    }

    map['postId'] = listOfComment[index].postId;

    notifyListeners();

    await processData<dynamic>(
      _socialsRepository.commentLikeDislike(data: map),
      onSuccess: (response) {},
      showLoading: false,
      onFailure: (exception) {
        if (pos != null) {
          if (listOfComment[index].replyList[pos].isCommentLike == 1 &&
              listOfComment[index].replyList[pos].commentLikeCount! > 0) {
            listOfComment[index].replyList[pos] = listOfComment[index]
                .replyList[pos]
                .copyWith(
                    commentLikeCount: (listOfComment[index]
                            .replyList[pos]
                            .commentLikeCount!) -
                        1,
                    isCommentLike: 0);
          } else {
            listOfComment[index].replyList[pos] = listOfComment[index]
                .replyList[pos]
                .copyWith(
                    commentLikeCount: (listOfComment[index]
                            .replyList[pos]
                            .commentLikeCount!) +
                        1,
                    isCommentLike: 1);
          }
        } else {
          if (listOfComment[index].isCommentLike == 1 &&
              listOfComment[index].commentLikeCount! > 0) {
            listOfComment[index] = listOfComment[index].copyWith(
                commentLikeCount: (listOfComment[index].commentLikeCount!) - 1,
                isCommentLike: 0);
          } else {
            listOfComment[index] = listOfComment[index].copyWith(
                commentLikeCount: (listOfComment[index].commentLikeCount!) + 1,
                isCommentLike: 1);
          }
        }

        notifyListeners();
      },
    );
  }
}

class CommentViewArgument {
  final SocialsData? postData;
  final bool? isRepost;
  final VoidCallback? onNavigate;

  CommentViewArgument({this.postData, this.isRepost, this.onNavigate});
}
