import 'package:beemz/ui/multiple_business_address/multiple_business_address.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'business_map_provider.dart';

class BusinessMapView extends StatefulWidget {
  BusinessMapView({Key? key, required this.argument}) : super(key: key);
  LatLongs argument;
  static const String routeName = "/business_map_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as LatLongs;
    return ChangeNotifierProvider(
      create: (context) => BusinessMapProvider(context),
      child: BusinessMapView(argument: argument),
    );
  }

  @override
  State<BusinessMapView> createState() => _BusinessMapViewState();
}

class _BusinessMapViewState extends State<BusinessMapView> {
  @override
  Widget build(BuildContext context) {
    context.read<BusinessMapProvider>().lat = widget.argument.lat!;
    context.read<BusinessMapProvider>().long = widget.argument.long!;
  //  Log.success("Lat ::- ${widget.argument.lat}");
   // Log.success("Long ::- ${widget.argument.long}");
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            zoomControlsEnabled: false,
            compassEnabled: false,
            mapToolbarEnabled: false,
            myLocationButtonEnabled: false,
            scrollGesturesEnabled: false,
            zoomGesturesEnabled: false,
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              zoom: 16,
              target: LatLng(widget.argument.lat ?? 0.0, widget.argument.long ?? 0.0),
            ),
            markers: <Marker>{
              Marker(
                markerId: const MarkerId("1"),
                position: LatLng(widget.argument.lat!, widget.argument.long!),
                icon: BitmapDescriptor.defaultMarker,
              )
            },
          ),
          Positioned(
            top: 40,
            left: 20,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: CircleAvatar(
                backgroundColor: AppColor.primaryDark,
                child: AppImage.asset(
                  AppImages.backArrow,
                  color: context.colorScheme.surface,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
