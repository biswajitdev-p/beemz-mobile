import 'dart:convert';
import 'dart:io';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/feed/comment_view/comment_view.dart';
import 'package:beemz/ui/feed/common_view/common_post_view.dart';
import 'package:beemz/ui/feed/create_post/create_post.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

part 'my_post_provider.dart';

class MyPostView extends StatefulWidget {
  const MyPostView({Key? key}) : super(key: key);
  static const String routeName = "/myPostView";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyPostViewProvider(context),
      child: const MyPostView(),
    );
  }

  @override
  State<MyPostView> createState() => _MyPostViewState();
}

class _MyPostViewState extends State<MyPostView> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: context.read<MyPostViewProvider>().refreshKey,
      onRefresh: context.read<MyPostViewProvider>().onRefresh,
      child: Scaffold(

          appBar: CommonAppBar(
            title: Text(
              S.of(context).myPost,
              style: context.textTheme.headlineLarge
                  ?.copyWith(fontSize: 20, color: context.colorScheme.surface),
            ),
          ),
          body: Consumer<MyPostViewProvider>(builder: (context, value, child) {
            return value.myPostList.isNotEmpty
                ? InViewNotifierList(
                    itemCount: value.myPostList.length,
                    scrollDirection: Axis.vertical,
                    initialInViewIds: const ['0'],
                    padding: EdgeInsets.only(
                        right: 20,
                        left: 20,
                        top: 20,
                        bottom: context.bottomPadding + 16),
                    isInViewPortCondition: (double deltaTop, double deltaBottom,
                        double viewPortDimension) {
                      return deltaTop < (0.5 * viewPortDimension) &&
                          deltaBottom > (0.5 * viewPortDimension);
                    },
                    builder: (context, index) {
                      return LayoutBuilder(
                        builder: (p0, p1) {
                          var isLastIndex =
                              (index == value.myPostList.length - 1);
                          return InViewNotifierWidget(
                              builder: (context, isInView, child) {
                                var data = value.myPostList[index];
                                if (!mounted)
                                  return SizedBox(); // Check if the widget is mounted

                                return CommonPostView(
                                  data: data,
                                  index: index,
                                  isInView: isInView,
                                  isLastIndex: isLastIndex,
                                  onSelect: (onSelected) async {
                                    if (!mounted)
                                      return; // Check if the widget is mounted
                                    await context
                                        .read<MyPostViewProvider>()
                                        .selectAttachment(
                                            id: onSelected.id,
                                            postId: data.id ?? "",
                                            index: index);
                                  },
                                  onComment: () {
                                    if (!mounted)
                                      return; // Check if the widget is mounted
                                    context
                                        .read<MyPostViewProvider>()
                                        .comment(index);
                                  },
                                  onLike: () {
                                    if (!mounted)
                                      return; // Check if the widget is mounted
                                    context
                                        .read<MyPostViewProvider>()
                                        .likeDislike(index);
                                  },
                                  onSharePost: () {
                                    if (!mounted)
                                      return; // Check if the widget is mounted
                                    context
                                        .read<MyPostViewProvider>()
                                        .sharePost(index);
                                  },
                                  onRepostPost: () {
                                    if (!mounted)
                                      return; // Check if the widget is mounted
                                    context
                                        .read<MyPostViewProvider>()
                                        .repost(index);
                                  },
                                  onFollowUnfollowUser: () {},
                                  checkLikeList: () {},
                                  onOtherProfile: () {},
                                  onNavigate: () {},
                                );
                              },
                              id: "$index");
                        },
                      );
                    },
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppImage.asset(
                          AppImages.noPost,
                          width: 135,
                          height: 135,
                          fit: BoxFit.cover,
                        ),
                        const Gap(16),
                        Text(S.of(context).postNotAvailable,
                            style: context.textTheme.titleLarge?.copyWith(
                                fontSize: 16,
                                color: context.colorScheme.primary,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  );
          })),
    );
  }
}
