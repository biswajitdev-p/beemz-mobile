import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class DesignationPermissionView extends StatefulWidget {
  const DesignationPermissionView({Key? key}) : super(key: key);

  static const String routeName = "designation_permission_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const DesignationPermissionView(),
    );
  }

  @override
  State<DesignationPermissionView> createState() => _DesignationPermissionViewState();
}

class _DesignationPermissionViewState extends State<DesignationPermissionView> {

  @override
  void initState() {
    // context.read<IndividualRegisterProvider>().getAllBusiness();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).designationPermission),
      ),
      body: Consumer<IndividualRegisterProvider>(builder: (context, value, child) {
        return Container(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                value.permissionItemNew(value.designationVisibility,
                    title: S.of(context).displayEmployerDesignationOnProfileView,
                    onChangeYes: (p0) => value.onChange("showEmployeeDesignation", p0),
                    onChangeNo: (p0) => value.onChange("showEmployeeDesignation", p0)),
                const Gap(24),
                if (value.designationVisibility == SingingCharacter.Yes) ...[
                  const Divider(),
                  const Gap(24),
                  InkWell(
                    onTap: () {
                      value.changeEmployeeDesignation();
                    },
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "select employee designation on your profile",
                            style: context.textTheme.titleMedium,
                          ),
                        ),
                        const Gap(12),
                        AppImage.asset(
                          AppImages.statusIcon,
                          color: context.colorScheme.surfaceVariant,
                          height: 18,
                          width: 18,
                        )
                      ],
                    ),
                  ),
                  const Gap(24),
                  Text(
                    "selected employee designation",
                    style: context.textTheme.titleMedium?.copyWith(fontSize: 16),
                  ),
                  if(value.selectedEmployeeBusinessData != null)...[
                    const Gap(4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              color: AppColor.lightGray,
                              borderRadius: BorderRadius.circular(8)
                          ),
                          child: const AppImage.asset(
                            AppImages.businessIcon,
                            height: 26,
                            width: 26,
                            fit: BoxFit.cover,
                            // color: context.colorScheme.primary,
                          ),
                        ),
                        const Gap(8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${value.selectedEmployeeBusinessData?.businessName} - ${value.selectedEmployeeBusinessData?.businessLocationName}",
                              style: context.textTheme.bodyMedium?.copyWith(fontSize: 14),
                            ),
                            Row(
                              children: [
                                AppImage.asset(
                                  AppImages.bagIcon,
                                  height: 16,
                                  width: 16,
                                  fit: BoxFit.cover,
                                  color: context.colorScheme.primary,
                                ),
                                const Gap(4),
                                Text(
                                  "${value.selectedEmployeeBusinessData?.designation}",
                                  style: context.textTheme.bodyMedium?.copyWith(fontSize: 14,color: context.colorScheme.primary),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                  const Gap(24),
                  const Divider(),
                  const Gap(24),
                  value.permissionItemNew(value.designationVisibility, title: "designation display based on", isCheckBox: true, type: 3),
                ],
              ],
            ),
          ),
        );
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
