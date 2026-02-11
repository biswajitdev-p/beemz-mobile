import 'dart:developer';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:data/src/model/model.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../../generated/l10n.dart';
import '../../../widgets/common_app_bar.dart';
import 'followers_following_view_provider.dart';

class FollowerAndFollowingView extends StatefulWidget {
  const FollowerAndFollowingView({Key? key}) : super(key: key);

  static const String routeName = "followers_following_view";

  static Widget builder(BuildContext context) {
    var args = context.args as FollowersData;
    return ChangeNotifierProvider(
      create: (context) => FollowerAndFollowingViewProvider(context,
          userId: args.userId, followersData: args),
      child: const FollowerAndFollowingView(),
    );
  }

  @override
  State<FollowerAndFollowingView> createState() =>
      _FollowerAndFollowingViewState();
}

class _FollowerAndFollowingViewState extends State<FollowerAndFollowingView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, NotificationType.SINGLE_REQUEST.value);
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(
              context.read<FollowerAndFollowingViewProvider>().getTitleName()),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: TextFormField(
                controller: context
                    .read<FollowerAndFollowingViewProvider>()
                    .searchController,
                textInputAction: TextInputAction.search,
                keyboardType: TextInputType.text,
                onChanged:
                    context.read<FollowerAndFollowingViewProvider>().searchData,
                decoration: InputDecoration(
                  hintText: MaterialLocalizations.of(context).searchFieldLabel,
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: context.colorScheme.surfaceVariant,
                  ),
                  prefixIcon: IconButton(
                    splashRadius: 24,
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  ),
                ),
              ),
            ),
            const Gap(16),
            Expanded(
              child: (context
                      .watch<FollowerAndFollowingViewProvider>()
                      .followingSearchData
                      .isNotEmpty)
                  ? ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => const Gap(0.2),
                      itemCount: (context
                          .watch<FollowerAndFollowingViewProvider>()
                          .followingSearchData
                          .length),
                      itemBuilder: (context, index) {
                        var data = (context
                            .watch<FollowerAndFollowingViewProvider>()
                            .followingSearchData[index]);
                        // inspect(data);
                        // print("--------------------------------------index---------------------------------------------------------------");
                        return Row(
                          children: [
                            Expanded(
                              child: ListTile(
                                onTap: () {
                                  context
                                      .read<FollowerAndFollowingViewProvider>()
                                      .openProfile(data);
                                },
                                horizontalTitleGap: 12,
                                leading: InkWell(
                                  onTap: () {
                                    //if (data.permission?.visibility.picture ?? true) {
                                    context
                                        .read<
                                            FollowerAndFollowingViewProvider>()
                                        .openProfileImage(data.userImage ?? "");
                                    //}
                                  },
                                  child: AppImage.circleNetwork(
                                    /*data.permission?.visibility.picture ?? true ? */ Singletons
                                            .I.environment.config.imageUrl +
                                        (data.userImage ?? "") /* : ""*/,
                                    size: 40,
                                    placeHolder:
                                        AppImages.userProfilePlaceHolder,
                                  ),
                                ),
                                title: ((data.fullName ?? "").isNotEmpty &&
                                        !Singletons.I.pref.isBusinessSelect)
                                    ? Text(
                                        "${data.fullName ?? data.userName}",
                                        style: context.textTheme.titleMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14),
                                      )
                                    : Text(
                                        data.userName ?? "${data.fullName}",
                                        style: context.textTheme.titleMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14),
                                      ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        if (((data.fullName ?? "").isNotEmpty &&
                                            !Singletons
                                                .I.pref.isBusinessSelect)) ...[
                                          Expanded(
                                            child: Text(
                                              "@${data.fullName ?? data.userName}",
                                              style: context
                                                  .textTheme.bodyMedium
                                                  ?.copyWith(
                                                color: context
                                                    .colorScheme.surfaceVariant,
                                              ),
                                            ),
                                          )
                                        ] else ...[
                                          Expanded(
                                            child: Text(
                                              "@${data.userName ?? data.fullName}",
                                              style: context
                                                  .textTheme.bodyMedium
                                                  ?.copyWith(
                                                color: context
                                                    .colorScheme.surfaceVariant,
                                              ),
                                            ),
                                          )
                                        ],
                                        const Gap(2),
                                      ],
                                    ),
                                  ],
                                ),
                                trailing: context
                                        .watch<
                                            FollowerAndFollowingViewProvider>()
                                        .followersData
                                        .isFromBusinessContacts
                                    ? data.status == 1
                                        ? Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  context
                                                      .read<
                                                          FollowerAndFollowingViewProvider>()
                                                      .onTapOpenChat(data);
                                                },
                                                child: getChatButtonForList(
                                                  contact: data.contact,
                                                  isContactPermission: data
                                                          .permission
                                                          ?.acceptMessage
                                                          .contact ??
                                                      true,
                                                  isPublic: data
                                                          .permission
                                                          ?.acceptMessage
                                                          .public ??
                                                      true,
                                                  friendStatus: 3,
                                                ),
                                              ),
                                              if (data.address != null) ...[
                                                InkWell(
                                                  onTap: () {
                                                    context
                                                        .read<
                                                            FollowerAndFollowingViewProvider>()
                                                        .openNavigateView(
                                                          lat: data
                                                                  .address
                                                                  ?.location
                                                                  ?.coordinates
                                                                  .last ??
                                                              0,
                                                          long: data
                                                                  .address
                                                                  ?.location
                                                                  ?.coordinates
                                                                  .first ??
                                                              0,
                                                        );
                                                  },
                                                  child:
                                                      getNavigateButtonForList(
                                                    contact: data.contact,
                                                    friendStatus: 0,
                                                    isBeemzOnly: data
                                                            .permission
                                                            ?.location
                                                            .whileUsingApp ??
                                                        false,
                                                    isPublic: data
                                                            .permission
                                                            ?.location
                                                            .withPublic ??
                                                        true,
                                                    isNotSharing: data
                                                            .permission
                                                            ?.location
                                                            .notShared ??
                                                        false,
                                                    isLinkedContact: data
                                                            .permission
                                                            ?.location
                                                            .withLinkedContact ??
                                                        false,
                                                    isNavigation: data
                                                            .permission
                                                            ?.visibility
                                                            .navigationLocation ??
                                                        true,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ],
                                              InkWell(
                                                onTap: () {
                                                  context
                                                      .read<
                                                          FollowerAndFollowingViewProvider>()
                                                      .onTapRideShare();
                                                },
                                                child: getRideButtonForList(
                                                  buildContext: context,
                                                  contact: data.contact,
                                                  friendStatus: 0,
                                                  isLinkedContact: data
                                                          .permission
                                                          ?.location
                                                          .withLinkedContact ??
                                                      false,
                                                  isBeemzOnly: data
                                                          .permission
                                                          ?.location
                                                          .whileUsingApp ??
                                                      false,
                                                  isNotSharing: data
                                                          .permission
                                                          ?.location
                                                          .notShared ??
                                                      false,
                                                  isPublic: data
                                                          .permission
                                                          ?.location
                                                          .withPublic ??
                                                      true,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ],
                                          )
                                        : getFollowFollowingButton(
                                            context, data, index)
                                    : getFollowFollowingButton(
                                        context, data, index),
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : Center(
                      child: Text(
                        context
                            .read<FollowerAndFollowingViewProvider>()
                            .getNoDataFoundMsg(),
                        style: context.textTheme.displayLarge
                            ?.copyWith(color: context.colorScheme.primary),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  getFollowFollowingButton(BuildContext context, FollowData data, int index) {
    return InkWell(
      onTap: () {
       
        context
            .read<FollowerAndFollowingViewProvider>()
            .followUnfollow(index, data);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
            color: data.status == 1 || data.isLoginUser
                ? context.colorScheme.onSurface.withOpacity(0.1)
                : context.colorScheme.primary,
            border: Border.all(
                color: data.status == 1 || data.isLoginUser
                    ? context.colorScheme.onSurface.withOpacity(0.1)
                    : context.colorScheme.primary),
            borderRadius: BorderRadius.circular(8)),
        child: Text(
          context
              .read<FollowerAndFollowingViewProvider>()
              .getFollowStatus(data),
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          maxLines: 1,
          style: context.textTheme.displayMedium?.copyWith(
              color: data.status == 1 || data.isLoginUser
                  ? context.colorScheme.primary.withOpacity(0.8)
                  : context.colorScheme.background),
        ),
      ),
    );
  }
}
