import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data' as td;
import 'dart:ui' as ui;

import 'package:beemz/ui/event_ui/show_verify_business.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/splash_screen/sample_json_data.dart';
import 'package:beemz/widgets/marquee.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_utils/spherical_utils.dart';
import 'package:intl/intl.dart' as format;
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/perosnal_global_notification.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/main.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/business_signup/profile/category/add_more-provider.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/inbox_list_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/contact/my_contact/my_contact_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/filter/filter_view.dart';
import 'package:beemz/ui/global_user/global_user_view.dart';
import 'package:beemz/ui/home/home_page_card.dart';
import 'package:beemz/ui/individual_signup/register_step_two_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/profile/track_trace/track_trace_view.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/ui/user/user_view.dart';
import 'package:beemz/utils/firebase_utils.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/custom_info_window.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:dart_extensions/dart_extensions.dart' as de;
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart' as fc;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:helpers/helpers.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart' as dateFormat;
import 'package:layout/layout.dart';
import 'package:location/location.dart' as lc;
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

part '../business_signup/profile/category/add_more.dart';

part 'home_page_provider.dart';

part 'home_peoples.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({Key? key}) : super(key: key);

  static const String routeName = "home_page_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomePageProvider(context),
      child: const HomePageView(),
    );
  }

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  double _sigmaX = 2; // from 0-10
  double _sigmaY = 2; // from 0-10
  double _opacity = 0.1; // from 0-1.0
  double _width = 350;
  double _height = 300;
  double _blurWidth = 350 / 2;
  double _blurHeight = 300 / 2;

  @override
  Widget build(BuildContext context) {
    var read = context.read<HomePageProvider>();
    var watch = context.watch<HomePageProvider>();
    return Scaffold(
      body: Consumer<HomePageProvider>(builder: (context, value, child) {
        //Log.debug("Lat: ${read.latitude}, Long: ${read.longitude}");

        return Stack(
          fit: StackFit.expand,
          children: [
           ( read.latitude==0.0&&read.longitude==0.0)?
           SizedBox():
            GoogleMap(
              zoomControlsEnabled: false,
              myLocationEnabled: false,
              compassEnabled: false,
              mapToolbarEnabled: false,
              myLocationButtonEnabled: false,
              mapType: MapType.normal,
              onTap: (argument) => read.customInfoWindowController.hideInfoWindow?.call(),
              initialCameraPosition: CameraPosition(zoom: context.read<HomePageProvider>().mapZoom, target: LatLng(read.latitude, read.longitude)),
              markers: value.markers..add(watch.currentMarker),
              onMapCreated: (controller) {
                //Log.debug("MapCreate");
                read.mapCreated(controller);
                read.customInfoWindowController.googleMapController = controller;
                if (!read.controller.isCompleted) {
                  read.controller.complete(controller);
                }
                read.manager.setMapId(controller.mapId);
              },
              onCameraMove: (position) {
                watch.manager.onCameraMove(position);
                watch.customInfoWindowController.onCameraMove?.call();
                watch.getCircleRadius();
              },
              // onCameraIdle: read.manager.updateMap,
              onCameraIdle: read.onCameraMovement,
              circles: {
                Circle(
                  circleId: const CircleId('currentCircle'),
                  center: LatLng(watch.latitude, watch.longitude),
                  radius: watch.circleRadius,
                  fillColor: Colors.blue.shade100.withOpacity(0.5),
                  strokeColor: Colors.blue.shade100.withOpacity(0.1),
                ),
              },
            ),
            CustomInfoWindow(
              controller: watch.customInfoWindowController,
              height: 180,
              width: 350,
              offset: -70,
            ),
            if (read.isShowMap)
              SafeArea(
                child: Container(
                  alignment: AlignmentDirectional.bottomEnd,
                  margin: const EdgeInsets.all(12),
                  child: Material(
                    type: MaterialType.circle,
                    elevation: 5,
                    color: context.colorScheme.background,
                    clipBehavior: Clip.hardEdge,
                    child: InkWell(
                      onTap: () => read.currentLocation(),
                      child: AppImage.squareAsset(
                        AppImages.currentLocation,
                        color: context.colorScheme.primary,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ),
            if (!read.isShowMap) Material(color: context.colorScheme.background),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: read.isShowMap
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: context.colorScheme.background.withOpacity(0.5),
                        )
                      : BoxDecoration(
                          color: context.colorScheme.background,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                  clipBehavior: Platform.isAndroid ? Clip.hardEdge : Clip.antiAliasWithSaveLayer,
                  margin: EdgeInsetsDirectional.only(start: 16, end: 16, top: context.topPadding + 12),
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                    child: Container(
                      padding: const EdgeInsetsDirectional.all(18),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                  onTap: () {
                                    read.openProfile();
                                  },
                                  child: const Stack(
                                    children: [
                                      AppImage.asset(AppImages.drawerMenu),
                                     
                                    ],
                                  )),
                              const Gap(18),
                              Text(
                                S.of(context).titleMenu,
                                style: context.textTheme.displayLarge,
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  context.read<HomePageProvider>().trackTraceView();
                                },
                                child: AppImage.asset(
                                  AppImages.trackRequest,
                                  color: context.colorScheme.tertiary,
                                ),
                              ),
                              const Gap(4),
                              InkWell(
                                onTap: () {
                                  context.read<HomePageProvider>().myContacts();
                                },
                                child: AppImage.asset(
                                  AppImages.myContacts,
                                  color: context.colorScheme.tertiary,
                                ),
                              ),
                              const Gap(4),
                           
                              InkWell(
                                onTap: () {
                                  context.read<HomePageProvider>().onTapNotification();
                                },
                                child: Stack(
                                  children: [
                                    AppImage.asset(
                                      AppImages.notifications,
                                      color: context.colorScheme.tertiary,
                                    ),
                                    if (value.notificationCount > 0) ...[
                                      Positioned(
                                          top: 0,
                                          right: 0,
                                          child: CircleAvatar(
                                            backgroundColor: AppColor.red,
                                            radius: 8,
                                            child: Padding(
                                              padding: const EdgeInsets.all(1),
                                              child: Text(
                                                context.watch<HomePageProvider>().setNotificationCount(value.notificationCount),
                                                style: context.textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    color: context.colorScheme.onPrimary,
                                                    fontSize:
                                                        context.watch<HomePageProvider>().setNotificationCount(value.notificationCount).length > 2 ? 6 : 8),
                                              ),
                                            ),
                                          ))
                                    ],
                                  ],
                                ),
                              ),
                           
                            ],
                          ),
                          const Gap(24),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: read.searchController,
                                  textInputAction: TextInputAction.search,
                                  onChanged: read.onChanged,
                                  onSubmitted: read.onSubmitted,
                                  decoration: InputDecoration(
                                      hintText: S.of(context).hintSearchAndConnectWithTrust,
                                      prefixIcon: const AppImage.asset(
                                        AppImages.search,
                                        height: 2,
                                        width: 2,
                                      )),
                                ),
                              ),
                              const Gap(8),
                              InkWell(
                                onTap: () {
                                  read.changedView();
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  elevation: 5,
                                  borderOnForeground: false,
                                  child: Container(
                                    height: 44,
                                    width: 44,
                                    color: context.colorScheme.onPrimary,
                                    child: read.isShowMap ? const AppImage.asset(AppImages.list) : const AppImage.asset(AppImages.map),
                                  ),
                                ),
                              ),
                              const Gap(8),
                              InkWell(
                                onTap: read.onTapFilter,
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  elevation: 5,
                                  borderOnForeground: false,
                                  child: Container(
                                    height: 44,
                                    width: 44,
                                    color: context.colorScheme.onPrimary,
                                    child: Stack(
                                      children: [
                                        const Align(
                                          alignment: Alignment.center,
                                          child: AppImage.asset(AppImages.filter),
                                        ),
                                        if (read.isFilterApply) ...[
                                          Positioned(
                                            top: 10,
                                            right: 8,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(100),
                                              child: Container(
                                                padding: const EdgeInsetsDirectional.all(4),
                                                color: context.colorScheme.primary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                if (value.categoryListData.isNotEmpty) ...[
                  const Gap(12),
                  Align(
                    alignment: Alignment.topLeft,
                    child: SizedBox(
                      height: 40,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ListView.separated(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  var categoryData = value.categoryListData[index];
                                  print("${categoryData.name},dataaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" );
                                  return InkWell(
                                    onTap: () {
                                      read.onCategorySelect(index);
                                    },
                                    child: Row(
                                      children: [
                                        if (index == 0) ...[
                                          const Gap(16),
                                        ],
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                                          decoration: BoxDecoration(
                                            color: categoryData.isSelected ? context.colorScheme.primary : context.colorScheme.onPrimary,
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(color: categoryData.isSelected ? context.colorScheme.primary : AppColor.darkGrey),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                          
                                              Text(
                                                categoryData.name ?? "",
                                                style: context.textTheme.displayMedium
                                                    ?.copyWith(color: categoryData.isSelected ? AppColor.onPrimary : AppColor.darkGrey),
                                              )
                                            ],
                                          ),
                                        ),
                                        if (value.categoryListData.length - 1 == index) ...[
                                          const Gap(16),
                                        ],
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) => const Gap(16),
                                itemCount: value.categoryListData.length),
                        
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                const Gap(12),
                if (/*read.selectedIndex != 1*/ read.isShowMap) ...[
                  value._searchArea
                      ? SizedBox(
                          height: 34,
                          child: InkWell(
                            onTap: () {
                              read.searchArea(true);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              decoration: BoxDecoration(
                                color: context.colorScheme.onPrimary,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(color: AppColor.darkGrey),
                              ),
                              child: Text(
                                S.of(context).searchArea,
                                style: context.textTheme.displaySmall?.copyWith(color: AppColor.darkGrey),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ],
                // no results found, search again
                if (read.isNoDataFound) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    width: context.width,
                    color: context.colorScheme.primary.withOpacity(0.5),
                    child: Text(
                      "no results found, search again",
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.background),
                    ),
                  ),
                ],
                Expanded(
                  child: Container(
                    padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
                    child: /*read.selectedIndex != 1*/ read.isShowMap ? const SizedBox.shrink() : const HomeProfile(),
                  ),
                ),
              ],
            ),
            if (read.isNoDataFound) ...[
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: context.bottomPadding + 8),
                  child: InkWell(
                    onTap: () {
                      read.onGooglePlaces(latitude: read.googleSearchLatitude, longitude: read.googleSearchLongitude);
                      read.setGoogleSearch(isFromReset: true, isFromView: true);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      decoration: BoxDecoration(
                        color: context.colorScheme.onPrimary,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColor.darkGrey),
                      ),
                      child: Text(
                        "google search",
                        style: context.textTheme.displayMedium?.copyWith(color: AppColor.darkGrey),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}

class InviteClipper extends CustomClipper<Path> {
  bool onDate = false;

  InviteClipper({this.onDate = false});

  @override
  Path getClip(Size size) {
    var radius = 24.0;
    var circleRadius = 36.0;
    var width = size.width;
    var height = onDate ? size.height * 0.8 : size.height;

    Path path = Path();
    path.moveTo((width / 2) - (circleRadius + 8), circleRadius);
    path.moveTo((width / 2), 16);

    path.lineTo((width / 2) - 20, circleRadius);
    path.lineTo((width / 2) + 20, circleRadius);
    // path.arcToPoint(Offset((width / 2) - circleRadius, circleRadius - 8), radius: const Radius.circular(16), clockwise: false);
    // path.arcToPoint(Offset(width / 2, 0), radius: Radius.circular(circleRadius));
    // path.arcToPoint(Offset((width / 2) + circleRadius, circleRadius - 8), radius: Radius.circular(circleRadius));
    // path.arcToPoint(Offset((width / 2) + (circleRadius + 8), circleRadius), radius: const Radius.circular(16), clockwise: false);
    path.moveTo((width / 2) + 20, 32);
    path.moveTo(width - radius, circleRadius);
    path.cubicTo(width - radius, circleRadius, width, circleRadius, width, circleRadius + radius);
    path.lineTo(width, height - radius);

    path.cubicTo(width, height - radius, width, height, width - radius, height);
    path.lineTo(radius, height);
    path.cubicTo(radius, height, 0, height, 0, height - radius);
    path.lineTo(0, circleRadius + radius);
    path.cubicTo(0, circleRadius + radius, 0, circleRadius, radius, circleRadius);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
