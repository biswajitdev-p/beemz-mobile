import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:beemz/common/location_permission.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/google_place_flutter/lib/google_places_flutter.dart';
import 'package:beemz/google_place_flutter/lib/model/prediction.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:google_maps_utils/spherical_utils.dart';

import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'location_provider.dart';

class LocationView extends StatefulWidget {
  const LocationView({Key? key}) : super(key: key);

  static const String routeName = "/locationScreen";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as AddressArgument;
    return ChangeNotifierProvider(
      create: (context) => LocationProvider(context, argument: argument),
      child: const LocationView(),
    );
  }

  @override
  State<LocationView> createState() => _LocationViewState();
}

class _LocationViewState extends State<LocationView> {
  @override
  Widget build(BuildContext context) {
    var read = Provider.of<LocationProvider>(context);
    return Scaffold(
      body: Stack(
        children: [
          Builder(builder: (context) {
            return GoogleMap(
              padding: context.mediaQueryPadding,
              /*zoomControlsEnabled: false,
              zoomGesturesEnabled: true,
              myLocationButtonEnabled: true,
              scrollGesturesEnabled: true,
              myLocationEnabled: true,*/
              zoomControlsEnabled: false,
              myLocationEnabled: true,
              compassEnabled: false,
              mapToolbarEnabled: false,
              myLocationButtonEnabled: false,
              mapType: MapType.normal,
              onMapCreated: (controller) {
                read.mapCreated(controller);
              },
              initialCameraPosition: CameraPosition(
                target: context.read<LocationProvider>().argument?.type != "updateAddress"
                    ? LatLng(context.read<LocationProvider>().searchLat ?? context.read<LocationProvider>().latitude ?? Singletons.I.pref.currentLocation?.latitude ?? -26.204444,
                        context.read<LocationProvider>().searchLong ?? context.read<LocationProvider>().longitude ?? Singletons.I.pref.currentLocation?.longitude ?? 28.045556)
                    : LatLng(
                        context.read<LocationProvider>().searchLat ??
                            (context.read<LocationProvider>().argument!.bulkLatitude.isNullOrEmpty
                                ? context.read<LocationProvider>().argument!.latitude
                                : double.parse(context.read<LocationProvider>().argument!.bulkLatitude!)),
                        context.read<LocationProvider>().searchLat ??
                            (context.read<LocationProvider>().argument!.bulkLongitude.isNullOrEmpty
                                ? context.read<LocationProvider>().argument!.longitude
                                : double.parse(context.read<LocationProvider>().argument!.bulkLongitude!)),
                      ),
                zoom: context.read<LocationProvider>().mapZoom,
              ),
              onCameraIdle: read.onCameraMovement,
              onTap: (LatLng latLng) {
                context.read<LocationProvider>().onTapMap(latLng);
              },
              gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                Factory<OneSequenceGestureRecognizer>(
                  () => EagerGestureRecognizer(),
                ),
              },
              markers: read.markers,
            );
          }),
          /*read.position != null
              ? Builder(builder: (context) {
                  return GoogleMap(
                    padding: context.mediaQueryPadding,
                    zoomControlsEnabled: false,
                    zoomGesturesEnabled: true,
                    myLocationButtonEnabled: true,
                    scrollGesturesEnabled: true,
                    myLocationEnabled: true,
                    onMapCreated: (controller) {
                      read.mapCreated(controller);
                    },
                    initialCameraPosition: CameraPosition(
                      target: context.read<LocationProvider>().argument?.type != "updateAddress"
                          ? LatLng(context.read<LocationProvider>().latitude, context.read<LocationProvider>().longitude)
                          : LatLng(context.read<LocationProvider>().argument?.latitude ?? 0.0,
                              context.read<LocationProvider>().argument?.longitude ?? 0.0),
                      zoom: 17,
                    ),
                    onCameraIdle: read.onCameraMovement,
                    onTap: (LatLng latLng) {
                      context.read<LocationProvider>().onTapMap(latLng);
                    },
                    gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                      Factory<OneSequenceGestureRecognizer>(
                        () => EagerGestureRecognizer(),
                      ),
                    },
                    markers: read.markers,
                  );
                })
              : const SizedBox.shrink(),*/
          Positioned(
            top: context.mediaQuery.padding.top + 12,
            left: 60,
            right: 16,
            child: GooglePlaceAutoCompleteTextField(
                textEditingController: context.watch<LocationProvider>().searchController,
                googleAPIKey: context.read<LocationProvider>().apiKey,
                inputDecoration: InputDecoration(hintText: S.of(context).searchYourLocation),
                debounceTime: 800,
                // countries: ["in", "fr"],
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (Prediction? prediction) {
                  context.read<LocationProvider>().onPlaceSelect(prediction);
                },
                itmClick: (Prediction prediction) {}),
          ),
          if (context.read<LocationProvider>().isLocationPermissionGranted()) ...[
            Positioned(
              bottom: context.mediaQuery.padding.bottom + 72,
              right: 10,
              child: Container(
                margin: const EdgeInsetsDirectional.only(end: 12),
                child: InkWell(
                  onTap: () {
                    context.read<LocationProvider>().currentLocation();
                  },
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(72),
                      ),
                      elevation: 5,
                      borderOnForeground: false,
                      child: Container(
                        color: context.colorScheme.onPrimary,
                        child: AppImage.asset(
                          AppImages.currentLocation,
                          color: context.colorScheme.primary,
                          height: 40,
                          width: 40,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
          Positioned(
            top: context.mediaQuery.padding.top + 16,
            left: 16,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: CircleAvatar(
                backgroundColor: context.colorScheme.onSurfaceVariant,
                child: const BackIcon(),
              ),
            ),
          ),
        ],
      ),
      extendBody: true,
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {
                  context.read<LocationProvider>().addressView();
                },
                child: Center(
                  child: Text(
                    S.of(context).btnSelectLocation,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchDialog extends StatelessWidget {
  SearchDialog({Key? key, required this.controller}) : super(key: key);

  TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackIcon(),
        toolbarHeight: 72,
        titleSpacing: 0,
        title: Container(
          margin: const EdgeInsetsDirectional.only(end: 16),
          child: Hero(
            tag: "search_field",
            child: Material(
              type: MaterialType.transparency,
              child: GooglePlaceAutoCompleteTextField(
                googleAPIKey: 'AIzaSyC4TptnH24tPqvMG7uZXR1NT5u4eExh324',
                textEditingController: controller,
                inputDecoration: InputDecoration(
                  filled: true,
                  fillColor: context.colorScheme.surfaceVariant,
                  hintText: S.of(context).searchLocation,
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: context.colorScheme.surface)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: context.colorScheme.primary)),
                  disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: context.colorScheme.surface)),
                  errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: context.colorScheme.error)),
                  prefixIcon: InkWell(
                    onTap: () {},
                    child: const AppImage.asset(AppImages.search),
                  ),
                ),
                debounceTime: 800,
                // countries: const ["in", "fr"],
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (Prediction prediction) {},
                itmClick: (Prediction prediction) {
                  controller.text = prediction.description!;

                  controller.selection = TextSelection.fromPosition(TextPosition(offset: prediction.description!.length));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
