import 'dart:async';
import 'dart:io';
import 'dart:typed_data' as td;
import 'dart:ui' as ui;
import 'dart:ui';

import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/custom_info_window.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart' as format;
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'my_location_map_provider.dart';

class MyLocationMapView extends StatefulWidget {
  MyLocationMapView({Key? key, required this.argument}) : super(key: key);

  LocationMapArgument argument;

  static const String routeName = "/my_location_log";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as LocationMapArgument;

    return ChangeNotifierProvider(
      create: (context) => MyLocationMapProvider(context, argument),
      child: MyLocationMapView(argument: argument),
    );
  }

  @override
  State<MyLocationMapView> createState() => _MyLocationMapViewState();
}

class _MyLocationMapViewState extends State<MyLocationMapView> {
  @override
  Widget build(BuildContext context) {
   // Log.success("Name are ::- ${widget.argument.name}");
    return Scaffold(
      appBar: AppBar(
        leading: const BackIcon(),
        title: (context.read<MyLocationMapProvider>().locationArgs.type == 'onDate' && widget.argument.name != null)
            ? setLocationTitle("${widget.argument.name}'s location log")
            : (context.read<MyLocationMapProvider>().locationArgs.type == 'fromPost' && widget.argument.name != null)
                ? setLocationTitle("post location")
                : ((context.read<MyLocationMapProvider>().locationArgs.type == 'fromAllEvent' || context.read<MyLocationMapProvider>().locationArgs.type == 'fromEvent') && widget.argument.name != null)
                    ? setLocationTitle("event location")
                    : context.read<MyLocationMapProvider>().locationArgs.type == 'liveLocation'
                        ? setLocationTitle(widget.argument.name ?? "")
                        : widget.argument.myData.isNotEmpty
                            ? (widget.argument.name ?? "").isEmpty
                                ? setLocationTitle("location log")
                                : setLocationTitle("${widget.argument.name}'s location log")
                            : setLocationTitle("location of ${widget.argument.name}"),
        actions: [
          if(context.read<MyLocationMapProvider>().locationArgs.myData.isNotEmpty)...[
            InkWell(
              onTap: () {
                context.read<MyLocationMapProvider>().showBottomSheet();
              },
              child: const SizedBox(
                height: 44,
                width: 44,
                child: AppImage.asset(
                  AppImages.list,
                  color: AppColor.white,
                ),
              ),
            ),
          ],
        ],
      ),
      body: Consumer<MyLocationMapProvider>(
        builder: (context, value, child) {
          context.read<MyLocationMapProvider>().myActivityList = widget.argument.myData;
          return Stack(
            fit: StackFit.expand,
            children: [
              GoogleMap(
                zoomControlsEnabled: false,
                compassEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
                mapType: MapType.normal,
                onTap: (argument) => context.read<MyLocationMapProvider>().customInfoWindowController.hideInfoWindow?.call(),
                initialCameraPosition: CameraPosition(
                  zoom: 16,
                  target: LatLng(context.read<MyLocationMapProvider>().latitude, context.read<MyLocationMapProvider>().longitude),
                ),
                onCameraMoveStarted: () {
              //    Log.debug("Map Move Here");
                  if (context.read<MyLocationMapProvider>().isLocation == true) {
                    context.read<MyLocationMapProvider>().getLocation();
                  }
                },
                markers: Set<Marker>.of(value.markers),
                onMapCreated: (controller) {
                  context.read<MyLocationMapProvider>().mapCreated(controller);
                  context.read<MyLocationMapProvider>().customInfoWindowController.googleMapController = controller;
                  context.read<MyLocationMapProvider>().controller.complete(controller);
                  context.read<MyLocationMapProvider>().manager.setMapId(controller.mapId);
                },
                onCameraMove: (position) {
                  context.read<MyLocationMapProvider>().manager.onCameraMove(position);
                  context.read<MyLocationMapProvider>().customInfoWindowController.onCameraMove?.call();
                },
                // onCameraIdle: context.read<MyLocationMapProvider>().manager.updateMap,
                onCameraIdle: context.read<MyLocationMapProvider>().onCameraMovement,
              ),
              Stack(
                children: [
                  CustomInfoWindow(
                    controller: context.read<MyLocationMapProvider>().customInfoWindowController,
                    height: context.watch<MyLocationMapProvider>().locationArgs.type == "fromAllEvent" || context.watch<MyLocationMapProvider>().locationArgs.type == "fromEvent"? 200 : 160,
                    width: 200,
                    offset: -70,
                  ),
                ],
              ),
              if (context.read<MyLocationMapProvider>().locationArgs.type != "liveLocation" &&
                  context.read<MyLocationMapProvider>().locationArgs.type != "fromChat" &&
                  context.read<MyLocationMapProvider>().locationArgs.type != "fromPost" &&
                  context.read<MyLocationMapProvider>().locationArgs.type != "fromEvent" &&
                  context.read<MyLocationMapProvider>().locationArgs.type != "fromAllEvent" &&
                  !(context.read<MyLocationMapProvider>().locationArgs.permissions?.location.notShared ?? false) &&
                  widget.argument.name != null) ...[
                Padding(
                  padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                  child: SafeArea(
                    child: Container(
                      alignment: AlignmentDirectional.bottomEnd,
                      margin: const EdgeInsets.all(12),
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<MyLocationMapProvider>().currentLocationRequest();
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        ),
                        child: Text(S.of(context).currentLocationRequest,
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                      ),
                    ),
                  ),
                ),
              ],
              if (widget.argument.myData.isNotEmpty || context.read<MyLocationMapProvider>().locationArgs.type == 'liveLocation') ...[
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: context.topPadding + 8),
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        decoration: BoxDecoration(
                          color: context.colorScheme.onPrimary,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColor.darkGrey),
                        ),
                        child: setLocationSubTitle(context.read<MyLocationMapProvider>().getSubTitle()),
                      ),
                    ),
                  ),
                ),
              ],
              if (context.read<MyLocationMapProvider>().selectedMyActivity != null) ...[
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Material(
                    color: context.colorScheme.secondary,
                    clipBehavior: Clip.hardEdge,
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (context.watch<MyLocationMapProvider>().locationArgs.type != 'fromEvent' && context.watch<MyLocationMapProvider>().locationArgs.type != 'fromAllEvent' && context.watch<MyLocationMapProvider>().locationArgs.type != 'onDate') ...[
                              /* const Padding(
                                padding: EdgeInsets.only(
                                    left: 16.0, right: 16.0, bottom: 10),
                                child: Divider(
                                  thickness: 4,
                                  color: AppColor.lightGrey,
                                ),
                              ),*/
                              const Gap(10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  context.watch<MyLocationMapProvider>().selectedMyActivity?.formattedDate ?? "",
                                  style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                              /*const Padding(
                                padding: EdgeInsets.only(
                                    left: 16.0, right: 16.0, top: 10),
                                child: Divider(
                                  thickness: 4,
                                  color: AppColor.lightGrey,
                                ),
                              ),*/
                              const Gap(10),
                            ],
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    context.watch<MyLocationMapProvider>().selectedMyActivity?.locations?.address ?? "",
                                    /*style: context.textTheme.labelLarge?.copyWith(
                                  color: context.colorScheme.background),*/
                                    style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  context.watch<MyLocationMapProvider>().selectedMyActivity?.formattedTime ?? "",
                                  /*style: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.background),*/
                                  style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const Gap(10),
                                GestureDetector(
                                  onTap: () async {
                                    context.read<MyLocationMapProvider>().navigate();
                                  },
                                  child: AppImage.asset(
                                    AppImages.navigation,
                                    color: context.colorScheme.primary,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const Gap(10),
                                GestureDetector(
                                  onTap: () async {
                                    context.read<MyLocationMapProvider>().closeSelectedLocation();
                                  },
                                  child: AppImage.asset(
                                    AppImages.btnClose,
                                    color: context.colorScheme.primary,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  setLocationTitle(String title) {
    return Text(
      title,
      // style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.onPrimary,fontSize: 16),
    );
  }

  setLocationSubTitle(String title) {
    return Text(
      title,
      style: context.textTheme.displayMedium?.copyWith(color: AppColor.darkGrey, fontSize: 12),
    );
  }
}
