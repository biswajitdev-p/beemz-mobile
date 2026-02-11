import 'dart:io';

import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../permission/permission_helper.dart';

part 'global_user_provider.dart';

class GlobalUserView extends StatefulWidget {
  const GlobalUserView({Key? key}) : super(key: key);

  static const String routeName = "search_all_user_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GlobalUserProvider(context),
      child: const GlobalUserView(),
    );
  }

  @override
  State<GlobalUserView> createState() => _GlobalUserViewState();
}

class _GlobalUserViewState extends State<GlobalUserView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).search),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 16, start: 16, end: 16),
            child: TextFormField(
              controller: context.read<GlobalUserProvider>().searchController,
              onFieldSubmitted: (value) {
                context.read<GlobalUserProvider>().searchGlobalUser(value);
              },
              onChanged: (value) {
                context.read<GlobalUserProvider>().onTapChangeUser(value);
              },
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: S.of(context).searchUser,
                prefixIcon: const AppImage.asset(
                  AppImages.search,
                  height: 2,
                  width: 2,
                ),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: context.watch<GlobalUserProvider>().listSearchGlobalUser.isNullOrNotEmpty
                ? SafeArea(
                  child: ListView.separated(
                      padding: const EdgeInsetsDirectional.only(top: 16, start: 16, end: 16),
                      itemBuilder: (context, index) {
                        var peopleData = context.read<GlobalUserProvider>().listSearchGlobalUser[index];
                        return GestureDetector(
                          onTap: () {
                            context.read<GlobalUserProvider>().openUserBusinessView(peopleData.userId);
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(color: context.colorScheme.outline),
                            ),
                            child: Container(
                              color: AppColor.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    // crossAxisAlignment: CrossAxisAlignment.stretch,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      /// Profile Image

                                      AppImage.network(
                                        (peopleData.visibility?.picture ?? true) ? Singletons.I.environment.config.imageUrl + (peopleData.profilePic ?? "") : "",
                                        height: 120,
                                        width: 120,
                                        fit: BoxFit.cover,
                                        radius: 8,
                                        placeHolder: AppImages.userProfilePlaceHolder,
                                      ),
                                      const Gap(12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [

                                            ///User Name
                                            const Gap(5),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        peopleData.userName ?? peopleData.fullName ?? "",
                                                        maxLines: 1,
                                                        style: context.textTheme.headlineLarge?.copyWith(
                                                          fontSize: 12,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),

                                            /// Trust Level
                                            const Gap(5),
                                            Row(
                                              children: [
                                                Text(
                                                  S.of(context).dynamicTrustLevel,
                                                  style: context.textTheme.bodyMedium?.copyWith(fontSize: 12),
                                                ),
                                                const Gap(4),
                                                RatingBarIndicator(
                                                  itemBuilder: (context, index) => const AppImage.asset(
                                                    AppImages.fullRating,
                                                    height: 15,
                                                    width: 15,
                                                  ),
                                                  itemCount: 5,
                                                  rating: peopleData.trustLevel.toDouble(),
                                                  itemSize: 15,
                                                  itemPadding: const EdgeInsets.symmetric(horizontal: 2),
                                                  unratedColor: AppColor.grey,
                                                )
                                              ],
                                            ),

                                            /// User/Business status
                                            if ((peopleData.userStatus ?? "").isNotEmpty && (peopleData.visibility?.status ?? true)) ...[
                                              const Gap(6),
                                              Text(
                                                peopleData.userStatus ?? "",
                                                style: context.textTheme.labelLarge?.copyWith(
                                                  color: context.colorScheme.onSurfaceVariant,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],

                                            /// User or business address
                                            if ((peopleData.address ?? "").isNotEmpty) ...[
                                              if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) &&
                                                  context.read<GlobalUserProvider>().locationPermission) ...[
                                                const Gap(5),
                                                Text(
                                                  peopleData.address ?? "",
                                                  overflow: TextOverflow.ellipsis,
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    letterSpacing: 0,
                                                    color: AppColor.primaryDark,
                                                    fontSize: 12,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                              ],
                                            ],

                                            /// Location Distance
                                            //if (eventDetail.isEvent) ...[
                                            const Gap(5),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                const AppImage.squareAsset(
                                                  size: 12,
                                                  AppImages.location2,
                                                  color: AppColor.primaryDark,
                                                  fit: BoxFit.scaleDown,
                                                ),
                                                const Gap(5),
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) &&
                                                          context.read<GlobalUserProvider>().locationPermission) ...[
                                                        Expanded(
                                                          child: Text(
                                                            // S.of(context).textKmAway((eventDetail.distance / (eventDetail.isGoogle ? 1000 : 1)).round()),
                                                            context.read<GlobalUserProvider>().getKmAwayOnMap(peopleData),
                                                            textAlign: TextAlign.start,
                                                            maxLines: 1,
                                                            style:
                                                                context.textTheme.displaySmall?.copyWith(color: AppColor.black, overflow: TextOverflow.ellipsis),
                                                          ),
                                                        ),
                                                      ] else ...[
                                                        Text(
                                                          S.of(context).noLocationAvailable,
                                                          textAlign: TextAlign.start,
                                                          style: context.textTheme.displaySmall?.copyWith(color: AppColor.black),
                                                        ),
                                                      ],
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            //],

                                            /// Chat, navigate and ride icon
                                            const Gap(4),
                                            Row(
                                              mainAxisAlignment: /*eventDetail.isGroup ? MainAxisAlignment.end :*/ MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                /// Chat Icon
                                                if (peopleData.status == 3 || (peopleData.chatPermission?.public ?? false)) ...[
                                                  InkWell(
                                                    onTap: () {
                                                      context.read<GlobalUserProvider>().onTapOpenChat(peopleData.userId ?? "");
                                                    },
                                                    child: getChatButtonForList(
                                                      isContactPermission: peopleData.chatPermission?.contact ?? false,
                                                      contact: peopleData.contact ?? 0,
                                                      friendStatus: peopleData.status ?? 0,
                                                      isPublic: peopleData.chatPermission?.public ?? false,
                                                      margin: const EdgeInsetsDirectional.only(top: 6),
                                                      height: 36,
                                                      width: 36,
                                                    ),
                                                  ),
                                                ],
                                                if (peopleData.status == 3 || (peopleData.locationPermission?.withPublic ?? false)) ...[
                                                  const Gap(8),
                                                  InkWell(
                                                    onTap: () {
                                                      context.read<GlobalUserProvider>().openNavigateView(
                                                            source:
                                                                LatLng(context.read<GlobalUserProvider>().latitude, context.read<GlobalUserProvider>().longitude),
                                                            destination: LatLng(peopleData.location!.coordinates[1], peopleData.location!.coordinates[0]),
                                                          );
                                                    },
                                                    child: getNavigateButtonForList(
                                                        isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
                                                        isNotSharing: peopleData.locationPermission?.notShared ?? false,
                                                        contact: peopleData.contact ?? 0,
                                                        friendStatus: peopleData.status ?? 0,
                                                        isPublic: peopleData.locationPermission?.withPublic ?? false,
                                                        isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? false,
                                                        isNavigation: peopleData.visibility?.navigationLocation ?? true,
                                                        margin: const EdgeInsetsDirectional.only(top: 6),
                                                        height: 36,
                                                        width: 36,
                                                        fit: BoxFit.cover),
                                                  ),
                                                ],
                                                const Gap(8),
                                                InkWell(
                                                  onTap: () {
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
                                                    );
                                                  },
                                                  child: getRideButtonForList(
                                                    buildContext: context,
                                                    isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? false,
                                                    isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
                                                    isNotSharing: peopleData.locationPermission?.notShared ?? false,
                                                    contact: peopleData.contact ?? 0,
                                                    friendStatus: peopleData.status ?? 0,
                                                    isPublic: peopleData.locationPermission?.withPublic ?? false,
                                                    margin: const EdgeInsetsDirectional.only(top: 6),
                                                    height: 36,
                                                    width: 36,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                        /*return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: context.colorScheme.outline),
                          ),
                          elevation: 5,
                          child: Container(
                            decoration: ShapeDecoration(
                              color: context.colorScheme.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: context.colorScheme.outline),
                              ),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (peopleData.visibility?.picture ?? false) {
                                          context.read<GlobalUserProvider>().openProfileImage(peopleData.profilePic ?? "");
                                        }
                                      },
                                      child: AppImage.circleNetwork(
                                          (peopleData.visibility?.picture ?? false)
                                              ? Singletons.I.environment.config.imageUrl + (peopleData.profilePic ?? "")
                                              : "",
                                          fit: BoxFit.cover,
                                          size: 60,
                                          placeHolder: AppImages.userProfilePlaceHolder),
                                    ),
                                    const Gap(16),
                                    Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              Log.debug("GetPeopleData: ${peopleData.status}");
                                              context.read<GlobalUserProvider>().userLink(index);
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                              decoration: BoxDecoration(
                                                  color: context.colorScheme.primary,
                                                  border: Border.all(color: context.colorScheme.primary),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                getStatusName(peopleData.status ?? 0),
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.center,
                                                maxLines: 1,
                                                style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                              ),
                                            ),
                                          ),
                                          const Gap(10),
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                context.read<GlobalUserProvider>().openUserBusinessView(peopleData.userId);
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                                decoration: BoxDecoration(
                                                    color: context.colorScheme.primary.withOpacity(0.2),
                                                    border: Border.all(color: context.colorScheme.primary.withOpacity(0.2)),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Text(
                                                  S.of(context).btnViewProfile,
                                                  textAlign: TextAlign.center,
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            peopleData.fullName ?? "",
                                            style: context.textTheme.labelLarge?.copyWith(
                                              color: context.colorScheme.onSurfaceVariant,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const Gap(10),
                                          Row(
                                            children: [
                                              Text(
                                                S.of(context).textTrustLevel,
                                                maxLines: 1,
                                                style: context.textTheme.labelLarge?.copyWith(
                                                  color: context.colorScheme.onSurfaceVariant,
                                                  fontSize: 12,
                                                  overflow: TextOverflow.ellipsis,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              const Gap(8),
                                              RatingBarIndicator(
                                                itemBuilder: (context, index) => const AppImage.asset(
                                                  AppImages.fullRating,
                                                  height: 15,
                                                  width: 15,
                                                ),
                                                itemSize: 15,
                                                itemCount: 5,
                                                rating: peopleData.trustLevel.toDouble(),
                                                unratedColor: AppColor.grey,
                                              )
                                            ],
                                          ),
                                          const Gap(10),
                                          Row(
                                            children: [
                                              const AppImage.asset(
                                                AppImages.locationBlack,
                                                height: 20,
                                                width: 20,
                                              ),
                                              const Gap(2),
                                              Text(
                                                context.read<GlobalUserProvider>().getKmAway(peopleData),
                                                style: context.textTheme.labelLarge?.copyWith(
                                                  color: context.colorScheme.onSurfaceVariant,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    if (peopleData.status == 3 || (peopleData.chatPermission?.public ?? false)) ...[
                                      InkWell(
                                        onTap: () {
                                          context.read<GlobalUserProvider>().onTapOpenChat(peopleData.userId ?? "");
                                        },
                                        child: getChatButtonForList(
                                          isContactPermission: peopleData.chatPermission?.contact ?? false,
                                          contact: peopleData.contact ?? 0,
                                          friendStatus: peopleData.status ?? 0,
                                          isPublic: peopleData.chatPermission?.public ?? false,
                                          margin: const EdgeInsetsDirectional.only(top: 26),
                                          height: 36,
                                          width: 36,
                                        ),
                                      ),
                                    ],
                                    if (peopleData.status == 3 || (peopleData.locationPermission?.withPublic ?? false)) ...[
                                      const Gap(8),
                                      InkWell(
                                        onTap: () {
                                          context.read<GlobalUserProvider>().openNavigateView(
                                                source:
                                                    LatLng(context.read<GlobalUserProvider>().latitude, context.read<GlobalUserProvider>().longitude),
                                                destination: LatLng(peopleData.location!.coordinates[1], peopleData.location!.coordinates[0]),
                                              );
                                        },
                                        child: getNavigateButtonForList(
                                            isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
                                            isNotSharing: peopleData.locationPermission?.notShared ?? false,
                                            contact: peopleData.contact ?? 0,
                                            friendStatus: peopleData.status ?? 0,
                                            isPublic: peopleData.locationPermission?.withPublic ?? false,
                                            isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? false,
                                            isNavigation: peopleData.visibility?.navigationLocation ?? true,
                                            margin: const EdgeInsetsDirectional.only(top: 26),
                                            height: 36,
                                            width: 36,
                                            fit: BoxFit.cover),
                                      ),
                                    ],
                                    const Gap(8),
                                    InkWell(
                                      onTap: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
                                        );
                                      },
                                      child: getRideButtonForList(
                                        buildContext: context,
                                        isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? false,
                                        isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
                                        isNotSharing: peopleData.locationPermission?.notShared ?? false,
                                        contact: peopleData.contact ?? 0,
                                        friendStatus: peopleData.status ?? 0,
                                        isPublic: peopleData.locationPermission?.withPublic ?? false,
                                        margin: const EdgeInsetsDirectional.only(top: 26),
                                        height: 36,
                                        width: 36,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );*/
                      },
                      separatorBuilder: (context, index) {
                        return const Gap(10);
                      },
                      itemCount: context.watch<GlobalUserProvider>().listSearchGlobalUser.length),
                )
                : Center(
                    child: Text(
                      S.of(context).noDataFound,
                      style: context.textTheme.labelMedium?.copyWith(fontSize: 16, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
          )
        ],
      ),
    );
  }
}
