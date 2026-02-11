import 'dart:async';
import 'dart:convert';
import 'dart:typed_data' as td;
import 'dart:ui' as ui;

import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/custom_info_window.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import 'package:http/http.dart' as http;

import 'all_business_map_argument.dart';

part 'all_business_location_map_provider.dart';

class AllBusinessLocationMapView extends StatefulWidget {
  final AllBusinessMapArgument argument;
  static const String routeName = "/all_business_location_view";

  const AllBusinessLocationMapView({Key? key, required this.argument}) : super(key: key);

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as AllBusinessMapArgument;
    return ChangeNotifierProvider(
      create: (context) => AllBusinessLocationMapProvider(context, businessArgument: argument),
      child: AllBusinessLocationMapView(argument: argument),
    );
  }

  @override
  State<AllBusinessLocationMapView> createState() => _AllBusinessLocationMapViewState();
}

class _AllBusinessLocationMapViewState extends State<AllBusinessLocationMapView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(widget.argument.businessAddressList.isNotEmpty ? S.of(context).businessLocations : "event locations"),
      ),
      body: Consumer<AllBusinessLocationMapProvider>(
        builder: (context, value, child) {
          if(widget.argument.businessAddressList.isNotEmpty){
            context.read<AllBusinessLocationMapProvider>().businessAddressList = widget.argument.businessAddressList;
          } else {
            context.read<AllBusinessLocationMapProvider>().eventAddressList = widget.argument.eventAddressList;
          }
          return Stack(
            children: [
              GoogleMap(
                zoomControlsEnabled: false,
                compassEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
                mapType: MapType.normal,
                onTap: (argument) => context.read<AllBusinessLocationMapProvider>().customInfoWindowController.hideInfoWindow?.call(),
                initialCameraPosition: CameraPosition(
                  zoom: 16,
                  target: LatLng(context.read<AllBusinessLocationMapProvider>().latitude, context.read<AllBusinessLocationMapProvider>().longitude),
                ),
                markers: Set<Marker>.of(value.markers),
                onMapCreated: (controller) {
                  context.read<AllBusinessLocationMapProvider>().mapCreated(controller);
                  context.read<AllBusinessLocationMapProvider>().customInfoWindowController.googleMapController = controller;
                  context.read<AllBusinessLocationMapProvider>().controller.complete(controller);
                  context.read<AllBusinessLocationMapProvider>().manager.setMapId(controller.mapId);
                },
                onCameraMove: (position) {
                  context.read<AllBusinessLocationMapProvider>().manager.onCameraMove(position);
                  context.read<AllBusinessLocationMapProvider>().customInfoWindowController.onCameraMove?.call();
                },
                // onCameraIdle: context.read<AllBusinessLocationMapProvider>().manager.updateMap,
                onCameraIdle: context.read<AllBusinessLocationMapProvider>().onCameraMovement,
              ),
              Stack(
                children: [
                  CustomInfoWindow(
                    controller: context.read<AllBusinessLocationMapProvider>().customInfoWindowController,
                    height: 160,
                    width: 200,
                    offset: -70,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
