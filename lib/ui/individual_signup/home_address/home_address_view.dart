import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/google_place_flutter/lib/model/prediction.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/group_details/group_details_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'home_address_provider.dart';

class HomeAddressView extends StatefulWidget {
  const HomeAddressView({Key? key}) : super(key: key);

  static const String routeName = "/home_address_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeAddressProvider(context),
      child: const HomeAddressView(),
    );
  }

  @override
  State<HomeAddressView> createState() => _HomeAddressViewState();
}

class _HomeAddressViewState extends State<HomeAddressView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).decHomeAddress),
      ),
      body: Column(
        children: [
          CommonTrustSettingSnackBar(
              status: Singletons.I.pref.userData?.trustDetails?.address ?? 0,
              from: S.of(context).decHomeAddress),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Form(
                  key: context.read<HomeAddressProvider>().formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          S
                              .of(context)
                              .selectCoordinateFromMapAndYouCanModifyTheHome,
                          style: context.textTheme.displayMedium),
                      const Gap(16),
                      /* GooglePlaceAutoCompleteTextField(
                          textEditingController: context.watch<HomeAddressProvider>().searchController,
                          googleAPIKey: context.read<HomeAddressProvider>().apiKey,
                          inputDecoration: InputDecoration(hintText: "Search your location"),
                          debounceTime: 800,
                          countries: ["in", "fr"],
                          isLatLngRequired: true,
                          getPlaceDetailWithLatLng: (Prediction? prediction) {
                            context.read<HomeAddressProvider>().onPlaceSelect(prediction);
                          },
                          itmClick: (Prediction prediction) {}),
                      const Gap(22),
                      Center(child: Text(S.of(context).textOr, style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant))),
                      const Gap(22),*/
                      TextFormField(
                        controller: context
                            .watch<HomeAddressProvider>()
                            .homeAddressController,
                        textInputAction: TextInputAction.done,
                        maxLines: 3,
                        minLines: 1,
                        readOnly: !context
                            .read<HomeAddressProvider>()
                            .isHomeAddressReadyToUpdate,
                        validator: validateAddress,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decHomeAddress),
                        ),
                      ),
                      const Gap(22),
                      OutlinedButton(
                        onPressed: () {
                          if (context
                              .read<HomeAddressProvider>()
                              .isHomeAddressReadyToUpdate) {
                            context
                                .read<HomeAddressProvider>()
                                .openMap(ImagePickerSelection.Id);
                          } else {
                            context
                                .read<HomeAddressProvider>()
                                .showUpdateDialog(
                                  title: S.of(context).homeAddressVerification,
                                  desc:
                                      S.of(context).homeAddressVerificationDesc(
                                            context
                                                .read<HomeAddressProvider>()
                                                .homeRemainingDays,
                                          ),
                                );
                          }
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0))),
                        ),
                        child: Text(
                          S.of(context).btnSelectAddressFromMap,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium
                              ?.copyWith(color: context.colorScheme.primary),
                        ),
                      ),
                      /*if (!context
                          .read<HomeAddressProvider>()
                          .isHomeAddressReadyToUpdate) ...[
                        const Gap(8),
                        Text(
                            "home address must be completed monthly. your next verification will be in ${context.read<HomeAddressProvider>().homeRemainingDays}",
                            style: context.textTheme.labelLarge?.copyWith(fontStyle: FontStyle.italic,color: AppColor.error,fontSize: 12)),
                      ],*/
                      if (context
                          .watch<HomeAddressProvider>()
                          .address
                          .isNotEmpty /* ||
                          context.watch<HomeAddressProvider>().homeAddressController.text.isNotEmpty*/
                      ) ...[
                        const Gap(24),
                        Image.network(
                            'https://maps.googleapis.com/maps/api/staticmap?center=${context.read<HomeAddressProvider>().lat},${context.read<HomeAddressProvider>().long}&&markers=color:red%7C${context.read<HomeAddressProvider>().lat},${context.read<HomeAddressProvider>().long}&zoom=18&key=${context.read<HomeAddressProvider>().apiKey}&size=500x200')
                        // 'https://maps.googleapis.com/maps/api/staticmap?center=${context.read<HomeAddressProvider>().lat},${context.read<HomeAddressProvider>().long}&markers=icon:https://i.pinimg.com/originals/fc/48/7b/fc487b390a02aa1e82be4c32dd53b0ab.jpg|${context.read<HomeAddressProvider>().lat},${context.read<HomeAddressProvider>().long}&zoom=18&key=${context.read<HomeAddressProvider>().apiKey}&size=500x500')
                        /*Expanded(
                            child:
                            GoogleMap(
                              zoomControlsEnabled: false,
                              zoomGesturesEnabled: false,
                              scrollGesturesEnabled: false,
                              mapType: MapType.normal,
                              initialCameraPosition: CameraPosition(zoom: 17, target: LatLng(context.read<HomeAddressProvider>().lat, context.read<HomeAddressProvider>().long)),
                              markers: context.read<HomeAddressProvider>().markers,
                              onMapCreated: (controller) {
                                Log.debug("MapCreate");
                                context.read<HomeAddressProvider>().onMapCreated(controller);
                              },
                            )
                          )*/
                      ],
                      const Gap(26),
                      Text(S.of(context).temporaryAddress,
                          style: context.textTheme.displayMedium),
                      const Gap(4),
                      Text("update daily when travelling away from home",
                          style: context.textTheme.bodySmall
                              ?.copyWith(fontSize: 14)),
                      const Gap(12),
                      TextFormField(
                        controller: context
                            .watch<HomeAddressProvider>()
                            .tempAddressController,
                        textInputAction: TextInputAction.done,
                        maxLines: 3,
                        minLines: 1,
                        readOnly: !context
                            .read<HomeAddressProvider>()
                            .isTempAddressReadyToUpdate,
                        //validator: validateAddress,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).temporaryAddress),
                        ),
                      ),
                      const Gap(22),
                      OutlinedButton(
                        onPressed: () {
                          if (context
                              .read<HomeAddressProvider>()
                              .isTempAddressReadyToUpdate) {
                            context.read<HomeAddressProvider>().openMap(
                                ImagePickerSelection.Id,
                                isFromTemp: true);
                          } else {
                            context
                                .read<HomeAddressProvider>()
                                .showUpdateDialog(
                              title: S.of(context).tempAddressVerification,
                              desc:
                              S.of(context).tempAddressVerificationDesc(
                                context
                                    .read<HomeAddressProvider>()
                                    .tempRemainingHours,
                              ),
                            );
                          }
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0))),
                        ),
                        child: Text(
                          S.of(context).btnTemporaryAddressFromMap,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium
                              ?.copyWith(color: context.colorScheme.primary),
                        ),
                      ),
                      if (context
                          .watch<HomeAddressProvider>()
                          .tempAddress
                          .isNotEmpty) ...[
                        const Gap(24),
                        Image.network(
                            'https://maps.googleapis.com/maps/api/staticmap?center=${context.read<HomeAddressProvider>().tempLat},${context.read<HomeAddressProvider>().tempLong}&&markers=color:red%7C${context.read<HomeAddressProvider>().tempLat},${context.read<HomeAddressProvider>().tempLong}&zoom=18&key=${context.read<HomeAddressProvider>().apiKey}&size=500x200')
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.only(
              left: 15, right: 15, bottom: context.bottomInset + 8),
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                if (context.read<HomeAddressProvider>().isButtonDisplay) {
                  context.read<HomeAddressProvider>().submitHomeAddress();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    context.watch<HomeAddressProvider>().isButtonDisplay
                        ? context.colorScheme.primary
                        : context.colorScheme.surfaceVariant,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
              ),
              child: Text(S.of(context).btnSaveChanges,
                  style: context.textTheme.headlineLarge?.copyWith(
                      fontSize: 16, color: context.colorScheme.surface)),
            ),
          ),
        ),
      ),
    );
  }
}
