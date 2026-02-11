import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:share_plus/share_plus.dart';

part 'live_provider.dart';

class LiveView extends StatefulWidget {
  const LiveView({Key? key}) : super(key: key);

  static const String routeName = "/live";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LiveProvider(context),
      child: const LiveView(),
    );
  }

  @override
  State<LiveView> createState() => _LiveViewState();
}

class _LiveViewState extends State<LiveView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: const AppImage.network(
              "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
              fit: BoxFit.cover,
            ),
          ),
          /* Padding(
            padding: const EdgeInsets.only(right: 10.0, bottom: 8),
            child: Row(
              // crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  //crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  // mainAxisSize: MainAxisSize.max,
                  children: [
                    InkWell(
                      onTap: () {
                        //context.read<FeedProvider>().likeDislike(index);
                      },
                      child: AppImage.asset(
                        AppImages.likeIcon,
                        color: context.colorScheme.surface,
                      ),
                    ),
                    Text(
                      "1.3k",
                      //context.watch<FeedProvider>().dummyData[index].likeCounter.toString(),
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surface),
                    ),
                    const Gap(15),
                    AppImage.asset(AppImages.comment, color: context.colorScheme.surface),
                    Text(
                      "20",
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surface),
                    ),
                    const Gap(15),
                    AppImage.asset(AppImages.share, color: context.colorScheme.surface),
                    Gap(10),
                  ],
                ),
              ],
            ),
          ),*/
          Positioned(
            top: 20,
            child: Padding(
              padding: const EdgeInsets.only(left: 24.0, top: 20),
              child: Row(
                children: [
                  const AppImage.circleNetwork(
                    "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
                    size: 45,
                    fit: BoxFit.cover,
                  ),
                  const Gap(8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Nensi",
                        style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.onPrimary),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppImage.asset(
                            AppImages.locationIcon,
                            color: context.colorScheme.background,
                            height: 12,
                          ),
                          const Gap(6),
                          Text(
                            "Location",
                            style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.onPrimary),
                          ),
                        ],
                      ),
                    ],
                  ),
                  //AppImage.asset(AppImages.menuIcon),
                ],
              ),
            ),
          ),
          Positioned(
            right: 30,
            top: 60,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: AppImage.asset(
                AppImages.btnCloseRed,
                color: context.colorScheme.onPrimary,
                height: 25,
                width: 25,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 24.0, bottom: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        //context.read<FeedProvider>().likeDislike(index);
                      },
                      child: AppImage.asset(
                        AppImages.likeFillIcon,
/*                          context.watch<FeedProvider>().dummyData[index].like
                            ? AppImages.likeFillIcon
                            : AppImages.likeIcon,*/
                        color: context.colorScheme.surface,
                        height: 25,
                        width: 25,
                      ),
                    ),
                    Text(
                      "1.3k",
                      //context.watch<FeedProvider>().dummyData[index].likeCounter.toString(),
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surface),
                    ),
                    const Gap(15),
                    AppImage.asset(AppImages.comment, color: context.colorScheme.surface),
                    Text(
                      "20",
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surface),
                    ),
                    const Gap(15),
                    InkWell(
                      onTap: () {
                        context.read<LiveProvider>().share();
                      },
                      child: AppImage.asset(
                        AppImages.share,
                        color: context.colorScheme.surface,
                      ),
                    ),
                    const Gap(10),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
