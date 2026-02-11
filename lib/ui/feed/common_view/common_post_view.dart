import 'package:beemz/common/moment_time.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/feed/common_view/video_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/widgets/dots_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class CommonPostView extends StatefulWidget {
  final SocialsData data;
  final int index;
  final bool isLastIndex;
  final bool isInView;
  final Function(PopupMenuData) onSelect;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onSharePost;
  final VoidCallback onRepostPost;
  final VoidCallback onFollowUnfollowUser;
  final VoidCallback checkLikeList;
  final VoidCallback onOtherProfile;
  final VoidCallback onNavigate;
  final VoidCallback? onRefresh;

  const CommonPostView({
    Key? key,
    required this.data,
    required this.index,
    required this.isLastIndex,
    required this.isInView,
    required this.onSelect,
    required this.onComment,
    required this.onLike,
    required this.onSharePost,
    required this.onRepostPost,
    required this.onFollowUnfollowUser,
    required this.checkLikeList,
    required this.onOtherProfile,
    required this.onNavigate,
    this.onRefresh,
  }) : super(key: key);

  @override
  State<CommonPostView> createState() => _CommonPostViewState();
}

class _CommonPostViewState extends State<CommonPostView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isLastIndex ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.data.isLast) ...[
            const Gap(8),
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Center(
                  child: Text(
                    "the end",
                    textAlign: TextAlign.center,
                    style: context.textTheme.headlineLarge?.copyWith(
                        fontSize: 14, color: context.colorScheme.primary),
                  ),
                ),
                InkWell(
                  //  onTap:widget.onRefresh,
                  onTap: () {
                    context.read<FeedProvider>().getPostList(lastId: "");
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: AppColor.lightCard,
                        borderRadius: BorderRadius.circular(100)),
                    child: AppImage.circleAsset(
                      AppImages.refresh,
                      size: 12,
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ] 
          else ...[
            InkWell(
              onTap: widget.onOtherProfile,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppImage.circleNetwork(
                      "${Singletons.I.environment.config.imageUrl}${(widget.data.businessName ?? "").isEmpty ? widget.data.userImage : widget.data.businessImage}",
                      size: 45,
                      fit: BoxFit.cover,
                    ),
                    const Gap(8),
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          (widget.data.businessName
                                                      .isNullOrEmpty
                                                  ? widget.data.userName
                                                  : widget.data.businessName) ??
                                              "",
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontSize: 14,
                                                  color: context.colorScheme
                                                      .onSurfaceVariant,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                        const Gap(8),
                                        if (!widget
                                            .data.businessId.isNullOrEmpty) ...[
                                          if (widget.data.businessIsApprove ==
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
                                        ]
                                      ],
                                    ),
                                    if (widget
                                        .data.businessId.isNullOrEmpty) ...[
                                      const Gap(4),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            S.current.titleTrustLevel,
                                            style: context.textTheme.titleMedium
                                                ?.copyWith(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w400),
                                          ),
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
                                            rating: widget.data.trust ?? 0.0,
                                          ),
                                        ],
                                      ),
                                      const Gap(7),
                                    ]
                                  ],
                                ),
                              ),
                              if (widget.data.userId !=
                                  Singletons.I.pref.userData!.id)
                                InkWell(
                                  onTap: widget.onFollowUnfollowUser,
                                  child: CircleAvatar(
                                      radius: 16,
                                      backgroundColor: isUserBusinessFollow()
                                          ? AppColor.green
                                          : context.colorScheme.primary,
                                      child: isUserBusinessFollow()
                                          ? const AppImage.squareAsset(
                                              AppImages.iconUserRight,
                                              color: AppColor.white,
                                              fit: BoxFit.cover,
                                              size: 18,
                                            )
                                          : const AppImage.squareAsset(
                                              AppImages.iconUserAdd,
                                              color: AppColor.white,
                                              fit: BoxFit.cover,
                                              size: 18,
                                            )),
                                ),
                              Container(
                                width: 40,
                                height: 45,
                                alignment: Alignment.center,
                                child: Theme(
                                  data: ThemeData.from(
                                      useMaterial3: false,
                                      colorScheme: context.colorScheme),
                                  child: PopupMenuButton<PopupMenuData>(
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                    // offset: Offset(0,10),
                                    // elevation: 10,
                                    icon: IconButton(
                                      onPressed: null,
                                      icon: AppImage.asset(
                                        AppImages.menuIcon,
                                        color: context.colorScheme.onSecondary,
                                        height: 16,
                                        width: 16,
                                      ),
                                    ),
                                    onSelected: widget.onSelect,
                                    itemBuilder: (ctx) {
                                      return [
                                        if (Singletons.I.pref.userData?.id !=
                                            widget.data.userId)
                                          PopupMenuItem(
                                            enabled: true,
                                            // padding: EdgeInsets.zero,
                                            value: PopupMenuData(
                                                name: S.current.report, id: 1),
                                            child: Column(
                                              children: [
                                                Text(
                                                  S.current.report,
                                                  style: context
                                                      .textTheme.labelLarge
                                                      ?.copyWith(
                                                          fontSize: 14,
                                                          color: context
                                                              .colorScheme
                                                              .onSurfaceVariant,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (Singletons.I.pref.userData?.id ==
                                            widget.data.userId)
                                          PopupMenuItem(
                                            enabled: true,
                                            value: PopupMenuData(
                                                name: S.current.edit, id: 2),
                                            child: Column(
                                              children: [
                                                Text(
                                                  S.current.edit,
                                                  style: context
                                                      .textTheme.labelLarge
                                                      ?.copyWith(
                                                          fontSize: 14,
                                                          color: context
                                                              .colorScheme
                                                              .onSurfaceVariant,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (Singletons.I.pref.userData?.id ==
                                            widget.data.userId)
                                          PopupMenuItem(
                                            enabled: true,
                                            value: PopupMenuData(
                                                name: S.current.delete, id: 3),
                                            child: Column(
                                              children: [
                                                Text(
                                                  S.of(context).delete,
                                                  style: context
                                                      .textTheme.labelLarge
                                                      ?.copyWith(
                                                          fontSize: 14,
                                                          color: context
                                                              .colorScheme
                                                              .onSurfaceVariant,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ];
                                    },
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            // crossAxisAlignment: CrossAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              AppImage.asset(
                                widget.data.visibility == 0
                                    ? AppImages.iconEarth
                                    : AppImages.iconLock,
                                color: context.colorScheme.tertiary,
                                height: 12,
                                width: 12,
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    if ((widget.data.address ?? [])
                                        .isNotEmpty) ...[
                                      if ((widget.data.address?.first
                                                  .physicalAddress ??
                                              widget.data.address?.first.name ??
                                              "")
                                          .isNotEmpty) ...[
                                        Flexible(
                                          child: InkWell(
                                            onTap: widget.onNavigate,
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
                                                    widget.data.address?.first
                                                            .physicalAddress ??
                                                        widget.data.address
                                                            ?.first.name ??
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
                                    ] else if ((widget.data.physicalAddress ??
                                            "")
                                        .isNotEmpty) ...[
                                      Flexible(
                                        child: InkWell(
                                          onTap: widget.onNavigate,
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
                                                  widget.data.physicalAddress ??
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
                                                              FontWeight.w400),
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
                                    Text(
                                      getLastMessageTime(DateTime.parse(
                                          widget.data.createdAt ??
                                              DateTime.now().toString())),
                                      style: context.textTheme.titleMedium
                                          ?.copyWith(
                                              fontSize: 12,
                                              color:
                                                  context.colorScheme.tertiary,
                                              fontWeight: FontWeight.w400),
                                      overflow: TextOverflow.visible,
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if ((widget.data.title ?? "").isNotEmpty) ...[
                        Text(
                          widget.data.title ?? "",
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 15,
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w700),
                        ),
                      ],
                      if ((widget.data.description ?? "").isNotEmpty) ...[
                        const Gap(5),
                        Linkify(
                          onOpen: openLink,
                          text: widget.data.description ?? "",
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 14,
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500),
                        ),
                        /*Text(
                        widget.data.description ?? "",
                        style: context.textTheme.bodyLarge?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                      ),*/
                      ],
                      const Gap(10),
                    ],
                  ),
                ),
                if (!widget.data.image.isNullOrEmpty ||
                    !widget.data.video.isNullOrEmpty)
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.522,
                          width: double.infinity,
                          child: PageView.builder(
                            itemCount: widget.data.image!.length +
                                widget.data.video!.length,
                            onPageChanged: (value) {
                              setState(() {
                                currentIndex = value;
                              });
                            },
                            itemBuilder: (context, index) {
                              String extensionName = "";
                              if (index < widget.data.image!.length) {
                                extensionName =
                                    widget.data.image?[index].split(".").last ??
                                        "";
                              } else {
                                extensionName = widget
                                        .data
                                        .video?[(widget.data.image?.length ??
                                                    0) !=
                                                0
                                            ? index - widget.data.image!.length
                                            : index]
                                        .video
                                        .split(".")
                                        .last ??
                                    "";
                              }
                              if (extensionName.toLowerCase() == "png" ||
                                  extensionName.toLowerCase() == "webp" ||
                                  extensionName.toLowerCase() == "jpeg" ||
                                  extensionName.toLowerCase() == "jpg") {
                                return InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                            builder: (context) => OpenImage(
                                                  userImage:
                                                      "${Singletons.I.environment.config.postImageVideo}${widget.data.image?[index]}",
                                                  isSocialPost: true,
                                                )));
                                  },
                                  child:

                                      //  AppImage.network(
                                      //   "${Singletons.I.environment.config.postImageVideo}${widget.data.image?[index]}",
                                      //   fit: BoxFit.cover,
                                      // ),

                                      CachedNetworkImage(
                                    imageUrl:
                                        "${Singletons.I.environment.config.postImageVideo}${widget.data.image?[index]}",
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              } else if (extensionName == "mpg" ||
                                  extensionName == "m4v" ||
                                  extensionName == "mkv" ||
                                  extensionName == "webm" ||
                                  extensionName == "mov" ||
                                  extensionName == "avi" ||
                                  extensionName == "mp4") {
                                return VideoWidget(
                                  play: widget.isInView,
                                  videoResponse: (widget.data.video ?? [])[
                                      (widget.data.image?.length ?? 0) != 0
                                          ? index - widget.data.image!.length
                                          : index],
                                  // videoResponse: VideoResponse(thumbnail: photoVideo.thumbnail ?? "", video: photoVideo.imageOrVideoPath),
                                  id: widget.data.id!.toString(),
                                  baseUrlPath: Singletons
                                      .I.environment.config.postImageVideo,
                                );
                              }
                            },
                          ),
                        ),
                      ),
                      if ((!widget.data.image.isNullOrEmpty ||
                              !widget.data.video.isNullOrEmpty) &&
                          ((widget.data.image ?? []).length +
                                  (widget.data.video ?? []).length) >=
                              2) ...[
                        Container(
                          padding: const EdgeInsets.all(8),
                          alignment: Alignment.centerRight,
                          child: Text(
                            "${currentIndex + 1}/${widget.data.image!.length + widget.data.video!.length}",
                            style: context.textTheme.labelMedium
                                ?.copyWith(color: AppColor.white),
                          ),
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.522,
                          width: double.infinity,
                          alignment: Alignment.bottomCenter,
                          padding: const EdgeInsets.only(bottom: 8),
                          child: DotsIndicator.circle(
                              selectedRadius: 4,
                              itemCount: widget.data.image!.length +
                                  widget.data.video!.length,
                              selectedIndex: currentIndex),
                        ),
                      ],
                    ],
                  ),
                if ((widget.data.video ?? []).isEmpty &&
                    (widget.data.image ?? []).isEmpty) ...[
                  const Gap(12),
                  const Divider(),
                  const Gap(12),
                ],
                if ((((widget.data.totalLikes ?? 0) +
                        (widget.data.totalComments ?? 0) +
                        (widget.data.repostCount) +
                        (widget.data.viewCount))) >=
                    (Singletons.I.pref.limitationData?.personalFeed
                            ?.maxPostCount ??
                        0)) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: widget.checkLikeList,
                          child: Row(
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                      color: AppColor.lightCard,
                                      borderRadius: BorderRadius.circular(120)),
                                  child: const AppImage.asset(
                                    AppImages.likeFillIcon,
                                    height: 10,
                                  )),
                              const Gap(8),
                              Text(
                                widget.data.totalLikes.toString(),
                                style: context.textTheme.bodyLarge?.copyWith(
                                  fontSize: 12,
                                  color: context.colorScheme.tertiary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),

                        /// Comments Section
                        if (widget.data.isComment == 1)
                          InkWell(
                            onTap: widget.onComment,
                            child: Row(
                              children: [
                                Text(
                                  widget.data.totalComments.toString(),
                                  style: context.textTheme.bodyLarge?.copyWith(
                                      fontSize: 12,
                                      color: context.colorScheme.tertiary,
                                      fontWeight: FontWeight.w500),
                                ),
                                const Gap(8),
                                Text(
                                  (widget.data.totalComments ?? 0) > 1
                                      ? "comments"
                                      : "comment",
                                  style: context.textTheme.bodyLarge?.copyWith(
                                      fontSize: 12,
                                      color: context.colorScheme.tertiary,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),

                        const Gap(14),

                        /// Repost Section
                        Text(
                          widget.data.repostCount.toString(),
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.tertiary,
                              fontWeight: FontWeight.w500),
                        ),
                        const Gap(8),
                        Text(
                          (widget.data.repostCount) > 1 ? "reposts" : "repost",
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.tertiary,
                              fontWeight: FontWeight.w500),
                        ),
                        const Gap(14),

                        /// View Section
                        Text(
                          widget.data.viewCount.toString(),
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.tertiary,
                              fontWeight: FontWeight.w500),
                        ),
                        const Gap(8),
                        Text(
                          (widget.data.viewCount) > 1 ? "views" : "view",
                          style: context.textTheme.bodyLarge?.copyWith(
                              fontSize: 12,
                              color: context.colorScheme.tertiary,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  const Gap(8),
                  const Divider(),
                  const Gap(8),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: widget.onLike,
                        child: Row(
                          children: [
                            AppImage.asset(widget.data.isLike == 1
                                ? AppImages.likeFillIcon
                                : AppImages.likeIcon),
                            const Gap(6),
                            Text("like",
                                style: context.textTheme.bodyLarge?.copyWith(
                                    fontSize: 12,
                                    color: context.colorScheme.tertiary,
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      const Gap(12),
                      if (widget.data.isComment == 1)
                        InkWell(
                          onTap: widget.onComment,
                          child: Row(
                            children: [
                              AppImage.asset(
                                AppImages.comment,
                                color: context.colorScheme.tertiary,
                              ),
                              const Gap(6),
                              Text(
                                "comment",
                                style: context.textTheme.bodyLarge?.copyWith(
                                    fontSize: 12,
                                    color: context.colorScheme.tertiary,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      const Gap(12),
                      if (widget.data.userId !=
                          Singletons.I.pref.userData!.id) ...[
                        InkWell(
                          onTap: widget.onRepostPost,
                          child: Row(
                            children: [
                              AppImage.asset(
                                AppImages.shareMessage,
                                color: context.colorScheme.tertiary,
                              ),
                              const Gap(5),
                              Text(
                                S.of(context).repost,
                                style: TextStyle(
                                    color: context.colorScheme.tertiary),
                              ),
                            ],
                          ),
                        ),
                        const Gap(12),
                      ],
                      InkWell(
                        onTap: widget.onSharePost,
                        child: Row(
                          children: [
                            AppImage.asset(
                              AppImages.share,
                              color: context.colorScheme.tertiary,
                            ),
                            const Gap(5),
                            Text(
                              S.of(context).share,
                              style: TextStyle(
                                  color: context.colorScheme.tertiary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (widget.data.isLoading) ...[
              const Gap(12),
              Center(
                  child: Text(
                "loading....",
                style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
              )),
              const Gap(12),
            ],
          ],
        ],
      ),
    );
  }

  bool isUserBusinessFollow() {
    if ((widget.data.businessName ?? "").isNotEmpty) {
      return widget.data.isFollowBusiness == 1;
    } else {
      return widget.data.isFollow == 1;
    }
  }
}
