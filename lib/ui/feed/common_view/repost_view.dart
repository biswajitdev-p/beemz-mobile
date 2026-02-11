import 'package:beemz/common/moment_time.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/feed/common_view/video_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/widgets/dots_indicator.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class RepostView extends StatefulWidget {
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
  final VoidCallback onOtherProfile;
  final VoidCallback checkLikeList;
  final VoidCallback onRepostUserProfile;
  final VoidCallback onRepostShowContent;
  final VoidCallback onNavigate;

  const RepostView({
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
    required this.onOtherProfile,
    required this.checkLikeList,
    required this.onRepostUserProfile,
    required this.onRepostShowContent,
    required this.onNavigate,
  }) : super(key: key);

  @override
  State<RepostView> createState() => _RepostViewState();
}

class _RepostViewState extends State<RepostView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

  //  Log.error("widget.data.businessId :${widget.data.businessId} , ${widget.data.businessIsApprove}");

    return Padding(
      padding: EdgeInsets.only(bottom: widget.isLastIndex ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: widget.onOtherProfile,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColor.transparent,
                    child: AppImage.circleNetwork(
                      "${Singletons.I.environment.config.imageUrl}${widget.data.userImage}",
                      size: 45,
                      fit: BoxFit.cover,
                    ),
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
                                        (widget.data.businessName.isNullOrEmpty
                                                ? widget.data.userName
                                                : widget.data.businessName) ??
                                            "",
                                        style: context.textTheme.titleMedium?.copyWith(
                                            fontSize: 14,
                                            color: context.colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      const Gap(8),
                                      if (!widget.data.businessId.isNullOrEmpty) ...[
                                        if (widget.data.businessIsApprove == 1) ...[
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
                                  if (widget.data.businessId.isNullOrEmpty) ...[
                                    const Gap(4),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          S.current.titleTrustLevel,
                                          style:
                                              context.textTheme.titleMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                                        ),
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
                                          rating: widget.data.trust ?? 0.0,
                                        ),
                                      ],
                                    ),
                                    const Gap(7),
                                  ]
                                ],
                              ),
                            ),
                            if (widget.data.userId != Singletons.I.pref.userData!.id)
                              InkWell(
                                onTap: widget.onFollowUnfollowUser,
                                child: CircleAvatar(
                                    radius: 16,
                                    backgroundColor: widget.data.isFollow == 0 ? context.colorScheme.primary : AppColor.green,
                                    child: widget.data.isFollow == 0
                                        ? const AppImage.squareAsset(
                                            AppImages.iconUserAdd,
                                            color: AppColor.white,
                                            fit: BoxFit.cover,
                                            size: 18,
                                          )
                                        : const AppImage.squareAsset(
                                            AppImages.iconUserRight,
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
                                data: ThemeData.from(useMaterial3: false, colorScheme: context.colorScheme),
                                child: PopupMenuButton<PopupMenuData>(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  // offset: Offset(0,10),
                                  // elevation: 10,
                                  icon: IconButton(
                                    onPressed: null,
                                    icon: Container(
                                      // color: Colors.orange,
                                      child: AppImage.asset(
                                        AppImages.menuIcon,
                                        color: context.colorScheme.onSecondary,
                                        height: 16,
                                        width: 16,
                                      ),
                                    ),
                                  ),
                                  onSelected: widget.onSelect,
                                  itemBuilder: (ctx) {
                                    return [
                                      if (Singletons.I.pref.userData?.id != widget.data.userId)
                                        PopupMenuItem(
                                          enabled: true,
                                          value: PopupMenuData(name: S.current.report, id: 1),
                                          child: Column(
                                            children: [
                                              Text(
                                                S.current.report,
                                                style: context.textTheme.labelLarge?.copyWith(
                                                    fontSize: 14,
                                                    color: context.colorScheme.onSurfaceVariant,
                                                    fontWeight: FontWeight.w600),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (Singletons.I.pref.userData?.id == widget.data.userId)
                                        PopupMenuItem(
                                          enabled: true,
                                          value: PopupMenuData(name: S.current.edit, id: 2),
                                          child: Column(
                                            children: [
                                              Text(
                                                S.current.edit,
                                                style: context.textTheme.labelLarge?.copyWith(
                                                    fontSize: 14,
                                                    color: context.colorScheme.onSurfaceVariant,
                                                    fontWeight: FontWeight.w600),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (Singletons.I.pref.userData?.id == widget.data.userId)
                                        PopupMenuItem(
                                          enabled: true,
                                          value: PopupMenuData(name: S.current.delete, id: 3),
                                          child: Column(
                                            children: [
                                              Text(
                                                S.of(context).delete,
                                                style: context.textTheme.labelLarge?.copyWith(
                                                    fontSize: 14,
                                                    color: context.colorScheme.onSurfaceVariant,
                                                    fontWeight: FontWeight.w600),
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
                        /*      Row(
                          // crossAxisAlignment: CrossAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            AppImage.asset(
                              AppImages.iconEarth,
                              color: context.colorScheme.tertiary,
                              height: 12,
                            ),
                            const Gap(4),
                            AppImage.asset(
                              AppImages.locationIcon,
                              color: context.colorScheme.tertiary,
                              height: 12,
                            ),
                            const Gap(4),
                            Text(
                              widget.data.address?.first.name ?? "",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: context.textTheme.titleMedium?.copyWith(
                                  fontSize: 12,
                                  color: context.colorScheme.tertiary,
                                  fontWeight: FontWeight.w400),
                            ),
                            // const Gap(6),
                            const Text(
                              ' • ',
                              overflow: TextOverflow.clip,
                            ),
                            // const Gap(4),
                            Text(
                              DateFormat("hh:mm").format(DateTime.parse(
                                  widget.data.createdAt ??
                                      DateTime.now().toString())),
                              style: context.textTheme.titleMedium?.copyWith(
                                  fontSize: 12,
                                  color: context.colorScheme.tertiary,
                                  fontWeight: FontWeight.w400),
                              overflow: TextOverflow.clip,
                            ),
                          ],
                        )*/
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if ((widget.data.description ?? "").isNotEmpty) ...[
            const Gap(5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Linkify(
                onOpen: openLink,
                text: widget.data.description ?? "",
                style: context.textTheme.bodyLarge
                    ?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
              ),
              /*Text(
                widget.data.description ?? "",
                style: context.textTheme.bodyLarge?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
              ),*/
            ),
          ],
          const Gap(12),

          ///for repost
          Container(
            // padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: AppColor.white,
              /* boxShadow: const [
                BoxShadow(
                  color: AppColor.grey,
                  offset: Offset(0.0, 1.0), //(x,y)
                  blurRadius: 6.0,
                ),
              ],*/
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!widget.data.repost!.image.isNullOrEmpty || !widget.data.repost!.video.isNullOrEmpty)
                  Stack(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.372,
                        width: double.infinity,
                        child: PageView.builder(
                          allowImplicitScrolling: true,
                          itemCount: (widget.data.repost?.image?.length ?? 0) + (widget.data.repost?.video?.length ?? 0),
                          onPageChanged: (value) {
                            setState(() {
                              currentIndex = value;
                            });
                          },
                          itemBuilder: (context, index) {
                          //  print("widget.data.repost?.image :: ${widget.data.repost?.image}");
                            String extensionName = "";
                            if (index < widget.data.repost!.image!.length) {
                              extensionName = (widget.data.repost?.image?[index].split(".").last ?? "").toLowerCase();
                            } else {
                              extensionName = (widget
                                          .data
                                          .repost
                                          ?.video?[
                                              (widget.data.image?.length ?? 0) != 0 ? index - widget.data.image!.length : index]
                                          .video
                                          .split(".")
                                          .last ??
                                      "")
                                  .toLowerCase();
                            }
                            if (extensionName.toLowerCase() == "png" || extensionName.toLowerCase() == "jpeg" || extensionName.toLowerCase() == "jpg") {
                              return InkWell(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => OpenImage(
                                            userImage:
                                                "${Singletons.I.environment.config.postImageVideo}${widget.data.repost?.image![index]}",
                                            isSocialPost: true,
                                          )));
                                },
                                child: AppImage.network(
                                  "${Singletons.I.environment.config.postImageVideo}${widget.data.repost?.image![index]}",
                                  fit: BoxFit.cover,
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
                                videoResponse: (widget.data.repost?.video ??
                                    [])[(widget.data.image?.length ?? 0) != 0 ? index - widget.data.image!.length : index],
                                id: widget.data.id!.toString(),
                                baseUrlPath: Singletons.I.environment.config.postImageVideo,
                              );
                            }
                          },
                        ),
                      ),
                      if ((!widget.data.repost!.image.isNullOrEmpty && widget.data.repost!.image!.length > 1) ||
                          (!widget.data.repost!.video.isNullOrEmpty && widget.data.repost!.video!.length > 1)) ...[
                        Container(
                          padding: const EdgeInsets.all(8),
                          alignment: Alignment.centerRight,
                          child: Text(
                            "${currentIndex + 1}/${widget.data.repost!.image!.length + widget.data.repost!.video!.length}",
                            style: context.textTheme.labelMedium?.copyWith(color: AppColor.white),
                          ),
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.372,
                          width: double.infinity,
                          alignment: Alignment.bottomCenter,
                          padding: const EdgeInsets.only(bottom: 8),
                          child: DotsIndicator.circle(
                              selectedRadius: 4,
                              itemCount: widget.data.repost!.image!.length + widget.data.repost!.video!.length,
                              selectedIndex: currentIndex),
                        ),
                      ],
                    ],
                  ),
                Container(
                  color: AppColor.grey.withOpacity(0.2),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: widget.onRepostUserProfile,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColor.transparent,
                              child: AppImage.circleNetwork(
                                "${Singletons.I.environment.config.imageUrl}${widget.data.repost?.userImage}",
                                size: 45,
                                fit: BoxFit.cover,
                              ),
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
                                            Text(
                                              widget.data.repost?.fullName ?? "",
                                              style: context.textTheme.titleMedium?.copyWith(
                                                  fontSize: 14,
                                                  color: context.colorScheme.onSurfaceVariant,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Gap(4),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  S.current.titleTrustLevel,
                                                  style: context.textTheme.titleMedium
                                                      ?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                                                ),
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
                                                  rating: widget.data.repost?.averageTrust ?? 0.0,
                                                ),
                                              ],
                                            ),
                                            const Gap(7),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    // crossAxisAlignment: CrossAxisAlignment.end,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      AppImage.asset(
                                        widget.data.visibility == 0 ? AppImages.iconEarth : AppImages.iconLock,
                                        color: context.colorScheme.tertiary,
                                        height: 12,
                                      ),
                                      const Gap(4),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            if (widget.data.repost?.repostAddress != [] &&
                                                (widget.data.repost?.repostAddress).isNullOrNotEmpty &&
                                                (widget.data.repost?.repostAddress?.first.name ?? "").isNotEmpty) ...[
                                              Flexible(
                                                child: InkWell(
                                                  onTap: widget.onNavigate,
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      const Gap(4),
                                                      AppImage.asset(
                                                        AppImages.locationIcon,
                                                        color: context.colorScheme.tertiary,
                                                        height: 12,
                                                      ),
                                                      const Gap(4),
                                                      Flexible(
                                                        child: Text(
                                                          widget.data.repost?.repostAddress?.first.name ?? "",
                                                          overflow: TextOverflow.visible,
                                                          maxLines: 2,
                                                          style: context.textTheme.titleMedium?.copyWith(
                                                              fontSize: 12,
                                                              color: context.colorScheme.tertiary,
                                                              fontWeight: FontWeight.w400),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                            const Text(
                                              ' • ',
                                              overflow: TextOverflow.clip,
                                            ),
                                            Text(
                                              getLastMessageTime(
                                                  DateTime.parse(widget.data.createdAt ?? DateTime.now().toString())),
                                              style: context.textTheme.titleMedium?.copyWith(
                                                  fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w400),
                                              overflow: TextOverflow.clip,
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
                      InkWell(
                        onTap: widget.onRepostShowContent,
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if ((widget.data.repost?.title ?? "").isNotEmpty) ...[
                                const Gap(16),
                                Text(
                                  widget.data.repost?.title ?? "",
                                  style: context.textTheme.bodyLarge?.copyWith(
                                      fontSize: 15, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w700),
                                ),
                              ],
                              if ((widget.data.repost?.description ?? "").isNotEmpty) ...[
                                const Gap(5),
                                /*Text(
                                  widget.data.repost?.description ?? "",
                                  style: context.textTheme.bodyLarge
                                      ?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                                ),*/
                                Linkify(
                                  onOpen: openLink,
                                  text: widget.data.description ?? "",
                                  style: context.textTheme.bodyLarge?.copyWith(
                                      fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                                ),
                                const Gap(10),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Gap(12),
          if ((((widget.data.totalLikes ?? 0) +
                  (widget.data.totalComments ?? 0) +
                  (widget.data.repostCount) +
                  (widget.data.viewCount))) >=
              (Singletons.I.pref.limitationData?.personalFeed?.maxPostCount ?? 0)) ...[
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
                            decoration: BoxDecoration(color: AppColor.lightCard, borderRadius: BorderRadius.circular(120)),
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

                  InkWell(
                    onTap: widget.onComment,
                    child: Row(
                      children: [
                        Text(
                          widget.data.totalComments.toString(),
                          style: context.textTheme.bodyLarge
                              ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                        ),
                        const Gap(8),
                        Text(
                          (widget.data.totalComments ?? 0) > 1 ? "comments" : "comment",
                          style: context.textTheme.bodyLarge
                              ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  const Gap(14),

                  /// Repost Section
                  Text(
                    widget.data.repostCount.toString(),
                    style: context.textTheme.bodyLarge
                        ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                  ),
                  const Gap(8),
                  Text(
                    (widget.data.repostCount) > 1 ? "reposts" : "repost",
                    style: context.textTheme.bodyLarge
                        ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                  ),
                  const Gap(14),

                  /// View Section
                  Text(
                    widget.data.viewCount.toString(),
                    style: context.textTheme.bodyLarge
                        ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                  ),
                  const Gap(8),
                  Text(
                    (widget.data.viewCount) > 1 ? "views" : "view",
                    style: context.textTheme.bodyLarge
                        ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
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
                      AppImage.asset(widget.data.isLike == 1 ? AppImages.likeFillIcon : AppImages.likeIcon),
                      const Gap(6),
                      Text("like",
                          style: context.textTheme.bodyLarge
                              ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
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
                        style: context.textTheme.bodyLarge
                            ?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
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
                        style: TextStyle(color: context.colorScheme.tertiary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          /*Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: widget.onLike,
                  child: AppImage.asset(widget.data.isLike == 1 ? AppImages.likeFillIcon : AppImages.likeIcon),
                ),
                Text(widget.data.totalLikes.toString(),
                    style: context.textTheme.bodyLarge?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500)),
                const Gap(10),
                InkWell(
                  onTap: widget.onComment,
                  child: AppImage.asset(
                    AppImages.comment,
                    color: context.colorScheme.tertiary,
                  ),
                ),
                Text(
                  widget.data.totalComments.toString(),
                  style: context.textTheme.bodyLarge?.copyWith(fontSize: 12, color: context.colorScheme.tertiary, fontWeight: FontWeight.w500),
                ),
                const Gap(10),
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
                        style: TextStyle(color: context.colorScheme.tertiary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if ((widget.data.totalLikes ?? 0) > 0) ...[
            const Gap(4),
            InkWell(
              onTap: widget.checkLikeList,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 4.0),
                child: Text(
                  "${widget.data.totalLikes} likes",
                  style: context.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            )
          ]*/
        ],
      ),
    );
  }
}
