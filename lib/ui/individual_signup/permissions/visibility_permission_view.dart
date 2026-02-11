import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

class VisibilityPermissionView extends StatefulWidget {
  const VisibilityPermissionView({Key? key}) : super(key: key);

  static const String routeName = "visibility_permission_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const VisibilityPermissionView(),
    );
  }

  @override
  State<VisibilityPermissionView> createState() => _VisibilityPermissionViewState();
}

class _VisibilityPermissionViewState extends State<VisibilityPermissionView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).visibilityPermission),
      ),
      body: Consumer<IndividualRegisterProvider>(builder: (context, value, child) {
        return Container(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  value.permissionItemNew(value.locationSharing, title: "profile pic visibility", isCheckBox: true, type: 1),
                  const Gap(24),
                  value.permissionItemNew(value.locationSharing, title: "banner pic visibility", isCheckBox: true, type: 2),
                  const Gap(24),
                  value.permissionItemNew(value.statusVisibility,
                      title: S.of(context).statusVisibilityToThePublic,
                      onChangeYes: (p0) => value.onChange("statusVisibility", p0),
                      onChangeNo: (p0) => value.onChange("statusVisibility", p0)),
                ],
              ),
            ));
      }),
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
                child: Text(S.of(context).btnSaveChanges, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
              ),
            )),
      ),
    );
  }
}
