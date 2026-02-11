import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

class LocationPermissionView extends StatefulWidget {
  const LocationPermissionView({Key? key}) : super(key: key);

  static const String routeName = "location_permission_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const LocationPermissionView(),
    );
  }

  @override
  State<LocationPermissionView> createState() => _LocationPermissionViewState();
}

class _LocationPermissionViewState extends State<LocationPermissionView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).locationPermission),
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            context.watch<IndividualRegisterProvider>().permissionItemNew(
              context.watch<IndividualRegisterProvider>().locationSharing,
              title: S.of(context).locationSharingWith,
              isCheckBox: true,
            ),
            const Gap(20),
            context.watch<IndividualRegisterProvider>().permissionItemNew(context.watch<IndividualRegisterProvider>().allowNavigationLocation,
                title: S.of(context).allowNavigationToYourLocation,
                onChangeYes: (p0) => context.read<IndividualRegisterProvider>().onChange("allowNavigationLocation", p0),
                onChangeNo: (p0) => context.read<IndividualRegisterProvider>().onChange("allowNavigationLocation", p0)),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  context.read<IndividualRegisterProvider>().completeProfile();
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                ),
                child:
                Text(S.of(context).btnSaveChanges, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
              ),
            )),
      ),
    );
  }
}
