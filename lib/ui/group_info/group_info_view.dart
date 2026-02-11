import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../group_details/group_details_view.dart';

part 'group_info_provider.dart';

class GroupInfoView extends StatefulWidget {
  const GroupInfoView({Key? key}) : super(key: key);

  static const String routeName = "/group_info_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GroupInfoProvider(context),
      child: const GroupInfoView(),
    );
  }

  @override
  State<GroupInfoView> createState() => _GroupInfoViewState();
}

class _GroupInfoViewState extends State<GroupInfoView>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    if (context.read<GroupInfoProvider>().tabController == null) {
      context.read<GroupInfoProvider>().initTabController(this);
    }
    return Scaffold(
      backgroundColor: AppColor.chatBackGround,
      appBar: CommonAppBar(
        actions: [
          InkWell(
              onTap: () {
                context.read<GroupInfoProvider>().onNext(context);
              },
              child: const AppImage.squareAsset(AppImages.editIcon)),
          PopupMenuButton(
            offset: const Offset(-25, 25),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              maxHeight: 80.0,
              minWidth: 130.0,
            ),
            itemBuilder: (context) => [
              PopupMenuItem(
                onTap: () {},
                child: Text(
                  S.of(context).exitGroup,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(fontSize: 14, letterSpacing: 0.5),
                ),
              ),
            ],
            child: const Padding(
                padding: EdgeInsets.only(left: 22, right: 28),
                child: AppImage.squareAsset((AppImages.menuIcon))),
          ),
        ],
        title: const Text(""),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 21),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const AppImage.circleAsset(
                    AppImages.friendImg,
                    size: 80,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 5),
                    child: Text(
                      S.of(context).happyFriends,
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        S.of(context).members,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                                color: AppColor.primaryDark,
                                letterSpacing: 0.5),
                      ),
                      const Gap(6),
                      const AppImage.squareAsset(AppImages.arrowRight),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              height: context.height * 0.1,
              color: context.colorScheme.background,
              padding: const EdgeInsets.only(
                  left: 20, right: 20, top: 13, bottom: 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).description,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(fontSize: 14, letterSpacing: 0.2),
                  ),
                  const Gap(6),
                  Text(
                    S.of(context).referenceSiteAboutLoremIpsum,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColor.primaryDark, letterSpacing: 0),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              padding: const EdgeInsetsDirectional.only(
                  top: 5, bottom: 5, start: 5, end: 5),
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceVariant.withOpacity(0.2),
                borderRadius: BorderRadius.circular(
                  28,
                ),
              ),
              child: TabBar(
                controller: context.read<GroupInfoProvider>().tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    25.0,
                  ),
                  color: context.colorScheme.background,
                ),
                labelColor: context.colorScheme.primary,
                unselectedLabelColor: context.colorScheme.onSecondary,
                tabs: [
                  Tab(
                    text: S.of(context).tabMedia,
                  ),
                  Tab(
                    text: S.of(context).tabLinks,
                  ),
                  Tab(
                    text: S.of(context).tabDocuments,
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: context.read<GroupInfoProvider>().tabController,
                children: [
                  GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 2,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Stack(children: [
                        AppImage.squareAsset(
                          context.read<GroupInfoProvider>().mediaList[index].img.toString(),
                          size: 100,
                        ),
                        if (!context.read<GroupInfoProvider>().mediaList[index].playIcon.isNullOrEmpty) ...[
                          Center(
                              child: AppImage.squareAsset(
                                  context.read<GroupInfoProvider>().mediaList[index].playIcon.toString())),
                        ],
                        if (!context.read<GroupInfoProvider>().mediaList[index].time.isNullOrEmpty) ...[
                          Positioned(
                            bottom: 5,
                            left: 5,
                            child: Text(
                              context.read<GroupInfoProvider>().mediaList[index].time.toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: context.colorScheme.onPrimary,
                                  ),
                            ),
                          ),
                        ],
                      ]);
                    },
                    itemCount: context.read<GroupInfoProvider>().mediaList.length,
                  ),
                  ListView.separated(
                    itemCount: context.read<GroupInfoProvider>().linksList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(
                        top: 20, bottom: 10, left: 20, right: 20),
                    separatorBuilder: (context, index) => const Gap(25),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          context.read<GroupInfoProvider>().launchUrlBrowser(index);
                        },
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: AppColor.lightCard,
                              radius: 25,
                              child: AppImage.asset(
                                AppImages.linkIcon,
                              ),
                            ),
                            const Gap(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${context.read<GroupInfoProvider>().linksList[index].link}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                            letterSpacing: 0.5, fontSize: 14),
                                  ),
                                  Text(
                                    "${context.read<GroupInfoProvider>().linksList[index].linkDesc}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                            letterSpacing: 0.5,
                                            color: context
                                                .colorScheme.surfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                            const AppImage.squareAsset(
                              AppImages.rightArrow,
                              color: AppColor.primaryDark,
                            )
                          ],
                        ),
                      );
                    },
                  ),
                  ListView.separated(
                    itemCount: context.read<GroupInfoProvider>().documentList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 20),
                    separatorBuilder: (context, index) => const Gap(5),
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "${context.read<GroupInfoProvider>().documentList[index].pdfName}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontSize: 14, letterSpacing: 0.5),
                        ),
                        subtitle: Text(
                          "${context.read<GroupInfoProvider>().documentList[index].date}",
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                  color: AppColor.primaryDark,
                                  letterSpacing: 0.5),
                        ),
                        trailing: Text(
                          "${context.read<GroupInfoProvider>().documentList[index].mb}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontSize: 14, letterSpacing: 0.5),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
