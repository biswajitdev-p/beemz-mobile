import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/feed/common_view/common_post_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class UserPostView extends StatelessWidget {
  const UserPostView({super.key});

  static String routeName = "/userPostView";

  static Widget builder(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as String?;

    return ChangeNotifierProvider(
      create: (context) => FeedProvider(context, postId: args,isFromProfile: false),
      child: const UserPostView(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CommonAppBar(
        title: const Text(""),
      ),
      body: Consumer<FeedProvider>(
        builder: (context, value, child) {
          return value.postList.isNotEmpty
              ? SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                        start: 24, end: 24, top: 30),
                    child: CommonPostView(
                      data: context.watch<FeedProvider>().postList[0],
                      index: 0,
                      isInView: true,
                      isLastIndex: false,
                      onSelect: (onSelected) async {
                        /*await context.read<FeedProvider>().selectAttachment(
                  id: onSelected.id, postId: context.read<FeedProvider>().postList[0].id ?? "", index: index);*/
                      },
                      onComment: () {
                        context.read<FeedProvider>().comment(0);
                      },
                      onLike: () {
                        context.read<FeedProvider>().likeDislike(0);
                      },
                      onSharePost: () {
                        context.read<FeedProvider>().sharePost(0);
                      },
                      onRepostPost: () {
                        context.read<FeedProvider>().repost(0);
                      },
                      onFollowUnfollowUser: () {},
                      checkLikeList: () {},
                      onOtherProfile: () {}, onNavigate: () {  },
                    ),
                  ),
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
                      Text(
                        S.of(context).postNotAvailable,
                        style: context.textTheme.titleLarge?.copyWith(
                            fontSize: 16,
                            color: context.colorScheme.primary,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
