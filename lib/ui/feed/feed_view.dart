import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/feed/common_view/common_post_view.dart';
import 'package:beemz/ui/feed/common_view/repost_view.dart';
import 'package:beemz/ui/feed/create_post/create_post.dart';
import 'package:beemz/ui/feed/live_view/live_view.dart';
import 'package:beemz/ui/feed/my_post/my_post.dart';
import 'package:beemz/ui/feed/post_filtter/post_filter.dart';
import 'package:beemz/ui/filter/filter_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/ui/splash_screen/sample_json_data.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:video_compress_v2/video_compress_v2.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import '../../main.dart';
import '../other_profile/other_profile_view.dart';
import 'comment_view/comment_view.dart';
import 'like_user_list/like_user_list.dart';
import 'other_post/other_post_view.dart';
import 'package:http/http.dart' as http;

part 'feed_provider.dart';

class FeedView extends StatefulWidget {
  const FeedView({Key? key}) : super(key: key);
  static const String routeName = "/feed_view";

  static Widget builder(BuildContext context) {
    var argument =
        (ModalRoute.of(context)?.settings.arguments ?? false) as bool?;
    return ChangeNotifierProvider(
      create: (context) =>
          FeedProvider(context, isFromProfile: argument ?? false),
      child: const FeedView(),
    );
  }

  @override
  State<FeedView> createState() => _FeedViewState();
}

class _FeedViewState extends State<FeedView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: context.read<FeedProvider>().openProfile,
          child: context.read<FeedProvider>().isFromProfile
              ? AppImage.asset(
                  AppImages.backArrow,
                  color: context.colorScheme.onSecondary,
                )
              : const AppImage.asset(AppImages.drawerMenu),
        ),
        title: Text(
          context.read<FeedProvider>().isFromProfile
              ? S.of(context).posts
              : S.of(context).titleMenu,
          style: context.textTheme.headlineLarge
              ?.copyWith(fontSize: 16, color: context.colorScheme.onSecondary),
        ),
        //isShowLeading: false,
        backgroundColor: context.colorScheme.onPrimary,
        actions: [
          if (!context.watch<FeedProvider>().isSearchEnable) ...[
            InkWell(
              onTap: () {
                context.read<FeedProvider>().disableSearch();
              },
              child: AppImage.asset(
                AppImages.search,
                color: context.colorScheme.onSecondary,
              ),
            ),
          ],
          //if (context.watch<FeedProvider>().postList.isNotEmpty && !context.read<FeedProvider>().isFilterApply) ...[
          const Gap(12),
          InkWell(
            onTap: () {
              context.read<FeedProvider>().openFilterView();
            },
            child: Center(
              child: Stack(
                children: [
                  AppImage.asset(
                    AppImages.filter,
                    color: context.colorScheme.tertiary,
                  ),
                  if (context.watch<FeedProvider>().isFilterApply) ...[
                    Positioned(
                      top: 0,
                      right: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                          padding: const EdgeInsetsDirectional.all(4),
                          color: context.colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          //],
          const Gap(12),
          InkWell(
            onTap: () {
              context.read<FeedProvider>().createPost(2);
            },
            child: AppImage.asset(
              AppImages.addIcon,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const Gap(12),
          InkWell(
            onTap: () {
              context.read<FeedProvider>().onTapNotification();
            },
            child: Center(
              child: Stack(
                children: [
                  const AppImage.asset(
                    AppImages.notificationBlackIcon,
                  ),
                  if (context.watch<FeedProvider>().notificationCount > 0) ...[
                    Positioned(
                        top: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: AppColor.red,
                          radius: 8,
                          child: Padding(
                            padding: const EdgeInsets.all(1),
                            child: Text(
                              setNotificationCount(context
                                  .watch<FeedProvider>()
                                  .notificationCount),
                              style: context.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: context.colorScheme.onPrimary,
                                  fontSize: setNotificationCount(context
                                                  .watch<FeedProvider>()
                                                  .notificationCount)
                                              .length >
                                          2
                                      ? 6
                                      : 8),
                            ),
                          ),
                        ))
                  ],
                ],
              ),
            ),
          ),
          const Gap(10),
        ],
        /*shape: const Border.fromBorderSide(
            BorderSide(width: 1, color: AppColor.colorGrey)),*/
      ),
      //drawer: const Drawer(),
      body: Column(
        children: [
          Expanded(
            child: Selector<FeedProvider,
                    Tuple2<List<SocialsData>, ScrollController>>(
                selector: (p0, p1) => Tuple2(p1.postList, p1.scrollController),
                builder: (context, value, child) => RefreshIndicator(
                      key: context.read<FeedProvider>().refreshKey,
                      // onRefresh: () => context
                      //     .read<FeedProvider>()
                      //     .getPostList(lastId: "",showLoader: false),
                      onRefresh: () => context
                          .read<FeedProvider>()
                          .onRefresh(showLoader: true, isRefreshShow: true),
                      // context
                      //     .read<FeedProvider>()
                      //     .onRefresh(showLoader: false),
                      child: PostView(
                        postList: value.item1,
                        scrollController: value.item2,
                      ),
                    )
                ),
          ),
        ],
      ),
    );
  }
}

class PostView extends StatefulWidget {
  final List<SocialsData> postList;
  final ScrollController scrollController;

  const PostView(
      {Key? key, required this.postList, required this.scrollController})
      : super(key: key);

  @override
  State<PostView> createState() => _PostViewState();
}

class _PostViewState extends State<PostView> {
  late SharedPreferences prefs;

  @override
  void initState() {
    callSharedPref();
    super.initState();
  }

  callSharedPref() async {
    prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('key');

    if (jsonString != null) {
      List<dynamic> jsonDataList = jsonDecode(jsonString);
      List<SocialsData> socialsDataList = jsonDataList.map((jsonObject) {
        return SocialsData.fromJson(jsonObject);
      }).toList();

      setState(() {
        postData = socialsDataList;
      });
    } else {
      // postData =
      //     jsonDataList.map((data) => SocialsData.fromJson(data)).toList();
    }
  }

  bool _buttonEnabled = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<FeedProvider>(
      builder: (context, value, child) {
        return SafeArea(
          child: Column(
            children: [
              const Divider(
                height: 5,
                thickness: 5,
                color: AppColor.lightGrey,
              ),
              if (context.watch<FeedProvider>().isSearchEnable) ...[
                const Gap(12),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        child: TextField(
                          controller:
                              context.watch<FeedProvider>().searchController,
                          textInputAction: TextInputAction.search,
                          onChanged: (value) {},
                          onSubmitted: (value) {
                            context
                                .read<FeedProvider>()
                                .getPostList(lastId: "");
                          },
                          decoration: InputDecoration(
                            hintText: S.of(context).hintSearch,
                            contentPadding: EdgeInsetsDirectional.zero,
                            prefixIcon: const AppImage.asset(
                              AppImages.search,
                              height: 2,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(6),
                    InkWell(
                      onTap: () {
                        context.read<FeedProvider>().disableSearch();
                      },
                      child: AppImage.asset(
                        AppImages.btnClose,
                        color: context.colorScheme.tertiary,
                        fit: BoxFit.cover,
                        width: 20,
                        height: 20,
                      ),
                    ),
                    const Gap(12),
                  ],
                ),
                const Gap(12),
                const Divider(
                  height: 5,
                  thickness: 5,
                  color: AppColor.lightGrey,
                ),
              ],
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        AppImage.circleNetwork(
                          Singletons.I.environment.config.imageUrl +
                              (Singletons.I.pref.isBusinessSelect
                                  ? (Singletons.I.pref.businessData?.image ??
                                      "")
                                  : (Singletons.I.pref.userData?.profilePic ??
                                      "")),
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                        const Gap(14),
                        Expanded(
                          child: TextFormField(
                            controller: context
                                .read<FeedProvider>()
                                .postTitleController,
                            autofocus: false,
                            decoration: InputDecoration(
                              hintText: "share something....",
                              hintStyle: context.textTheme.bodyMedium,
                              //border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(10)),
                              //enabledBorder: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(10)),
                              filled: true,
                              fillColor: AppColor.lightGrey,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(
                                    color: context.colorScheme.outline,
                                    width: 1),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(
                                    color: context.colorScheme.outline,
                                    width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(
                                    color: context.theme.primaryColor),
                              ),
                            ),
                          ),
                        ),
                        const Gap(12),
                        InkWell(
                          onTap: () {
                            context.read<FeedProvider>().pickImageVideo();
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              color: context.colorScheme.secondary,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: AppImage.asset(
                                AppImages.imageGallery,
                                color: context.colorScheme.primary,
                                height: 18,
                              ),
                            ),
                          ),
                        ),
                        const Gap(12),
                        InkWell(
                          onTap: () async {
                            if (!_buttonEnabled) {
                              setState(() {
                                _buttonEnabled = true;
                              });

                              context.read<FeedProvider>().createShortPost();
                              Future.delayed(const Duration(milliseconds: 2000),
                                  () {
                                setState(() {
                                  _buttonEnabled = false;
                                });
                              });
                              FocusScope.of(context).unfocus();
                            }
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              color: context.colorScheme.secondary,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: AppImage.asset(
                                AppImages.send,
                                color: context.colorScheme.primary,
                                height: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (context
                        .watch<FeedProvider>()
                        .media
                        .isNullOrNotEmpty) ...[
                      const Gap(20),
                      SizedBox(
                        height: 80,
                        width: double.infinity,
                        child: GridView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: context.watch<FeedProvider>().media.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 0.9),
                          itemBuilder: (context, index) {
                            MediaClass media =
                                context.watch<FeedProvider>().media[index];

                            return InkWell(
                              onTap: () {
                                openFile(media.imageOrVideoPath);
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    clipBehavior: Clip.hardEdge,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: context
                                              .colorScheme.surfaceVariant),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: media.postUploadType ==
                                              PostUploadType.video
                                          ? Image.file(
                                              height: 100,
                                              width: 100,
                                              File(media.thumbnail!),
                                              fit: BoxFit.fill)
                                          : Image.file(
                                              height: 100,
                                              width: 100,
                                              File(media.imageOrVideoPath),
                                              fit: BoxFit.cover,
                                            ),
                                    ),
                                  ),
                                  if (media.postUploadType ==
                                      PostUploadType.video)
                                    Center(
                                      child: Container(
                                        height: 20,
                                        width: 20,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: context.colorScheme.primary,
                                        ),
                                        child: const AppImage.asset(
                                          AppImages.playIcon,
                                          height: 10,
                                          width: 10,
                                        ),
                                      ),
                                    ),
                                  GestureDetector(
                                    onTap: () {
                                      context
                                          .read<FeedProvider>()
                                          .removeMedia(index);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Align(
                                        alignment: Alignment.topRight,
                                        child: ClipOval(
                                          child: Container(
                                            color:
                                                context.colorScheme.onSecondary,
                                            height: 18,
                                            width: 18,
                                            child: Icon(
                                              Icons.close,
                                              color:
                                                  context.colorScheme.onPrimary,
                                              size: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              value.postList.isNotEmpty
                  ? Expanded(
                      child: InViewNotifierList(
                        itemCount: value.postList.length,
                        scrollDirection: Axis.vertical,
                        controller: widget.scrollController,
                        initialInViewIds: const ['0'],
                        padding: const EdgeInsets.only(bottom: 16),
                        isInViewPortCondition: (double deltaTop,
                            double deltaBottom, double viewPortDimension) {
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
                                            try {
                                              if (context != null && mounted) {
                                                if (isInView) {
                                                  context
                                                      .read<FeedProvider>()
                                                      .viewPost(index);
                                                }
                                                var isLastIndex = (index ==
                                                    value.postList.length - 1);

                                                return (data.repost?.id
                                                            .isNullOrEmpty ??
                                                        true)
                                                    ? CommonPostView(
                                                        data: data,
                                                        index: index,
                                                        isInView: isInView,
                                                        isLastIndex:
                                                            isLastIndex,
                                                        onSelect:
                                                            (onSelected) async {
                                                          await context
                                                              .read<
                                                                  FeedProvider>()
                                                              .selectAttachment(
                                                                  id: onSelected
                                                                      .id,
                                                                  postId:
                                                                      data.id ??
                                                                          "",
                                                                  index: index);
                                                        },
                                                        onComment: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .comment(index,
                                                                  postData:
                                                                      data,
                                                                  isRepost:
                                                                      false);
                                                        },
                                                        onLike: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .likeDislike(
                                                                  index);
                                                        },
                                                        onSharePost: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .sharePost(index);
                                                        },
                                                        onRepostPost: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .repost(index);
                                                        },
                                                        onFollowUnfollowUser:
                                                            () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .followUnFollowPostUser(
                                                                  index);
                                                        },
                                                        checkLikeList: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .checkLikeList(
                                                                  data);
                                                        },
                                                        onRefresh: () {},
                                                        onOtherProfile: () {
                                                          // context.read<FeedProvider>().viewOtherProfile(data.userId ?? "");
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .viewOtherProfile(
                                                                data.businessId ??
                                                                    data.userId ??
                                                                    "",
                                                                isBusiness:
                                                                    (data.businessId ??
                                                                            "")
                                                                        .isNotEmpty,
                                                              );
                                                        },
                                                        onNavigate: () {
                                                          /*context.read<FeedProvider>().navigateMap(data.address?.first.location?.coordinates.first ?? 0.0,
                                                            data.address?.first.location?.coordinates.last ?? 0.0);*/
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .navigateMap(
                                                                  data);
                                                        },
                                                      )
                                                    : RepostView(
                                                        data: data,
                                                        index: index,
                                                        isInView: isInView,
                                                        isLastIndex:
                                                            isLastIndex,
                                                        onSelect:
                                                            (onSelected) async {
                                                          await context
                                                              .read<
                                                                  FeedProvider>()
                                                              .selectAttachment(
                                                                  id: onSelected
                                                                      .id,
                                                                  postId:
                                                                      data.id ??
                                                                          "",
                                                                  index: index);
                                                        },
                                                        onComment: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .comment(index,
                                                                  postData:
                                                                      data,
                                                                  isRepost:
                                                                      true);
                                                        },
                                                        onLike: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .likeDislike(
                                                                  index);
                                                        },
                                                        onSharePost: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .sharePost(index);
                                                        },
                                                        onRepostPost: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .repost(index);
                                                        },
                                                        onFollowUnfollowUser:
                                                            () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .followUnFollowPostUser(
                                                                  index);
                                                        },
                                                        checkLikeList: () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .checkLikeList(
                                                                  data);
                                                        },
                                                        onOtherProfile: () {
                                                          // context.read<FeedProvider>().viewOtherProfile(data.userId ?? "");
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .viewOtherProfile(
                                                                data.businessId ??
                                                                    data.userId ??
                                                                    "",
                                                                isBusiness:
                                                                    (data.businessId ??
                                                                            "")
                                                                        .isNotEmpty,
                                                              );
                                                        },
                                                        onRepostUserProfile:
                                                            () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .viewOtherProfile(data
                                                                      .repost
                                                                      ?.userId ??
                                                                  "");
                                                        },
                                                        onRepostShowContent:
                                                            () {
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .viewRepostContent(
                                                                  data.repost
                                                                          ?.id ??
                                                                      "");
                                                        },
                                                        onNavigate: () {
                                                          //   Log.success("info ttttttttttttttttttttttttttt==> ${data.repost?.repostAddress?.first.location?.coordinates}");
                                                          context
                                                              .read<
                                                                  FeedProvider>()
                                                              .navigateMap(data,
                                                                  isFromRepost:
                                                                      true);
                                                        },
                                                      );
                                              }
                                            } catch (e, stackTrace) {
                                              print('Error occurred: $e');
                                              print('Stack trace: $stackTrace');
                                            }
                                            return SizedBox(); // Return an empty widget or a placeholder widget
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
                      ),
                    )
                  : SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: const Center(
                          child: CircularProgressIndicator.adaptive()))
            ],
          ),
        );
      },
    );
  }
}

///String view
class StreamingView extends StatefulWidget {
  const StreamingView({Key? key}) : super(key: key);

  @override
  State<StreamingView> createState() => _StreamingViewState();
}

class _StreamingViewState extends State<StreamingView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: context.watch<FeedProvider>().streamData.length,
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Material(
                child: InkWell(
                  onTap: () {
                    // context.read<FeedProvider>().moveLive();
                    Navigator.of(context).pushNamed(LiveView.routeName);
                  },
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    child: AppImage.network(
                      context.watch<FeedProvider>().streamData[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 60,
                child: Padding(
                  padding: const EdgeInsets.only(right: 15.0, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {
                              // context.read<FeedProvider>().likeDislike(index);
                            },
                            child: AppImage.asset(
                              AppImages
                                  .likeFillIcon /*ontext.watch<FeedProvider>().streamData[index].like ? AppImages.likeFillIcon : AppImages.likeIcon*/,
                              color: context.colorScheme.surface,
                            ),
                          ),
                          Text(
                            /*context.watch<FeedProvider>().streamData[index].likeCounter.toString()*/
                            "0",
                            style: context.textTheme.labelMedium
                                ?.copyWith(color: context.colorScheme.surface),
                          ),
                          const Gap(15),
                          AppImage.asset(AppImages.comment,
                              color: context.colorScheme.surface),
                          Text(
                            "20",
                            style: context.textTheme.labelMedium
                                ?.copyWith(color: context.colorScheme.surface),
                          ),
                          const Gap(15),
                          AppImage.asset(AppImages.share,
                              color: context.colorScheme.surface),
                          const Gap(10),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                child: Padding(
                  padding: const EdgeInsets.only(left: 24.0, bottom: 24),
                  child: Row(
                    children: [
                      const AppImage.circleNetwork(
                        "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
                        size: 40,
                        fit: BoxFit.cover,
                      ),
                      const Gap(8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Nensi",
                            style: context.textTheme.titleMedium?.copyWith(
                                color: context.colorScheme.onPrimary),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              AppImage.asset(
                                AppImages.locationIcon,
                                color: context.colorScheme.background,
                                height: 12,
                              ),
                              const Gap(4),
                              Text(
                                "Location",
                                style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.colorScheme.onPrimary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Positioned(
                bottom: 10,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.only(right: 24.0, bottom: 24),
                  child: AppImage.asset(AppImages.menuIcon),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
