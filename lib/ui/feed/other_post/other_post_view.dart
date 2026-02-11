import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/feed/comment_view/comment_view.dart';
import 'package:beemz/ui/feed/common_view/common_post_view.dart';
import 'package:beemz/ui/feed/common_view/repost_view.dart';
import 'package:beemz/ui/feed/create_post/create_post.dart';
import 'package:beemz/ui/feed/like_user_list/like_user_list.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tuple/tuple.dart';

import '../../main_view/main_view.dart';

part 'other_post_provider.dart';

class OtherPostView extends StatefulWidget {
  const OtherPostView({Key? key}) : super(key: key);

  static const String routeName = "/other_post_view";

  static Widget builder(BuildContext context) {
    var argument =
        ModalRoute.of(context)?.settings.arguments as OtherPostArgument;
    return ChangeNotifierProvider(
      create: (context) => OtherPostProvider(context, argument),
      child: const OtherPostView(),
    );
  }

  @override
  State<OtherPostView> createState() => _OtherPostViewState();
}

class _OtherPostViewState extends State<OtherPostView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CommonAppBar(onBackTap: (){
        // Navigator.of(context).pushReplacementNamed(MainView.routeName);
        Navigator.of(context).pop();
      },
          title: Text(
            // if(context.watch<OtherPostProvider>().isNotificaiton=true)...[
            //   (context.watch<OtherPostProvider>().getTitleName())
            // ]else...[
            //   (context.watch<OtherPostProvider>().getTitleName())
            // ]
            context.watch<OtherPostProvider>().isNotificaiton == false 
            ? (context.watch<OtherPostProvider>().getTitleName()) 
            : (S.of(context).textPost)

            )),
      body: Padding(
        padding: EdgeInsets.only(bottom: context.bottomPadding),
        child: Consumer<OtherPostProvider>(
          builder: (context, value, child) {
            return value.postList.isNotEmpty
                ? InViewNotifierList(
                    itemCount: value.postList.length,
                    scrollDirection: Axis.vertical,
                    initialInViewIds: const ['0'],
                    padding: const EdgeInsets.only(bottom: 16),
                    isInViewPortCondition: (double deltaTop, double deltaBottom,
                        double viewPortDimension) {
                      return deltaTop < (0.5 * viewPortDimension) &&
                          deltaBottom > (0.5 * viewPortDimension);
                    },
                    builder: (context, index) {
                      var data = value.postList[index];
                      return Column(
                        children: [
                          const Divider(
                            height: 5,
                            thickness: 5,
                            color: AppColor.lightGrey,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Column(
                              children: [
                                LayoutBuilder(
                                  builder: (BuildContext context,
                                      BoxConstraints constraints) {
                                    return InViewNotifierWidget(
                                      id: '$index',
                                      builder: (BuildContext context,
                                          bool isInView, Widget? child) {
                                        if (!mounted)
                                          return SizedBox(); // Check if the widget is mounted

                                        if (isInView) {
                                          context
                                              .read<OtherPostProvider>()
                                              .viewPost(index);
                                        }
                                        var isLastIndex = (index ==
                                            value.postList.length - 1);

                                        return (data.repost?.id.isNullOrEmpty ??
                                                true)
                                            ? CommonPostView(
                                                data: data,
                                                index: index,
                                                isInView: isInView,
                                                isLastIndex: isLastIndex,
                                                onSelect: (onSelected) async {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  await context
                                                      .read<OtherPostProvider>()
                                                      .selectAttachment(
                                                          id: onSelected.id,
                                                          postId: data.id ?? "",
                                                          index: index);
                                                },
                                                onComment: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .comment(index,
                                                          postData: data,
                                                          isRepost: false);
                                                },
                                                onLike: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .likeDislike(index);
                                                },
                                                onSharePost: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .sharePost(index);
                                                },
                                                onRepostPost: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .repost(index);
                                                },
                                                onFollowUnfollowUser: () {
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .followUnFollowPostUser(index);
                                                },
                                                checkLikeList: () {
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .checkLikeList(data);
                                                },
                                                onOtherProfile: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .pop();
                                                },
                                                onNavigate: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .navigateMap(data);
                                                },
                                              )
                                            : RepostView(
                                                data: data,
                                                index: index,
                                                isInView: isInView,
                                                isLastIndex: isLastIndex,
                                                onSelect: (onSelected) async {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  await context
                                                      .read<OtherPostProvider>()
                                                      .selectAttachment(
                                                          id: onSelected.id,
                                                          postId: data.id ?? "",
                                                          index: index);
                                                },
                                                onComment: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .comment(index,
                                                          postData: data,
                                                          isRepost: true);
                                                },
                                                onLike: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .likeDislike(index);
                                                },
                                                onSharePost: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .sharePost(index);
                                                },
                                                onRepostPost: () {},
                                                onFollowUnfollowUser: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .followUnFollowPostUser(index);
                                                },
                                                checkLikeList: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .checkLikeList(data);
                                                },
                                                onOtherProfile: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .pop();
                                                },
                                                onRepostUserProfile: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .viewOtherProfile(
                                                          data.repost?.userId ??
                                                              "");
                                                },
                                                onRepostShowContent: () {},
                                                onNavigate: () {
                                                  if (!mounted)
                                                    return; // Check if the widget is mounted
                                                  context
                                                      .read<OtherPostProvider>()
                                                      .navigateMap(data,
                                                          isFromRepost: true);
                                                },
                                              );
                                    
                                    
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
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
                        Text(
                          context.read<OtherPostProvider>().isLoading
                              ? context.read<OtherPostProvider>().loadingPostMsg
                              : S.of(context).postNotAvailable,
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
      ),
    );
  }
}
