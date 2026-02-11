import 'package:beemz/common/moment_time.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'comment_provider.dart';

class CommentView extends StatefulWidget {
  const CommentView({Key? key}) : super(key: key);
  static const String routeName = "/comment";

  static Widget builder(BuildContext context) {
    var args =
        ModalRoute.of(context)?.settings.arguments as CommentViewArgument;
    // Log.debug("GetCommentsArgs: ${args.postData?.toJson()}");
    return ChangeNotifierProvider(
      create: (context) => CommentProvider(context, data: args),
      child: const CommentView(),
    );
  }

  @override
  State<CommentView> createState() => _CommentViewState();
}

class _CommentViewState extends State<CommentView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<CommentProvider>(context);
    return WillPopScope(
      onWillPop: context.read<CommentProvider>().onBack,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(
            S.of(context).comments,
            style: context.textTheme.headlineLarge
                ?.copyWith(fontSize: 20, color: context.colorScheme.surface),
          ),
        ),
        body: ListView(
          shrinkWrap: true,
          children: [
            Container(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      context.read<CommentProvider>().viewOtherProfile(
                          (initialState.data?.isRepost ?? false)
                              ? initialState.data?.postData?.repost?.userId ??
                                  ""
                              : (initialState.data?.postData?.businessName ??
                                          "")
                                      .isEmpty
                                  ? (initialState.data?.postData?.userId ?? "")
                                  : (initialState.data?.postData?.businessId ??
                                      ""),
                          isBusiness:
                              (initialState.data?.postData?.businessName ?? "")
                                  .isNotEmpty);
                    },
                    child: Row(
                      children: [
                          AppImage.circleNetwork(
                            "${Singletons.I.environment.config.imageUrl}${(initialState.data?.postData?.businessName ?? "").isEmpty ? initialState.data?.postData?.userImage : initialState.data?.postData?.businessImage}",
                            size: 40,
                            fit: BoxFit.cover,
                          ),
                        const Gap(8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (initialState.data?.postData?.businessId ==
                                      null ||
                                  initialState.data?.postData?.businessId ==
                                      '') ...[
                                        Text(
                                    initialState.data?.postData?.businessName ??
                                        initialState.data?.postData?.userName ??
                                        "",
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500)),
                                const Gap(4),
                                Row(
                                  children: [
                                    Text(
                                      S.of(context).titleTrustLevel,
                                      style: context.textTheme.titleMedium
                                          ?.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400),
                                    ),
                                    const Gap(4),
                                    RatingBarIndicator(
                                      itemPadding:
                                          const EdgeInsets.only(left: 6),
                                      itemBuilder: (context, index) =>
                                          const AppImage.asset(
                                        AppImages.fullRating,
                                        height: 15,
                                        width: 15,
                                      ),
                                      itemSize: 15,
                                      itemCount: 5,
                                      unratedColor: AppColor.grey,
                                      rating:
                                          initialState.data?.postData?.trust ??
                                              0.0,
                                    ),
                                  ],
                                )
                              ] else
                                ...[
                                  Row(
                                      children: [
                                        const Gap(4),
                                        Text(
                                          initialState.data?.postData?.businessName ??
                                        initialState.data?.postData?.userName ??
                                        "",
                                        style: context.textTheme.titleMedium
                                        ?.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500)),
                                        const Gap(4),
                                          if (initialState.data?.postData
                                              ?.businessIsApprove ==
                                              1) ...[
                                            const AppImage.asset(
                                              AppImages.verify,
                                              height: 18,
                                              width: 18,
                                              color: Colors.blue,
                                            ),
                                          ] else ...[
                                            const AppImage.asset(
                                              AppImages.verify,
                                              height: 18,
                                              width: 18,
                                              color: Colors.orange,
                                            )
                                          ]
                                      ],
                                    )
                                ],
                              const Gap(6),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  AppImage.asset(
                                    AppImages.iconEarth,
                                    color: context.colorScheme.tertiary,
                                    height: 12,
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        if (initialState
                                                    .data?.postData?.address !=
                                                [] &&
                                            (initialState
                                                    .data?.postData?.address)
                                                .isNullOrNotEmpty &&
                                            (initialState.data?.postData
                                                        ?.address?.first.name ??
                                                    "")
                                                .isNotEmpty) ...[
                                          Flexible(
                                            child: InkWell(
                                              onTap:
                                                  initialState.data?.onNavigate,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Gap(4),
                                                  AppImage.asset(
                                                    AppImages.locationIcon,
                                                    color: context
                                                        .colorScheme.tertiary,
                                                    height: 12,
                                                  ),
                                                  const Gap(4),
                                                  Flexible(
                                                    child: Text(
                                                      initialState
                                                              .data
                                                              ?.postData
                                                              ?.address
                                                              ?.first
                                                              .name ??
                                                          "",
                                                      overflow:
                                                          TextOverflow.visible,
                                                      maxLines: 2,
                                                      style: context
                                                          .textTheme.titleMedium
                                                          ?.copyWith(
                                                              fontSize: 12,
                                                              color: context
                                                                  .colorScheme
                                                                  .tertiary,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                        const Text(
                                          ' • ',
                                          overflow: TextOverflow.visible,
                                          maxLines: 2,
                                        ),
                                        // const Gap(4),
                                        Text(
                                          getLastMessageTime(DateTime.parse(
                                              initialState.data?.postData
                                                      ?.createdAt ??
                                                  DateTime.now().toString())),
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontSize: 12,
                                                  color: context
                                                      .colorScheme.tertiary,
                                                  fontWeight: FontWeight.w400),
                                          overflow: TextOverflow.visible,
                                          maxLines: 2,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        initialState.data!.isRepost!
                            ? initialState.data?.postData?.repost?.title ?? ""
                            : initialState.data?.postData?.title ?? "",
                        style: context.textTheme.bodyLarge?.copyWith(
                            fontSize: 14,
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w700),
                      ),
                      Text(
                          initialState.data!.isRepost!
                              ? initialState
                                      .data?.postData?.repost?.description ??
                                  ""
                              : initialState.data?.postData?.description ?? "",
                          style: context.textTheme.titleMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              height: 0)),
                    ],
                  ),
                ],
              ),
            ),
            Divider(
              height: 48,
              color: context.colorScheme.surfaceVariant.withOpacity(0.2),
              thickness: 1,
            ),
            Consumer<CommentProvider>(
              builder: (context, value, child) => ListView.separated(
                separatorBuilder: (context, _) => const Gap(10),
                shrinkWrap: true,
                controller: value.scrollController,
                itemCount: value.listOfComment.length,
                itemBuilder: (context, index) {
                  var data = value.listOfComment[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        splashColor: AppColor.transparent,
                        hoverColor: AppColor.transparent,
                        highlightColor: AppColor.transparent,
                        enableFeedback: false,
                        onLongPress: () {
                          if (data.userId == Singletons.I.pref.userData?.id ||
                              initialState.data?.postData?.userId ==
                                  Singletons.I.pref.userData?.id) {
                            context
                                .read<CommentProvider>()
                                .deleteComment(data, false);
                          }
                        },
                        child: UserComment(
                          data: data,
                          selectedReply: () {
                            context.read<CommentProvider>().onCommentReply(
                                data, index,
                                replyData:
                                    data.replyList.isEmpty ? data : null);
                          },
                          viewReplyComment: () {
                            context
                                .read<CommentProvider>()
                                .getCommentList(index: index);
                          },
                          commentId: context
                                  .watch<CommentProvider>()
                                  .selectedCommentId ??
                              "",
                          removeSelectedComment: () {
                            context
                                .read<CommentProvider>()
                                .removeSelectedComment();
                          },
                          likeComment: () {
                            context.read<CommentProvider>().likeComment(index);
                          },
                          onOtherProfile: () {
                            context
                                .read<CommentProvider>()
                                .viewOtherProfile(data.userId ?? "");
                          },
                          isMainComment: true,
                        ),
                      ),
                      data.replyList.isNotEmpty
                          ? ListView.separated(
                              separatorBuilder: (context, _) => const Gap(2),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              controller: value.scrollController,
                              itemCount: data.replyList.length,
                              itemBuilder: (context, pos) {
                                var reply = data.replyList[pos];
                                return Container(
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.only(left: 36),
                                  child: InkWell(
                                    splashColor: AppColor.transparent,
                                    hoverColor: AppColor.transparent,
                                    highlightColor: AppColor.transparent,
                                    enableFeedback: false,
                                    onLongPress: () {
                                      if (reply.userId ==
                                              Singletons.I.pref.userData?.id ||
                                          initialState.data?.postData?.userId ==
                                              Singletons.I.pref.userData?.id) {
                                        context
                                            .read<CommentProvider>()
                                            .deleteComment(reply, true, index);
                                      }
                                    },
                                    child: UserComment(
                                      data: reply,
                                      selectedReply: () {
                                        context
                                            .read<CommentProvider>()
                                            .onCommentReply(data, index,
                                                replyData: reply);
                                      },
                                      viewReplyComment: () {
                                        context
                                            .read<CommentProvider>()
                                            .getCommentList(index: index);
                                      },
                                      commentId: context
                                              .watch<CommentProvider>()
                                              .selectedCommentId ??
                                          "",
                                      removeSelectedComment: () {
                                        context
                                            .read<CommentProvider>()
                                            .removeSelectedComment();
                                      },
                                      likeComment: () {
                                        context
                                            .read<CommentProvider>()
                                            .likeComment(index, pos);
                                      },
                                      onOtherProfile: () {
                                        context
                                            .read<CommentProvider>()
                                            .viewOtherProfile(
                                                reply.userId ?? "");
                                      },
                                      isMainComment: false,
                                    ),
                                  ),
                                );
                              },
                            )
                          : const SizedBox.shrink(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
                  top: 20,
                  bottom: context.bottomPadding + 16,
                  left: 16,
                  right: 16) +
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  keyboardType: TextInputType.text,
                  focusNode: context.watch<CommentProvider>().commentFocus,
                  controller: context.read<CommentProvider>().commentController,
                  decoration: InputDecoration(
                    hintText: S.current.writeComment,
                    contentPadding: const EdgeInsetsDirectional.only(
                        start: 16, end: 16, top: 16, bottom: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                          color: context.colorScheme.outline, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                          color: context.colorScheme.outline, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: context.theme.primaryColor),
                    ),
                    /*prefixIcon: InkWell(
                      splashColor: Colors.transparent,
                      onTap: () {},
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: AppImage.asset(
                          AppImages.chatEmoji,
                          fit: BoxFit.cover,
                          height: 15,
                        ),
                      ),
                    ),*/
                  ),
                ),
              ),
              const Gap(6),
              Consumer<CommentProvider>(
                builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      context.read<CommentProvider>().addComment();
                    },
                    child: CircleAvatar(
                      maxRadius: 25,
                      backgroundColor: context.colorScheme.primary,
                      child: AnimatedBuilder(
                        animation: Listenable.merge(
                          [
                            context.read<CommentProvider>().commentFocus,
                            context.read<CommentProvider>().commentController
                          ],
                        ),
                        builder: (context, _) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: AppImage.squareAsset(
                              AppImages.chatSend,
                              color: AppColor.white,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserComment extends StatelessWidget {
  final CommentData data;
  final VoidCallback selectedReply;
  final VoidCallback viewReplyComment;
  final VoidCallback removeSelectedComment;
  final VoidCallback likeComment;
  final VoidCallback onOtherProfile;
  final String commentId;
  final bool isMainComment;

  const UserComment({
    Key? key,
    required this.data,
    required this.selectedReply,
    required this.viewReplyComment,
    required this.removeSelectedComment,
    required this.commentId,
    required this.likeComment,
    required this.isMainComment,
    required this.onOtherProfile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 24, top: 8, bottom: 8),
      color: (!commentId.isNullOrEmpty && commentId == data.id)
          ? context.colorScheme.primary.withOpacity(0.2)
          : null,
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onOtherProfile,
            child: CircleAvatar(
              backgroundColor: AppColor.transparent,
              child: AppImage.circleNetwork(
                "${Singletons.I.environment.config.imageUrl}${data.userImage ?? ""}",
                size: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: onOtherProfile,
                  child: Row(
                    children: [
                      Text(data.userName ?? "",
                          style: context.textTheme.titleMedium?.copyWith(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      RatingBarIndicator(
                        itemPadding: const EdgeInsets.only(left: 6),
                        itemBuilder: (context, index) => const AppImage.asset(
                          AppImages.fullRating,
                          height: 15,
                          width: 15,
                        ),
                        itemSize: 15,
                        itemCount: 5,
                        unratedColor: AppColor.grey,
                        rating: data.trust ?? 0.0,
                      ),
                    ],
                  ),
                ),
                Text(
                  data.comment ?? "",
                  style: context.textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Gap(6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: selectedReply,
                      child: Row(
                        children: [
                          const AppImage.asset(AppImages.iconReply),
                          Text(
                            S.of(context).reply,
                            style:
                                TextStyle(color: context.colorScheme.tertiary),
                          ),
                        ],
                      ),
                    ),
                    const Gap(6),
                    GestureDetector(
                      onTap: likeComment,
                      child: AppImage.asset(data.isCommentLike == 1
                          ? AppImages.likeFillIcon
                          : AppImages.likeIcon),
                    ),
                    Text((data.commentLikeCount ?? 0).toString(),
                        style: context.textTheme.bodyLarge?.copyWith(
                            fontSize: 12,
                            color: context.colorScheme.tertiary,
                            fontWeight: FontWeight.w500)),
                    const Gap(6),
                    const Text(
                      ' • ',
                      overflow: TextOverflow.visible,
                      maxLines: 2,
                    ),
                    Text(
                      getCommentTime(DateTime.parse(
                          data.createdAt ?? DateTime.now().toString())),
                      style: context.textTheme.titleMedium?.copyWith(
                          fontSize: 12,
                          color: context.colorScheme.tertiary,
                          fontWeight: FontWeight.w400),
                      overflow: TextOverflow.visible,
                      maxLines: 2,
                    ),
                    //Text(value.data?.totalLikes.toString() ?? "")
                  ],
                ),
                if ((data.commentCount ?? 0) > 0 &&
                    isMainComment &&
                    data.replyList.isNullOrEmpty) ...[
                  const Gap(6),
                  GestureDetector(
                    onTap: viewReplyComment,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        color: context.colorScheme.secondary,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 6),
                        child: Text(
                          "view ${data.commentCount} reply",
                          style: TextStyle(
                              color: context.colorScheme.primary, fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),
          if (!commentId.isNullOrEmpty && commentId == data.id)
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: removeSelectedComment,
                child: const AppImage.asset(
                  AppImages.btnClose,
                  color: AppColor.black,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ReplyLIst {
  String? id;
  String? userId;
  String? userName;
  String? userImage;
  String? postId;
  String? comment;
}
