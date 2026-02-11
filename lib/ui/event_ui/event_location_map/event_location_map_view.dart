import 'dart:async';
import 'dart:io';
import 'dart:typed_data' as td;
import 'dart:ui' as ui;

import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/widgets/custom_info_window.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:http/http.dart' as http;
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'event_location_map_provider.dart';

class EventLocationMapView extends StatefulWidget {
  const EventLocationMapView({Key? key}) : super(key: key);

  static const String routeName = "/event_location_map_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as MapRouteArgument;
    return ChangeNotifierProvider(
      create: (context) => EventLocationMapProvider(context, mapRouteArgument: argument),
      child: const EventLocationMapView(),
    );
  }

  @override
  State<EventLocationMapView> createState() => _EventLocationMapViewState();
}

class _EventLocationMapViewState extends State<EventLocationMapView> {
  @override
  Widget build(BuildContext context) {
    return Consumer<EventLocationMapProvider>(
      builder: (context, value, child) {
        return Scaffold(
          body: Stack(
            children: [
              GoogleMap(
                zoomControlsEnabled: false,
                compassEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
                mapType: MapType.normal,
                onTap: (argument) => context.read<EventLocationMapProvider>().customInfoWindowController.hideInfoWindow?.call(),
                initialCameraPosition: CameraPosition(
                  zoom: 16,
                  target: LatLng(value.mapRouteArgument.source.latitude, value.mapRouteArgument.source.longitude),
                ),
                markers: Set<Marker>.of(value.markers),
                onMapCreated: (controller) {
                  context.read<EventLocationMapProvider>().mapCreated(controller);
                  context.read<EventLocationMapProvider>().customInfoWindowController.googleMapController = controller;
                  context.read<EventLocationMapProvider>().controller.complete(controller);
                  context.read<EventLocationMapProvider>().manager?.setMapId(controller.mapId);
                },
                onCameraIdle: context.read<EventLocationMapProvider>().onCameraMovement,
                onCameraMove: (position) {
                  // context.read<EventLocationMapProvider>().manager.onCameraMove(position);
                  context.read<EventLocationMapProvider>().customInfoWindowController.onCameraMove?.call();
                },
                polylines: value.polyLines,
              ),
              Container(
                padding: EdgeInsetsDirectional.only(start: 16, end: 16, top: context.topPadding + 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Card(
                      shadowColor: context.colorScheme.onPrimary,
                      borderOnForeground: false,
                      elevation: 10,
                      child: Container(
                        color: context.colorScheme.onPrimary,
                        padding: const EdgeInsetsDirectional.all(18),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: AppImage.asset(
                                    AppImages.backArrow,
                                    color: context.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const Gap(10),
                                if (value.distance != null && value.duration != null)
                                  Text(
                                    !value.distance.isNullOrEmpty
                                        ? S.of(context).dynamicDistanceDuration(value.distance ?? "-", value.duration ?? "-")
                                        : "",
                                    style: context.textTheme.labelSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                                  )
                                else
                                  const SizedBox.shrink()
                              ],
                            ),
                            const Gap(20),
                            Row(
                              children: [
                                Options(
                                  icon: AppImages.car,
                                  onPressed: () {
                                    context.read<EventLocationMapProvider>().onTapDrivingMode(DrivingMode.driving);
                                  },
                                  isSelected: context.watch<EventLocationMapProvider>().drivingMode == DrivingMode.driving,
                                  label: S.of(context).driving,
                                ),
                                const Gap(10),
                                Options(
                                  icon: AppImages.bike,
                                  onPressed: () {
                                    context.read<EventLocationMapProvider>().onTapDrivingMode(DrivingMode.bicycling);
                                  },
                                  isSelected: context.watch<EventLocationMapProvider>().drivingMode == DrivingMode.bicycling,
                                  label: S.of(context).twowheeler,
                                ),
                                const Gap(10),
                                Options(
                                  icon: AppImages.walk,
                                  onPressed: () {
                                    context.read<EventLocationMapProvider>().onTapDrivingMode(DrivingMode.walking);
                                  },
                                  isSelected: context.watch<EventLocationMapProvider>().drivingMode == DrivingMode.walking,
                                  label: S.of(context).walk,
                                ),
                                const Gap(10),
                                Options(
                                  icon: AppImages.bus,
                                  onPressed: () {
                                    context.read<EventLocationMapProvider>().onTapDrivingMode(DrivingMode.transit);
                                  },
                                  isSelected: context.watch<EventLocationMapProvider>().drivingMode == DrivingMode.transit,
                                  label: S.of(context).transit,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: InkWell(
                  onTap: () {
                    context.read<EventLocationMapProvider>().onNavigateTap();
                  },
                  child: Container(
                    padding: EdgeInsetsDirectional.only(start: 16, end: 16, bottom: context.topPadding + 12),
                    child: Card(
                      shadowColor: context.colorScheme.onPrimary,
                      borderOnForeground: false,
                      elevation: 10,
                      child: Container(
                        color: context.colorScheme.onSurfaceVariant,
                        padding: const EdgeInsetsDirectional.all(15),
                        child: Row(
                          children: [
                            const AppImage.asset(
                              AppImages.navigate,
                              height: 16,
                              width: 16,
                            ),
                            const Gap(5),
                            Text(
                              S.of(context).start,
                              style: context.textTheme.labelSmall
                                  ?.copyWith(color: context.colorScheme.surface, fontWeight: FontWeight.w600, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class Options extends StatelessWidget {
  const Options({Key? key, required this.icon, required this.isSelected, required this.onPressed, required this.label}) : super(key: key);

  final String icon;
  final bool isSelected;
  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 64,
        height: 40,
        decoration: ShapeDecoration(
          color: isSelected ? context.colorScheme.primary : context.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: isSelected ? context.colorScheme.primary : context.colorScheme.outline),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Gap(5),
            AppImage.asset(
              icon,
              color: isSelected ? context.colorScheme.surface : context.colorScheme.surfaceVariant,
              width: 16,
              height: 16,
            ),
            const Gap(3),
            Text(
              label,
              style: context.textTheme.bodySmall?.copyWith(
                  color: isSelected ? context.colorScheme.surface : context.colorScheme.surfaceVariant, fontWeight: FontWeight.w600, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }
}
