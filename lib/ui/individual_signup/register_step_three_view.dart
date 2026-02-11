import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../generated/l10n.dart';

class RegisterStepThreeView extends StatefulWidget {
  const RegisterStepThreeView({Key? key}) : super(key: key);

  static const String routeName = "/register_step_three_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const RegisterStepThreeView(),
    );
  }

  @override
  State<RegisterStepThreeView> createState() => _RegisterStepThreeViewState();
}

class _RegisterStepThreeViewState extends State<RegisterStepThreeView> {
  @override
  Widget build(BuildContext context) {
    return Consumer<IndividualRegisterProvider>(
      builder: (context, value, child) => Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
            color: context.colorScheme.background,
            image: const DecorationImage(
                image: AssetImage(
                  AppImages.bottomBg,
                ),
                alignment: Alignment.bottomRight)),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: CommonAppBar(
            title: Text(S.of(context).titleUserPermission),
          ),
          body: Padding(
            padding: const EdgeInsets.only(
              left: 24,
              right: 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(24),
                  CommonProfileTile(
                    title: S.of(context).location,
                    image: AppImage.asset(
                      AppImages.locationIconLarge,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<IndividualRegisterProvider>().openLocationPermission,
                    backgroundColor: const Color(0xFFFF7302),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).visibility,
                    image: AppImage.asset(
                      AppImages.eyeShow,
                      color: context.colorScheme.surface,
                      height: 18,
                    ),
                    onTap: context.read<IndividualRegisterProvider>().openVisibilityPermission,
                    backgroundColor: const Color(0xFF404EFF),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleChat,
                    image: AppImage.asset(
                      AppImages.chat,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<IndividualRegisterProvider>().openChatPermission,
                    backgroundColor: const Color(0xFF00CF73),
                  ),
                  const Gap(14),
                  CommonProfileTile(
                    title: S.of(context).titleDesignation,
                    image: AppImage.asset(
                      AppImages.designation,
                      color: context.colorScheme.surface,
                    ),
                    onTap: context.read<IndividualRegisterProvider>().openDesignationPermission,
                    backgroundColor: const Color(0xFFF152FF),
                  ),

                  /// Location sharing permission
                  /*const Gap(14),
                  permissionItemNew(
                    value.locationSharing,
                    title: S.of(context).locationSharingWith,
                    isCheckBox: true,
                  ),*/

                  /// Visibility Permission
                  /*const Gap(24),
                  value.permissionItemNew(value.locationSharing, title: "profile pic visibility", isCheckBox: true, type: 1),
                  const Gap(24),
                  value.permissionItemNew(value.locationSharing, title: "banner pic visibility", isCheckBox: true, type: 2),
                  // const Gap(24),
                  // permissionItemNew(value.pictureVisibility,
                  //     title: S.of(context).picVisibilityToThePublic,
                  //     onChangeYes: (p0) => value.onChange("pictureVisibility", p0),
                  //     onChangeNo: (p0) => value.onChange("pictureVisibility", p0)),
                  const Gap(24),
                  value.permissionItemNew(value.statusVisibility,
                      title: S.of(context).statusVisibilityToThePublic,
                      onChangeYes: (p0) => value.onChange("statusVisibility", p0),
                      onChangeNo: (p0) => value.onChange("statusVisibility", p0)),
                  // const Gap(20),
                  // permissionItemNew(value.postVisibility,
                  //     title: S.of(context).postsVisibilityToThePublic,
                  //     onChangeYes: (p0) => value.onChange("postVisibility", p0),
                  //     onChangeNo: (p0) => value.onChange("postVisibility", p0)),*/

                  /// Chat Permission
                  /*// const Gap(24),
                  // Text(
                  //   "Accept Messages",
                  //   style: context.textTheme.labelMedium
                  //       ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
                  // ),
                  const Gap(24),
                  value.permissionItemNew(value.acceptMessagesFromPublic,
                      title: S.of(context).acceptChatsFromPublicunknownUsers,
                      onChangeYes: (p0) => value.onChange("messageFromPublic", p0),
                      onChangeNo: (p0) => value.onChange("messageFromPublic", p0)),
                  const Gap(20),
                  value.permissionItemNew(value.acceptMessagesFromContactList,
                      title: S.of(context).acceptChatsFromNonlinkedUsersThatAreInYourPhone,
                      onChangeYes: (p0) => value.onChange("messageFromContact", p0),
                      onChangeNo: (p0) => value.onChange("messageFromContact", p0)),
                  const Gap(20),
                  value.permissionItemNew(value.acceptMessagesFromAdvertisements,
                      title: S.of(context).acceptAllMarketingAnd3rdPartyAdvertisements,
                      onChangeYes: (p0) => value.onChange("messageFromThirdParty", p0),
                      onChangeNo: (p0) => value.onChange("messageFromThirdParty", p0)),*/

                  /// Designation Permission
                  /*const Gap(20),
                  value.permissionItemNew(value.designationVisibility,
                      title: S.of(context).displayEmployerDesignationOnProfileView,
                      onChangeYes: (p0) => value.onChange("showEmployeeDesignation", p0),
                      onChangeNo: (p0) => value.onChange("showEmployeeDesignation", p0)),*/

                  /// location Permission
                  /*const Gap(20),
                  value.permissionItemNew(value.allowNavigationLocation,
                      title: S.of(context).allowNavigationToYourLocation,
                      onChangeYes: (p0) => value.onChange("allowNavigationLocation", p0),
                      onChangeNo: (p0) => value.onChange("allowNavigationLocation", p0)),
                  const Gap(20),*/

                  /*const Gap(20),
                permissionItemNew(context.watch<BusinessPermissionProvider>().employerDesignation,
                    title: "display employer designation on profile view?",
                    onChangeYes: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("employerDesignation", p0),
                    onChangeNo: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("employerDesignation", p0)),
                const Gap(20),*/
                ],
              ),
            ),
          ),

          /// Save button
          /*bottomNavigationBar: BottomAppBar(
            child: Padding(
                padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      value.completeProfile();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child:
                        Text(S.of(context).btnSaveChanges, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                  ),
                )),
          ),*/
        ),
      ),
    );
  }
}

class PermissionItemNew extends StatelessWidget {
  final String title;
  SingingCharacter character;
  void Function(SingingCharacter?)? onChangeYes;
  void Function(SingingCharacter?)? onChangeNo;
  final bool isCheckBox;

  PermissionItemNew(
    this.character, {
    Key? key,
    required this.title,
    this.onChangeYes,
    this.onChangeNo,
    this.isCheckBox = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.textTheme.titleMedium,
        ),
        const Gap(12),
        if (isCheckBox) ...[
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Selector<IndividualRegisterProvider, bool>(
                        selector: (context, provider) => provider.isPublicly,
                        builder: (context, value, child) {
                          return SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                                value: value,
                                onChanged: (value) {
                                  //read.onChangeCheckBox(value);
                                }),
                          );
                        }),
                    const Gap(4),
                    Text(
                      S.of(context).checkBoxPublicly,
                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    Selector<IndividualRegisterProvider, bool>(
                        selector: (context, provider) => provider.isLinkedUser,
                        builder: (context, value, child) {
                          return SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                                value: value,
                                onChanged: (value) {
                                  //read.onChangeCheckBox(value);
                                }),
                          );
                        }),
                    const Gap(4),
                    Text(
                      S.of(context).checkBoxLinkedUsers,
                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Selector<IndividualRegisterProvider, bool>(
                        selector: (context, provider) => provider.isWithBeemz,
                        builder: (context, value, child) {
                          return SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                                value: value,
                                onChanged: (value) {
                                  //read.onChangeCheckBox(value);
                                }),
                          );
                        }),
                    const Gap(4),
                    Text(
                      S.of(context).checkBoxWithBeemz,
                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    Selector<IndividualRegisterProvider, bool>(
                        selector: (context, provider) => provider.isNotShare,
                        builder: (context, value, child) {
                          return SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                                value: value,
                                onChanged: (value) {
                                  //read.onChangeCheckBox(value);
                                }),
                          );
                        }),
                    const Gap(4),
                    Text(
                      S.of(context).checkBoxNotShared,
                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ] else ...[
          Row(mainAxisSize: MainAxisSize.min, children: [
            Row(
              children: [
                Radio<SingingCharacter>(
                  value: SingingCharacter.Yes,
                  groupValue: character,
                  onChanged: onChangeYes,
                ),
                Text(
                  S.of(context).yes,
                  style: context.textTheme.titleMedium?.copyWith(
                      color: character.name == "Yes" ? context.colorScheme.onSecondary : context.colorScheme.surfaceVariant),
                )
              ],
            ),
            Row(
              children: [
                Radio<SingingCharacter>(
                  value: SingingCharacter.No,
                  groupValue: character,
                  onChanged: onChangeNo,
                ),
                Text(
                  S.of(context).no,
                  style: context.textTheme.titleMedium?.copyWith(
                      color: character.name == "No" ? context.colorScheme.onSecondary : context.colorScheme.surfaceVariant),
                )
              ],
            ),
          ]),
        ]
      ],
    );
  }
}
