import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../common/validator.dart';
import '../../generated/l10n.dart';
import '../../widgets/country_picker.dart';

class RegisterStepTwoView extends StatefulWidget {
  const RegisterStepTwoView({Key? key}) : super(key: key);

  static const String routeName = "/register_step_two_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const RegisterStepTwoView(),
    );
  }

  @override
  State<RegisterStepTwoView> createState() => _RegisterStepTwoViewState();
}

class _RegisterStepTwoViewState extends State<RegisterStepTwoView> {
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
            title: Text(S.of(context).titleProfileInformation),
          ),
          body: SingleChildScrollView(
            child: Form(
                key: value.secondStepFormKey,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 24,
                    right: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /*const Gap(44),
                      Text(
                        S.of(context).btnCompleteProfile,
                        style: context.textTheme.headlineMedium,
                      ),
                      const Gap(8),
                      Text(
                        S.of(context).titleCompleteYourProfile,
                        style: context.textTheme.titleLarge,
                      ),*/
                      const Gap(30),
                      Text(
                        S.of(context).textProfilePicture,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      value.profileImageServerPath.isNullOrEmpty
                          ? GestureDetector(
                              onTap: () {
                                value.getImage(ImagePickerSelection.Profile);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: context.colorScheme.surfaceVariant),
                                    borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 25, bottom: 25),
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Column(
                                      children: [
                                        const AppImage.asset(AppImages.uploadImagePlaceholder),
                                        const Gap(7),
                                        Text(
                                          S.of(context).uploadPhoto,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: AppImage.network(
                                    Singletons.I.environment.config.imageUrl + value.profileImageServerPath.toString(),
                                    fit: BoxFit.cover,
                                    radius: 8,
                                    height: 96,
                                    width: 96,
                                    placeHolder: AppImages.placeholderSquare,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 14),
                                  child: SizedBox(
                                      width: 155,
                                      child: ElevatedButton(
                                          onPressed: () {
                                            value.getImage(ImagePickerSelection.Profile);
                                          },
                                          child: Text(S.of(context).btnChangePhoto))),
                                ),
                              ],
                            ),
                      const Gap(24),
                      TextFormField(
                        minLines: 5,
                        //maxLength: 1000,
                        maxLines: 5,
                        controller: value.bioController,
                        //validator: validateBio,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [LengthLimitingTextInputFormatter(1000)],
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decUserBioMax200Character),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.userStatusController,
                        textInputAction: TextInputAction.next,

                        //validator: validateStatus,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decUserStatus),
                          suffixIcon: InkWell(
                            onTap: () {
                              context.read<IndividualRegisterProvider>().showStatusDialog();
                            },
                            child: getEditIcon(),
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.userNameController,
                        textInputAction: TextInputAction.next,
                        //maxLength: 20,
                        //validator: validateUserName,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).labelUserName),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.fullNameController,
                        validator: validateFullName,
                        readOnly: value.letChangeFullName,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
                        ],
                        // maxLength: 30,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).hintFullName),
                          suffixIcon: InkWell(
                            onTap: () {
                              if((Singletons.I.pref.userData?.email ?? "").isEmpty && (Singletons.I.pref.userData?.mobile ?? "").isEmpty){
                                context
                                    .read<IndividualRegisterProvider>()
                                    .showAddEmailOrMobileDialog();
                              } else {
                                context
                                    .read<IndividualRegisterProvider>()
                                    .openChangeMobileEmail(change: ChangeData.fullName);
                              }
                            },
                            child: getEditIcon(),
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.primaryMobileController,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        //readOnly: value.letChangeMobile ?? false,
                        readOnly: true,
                        //validator: validateMobileNumber,
                        decoration: InputDecoration(
                          hintText: S.of(context).hintPhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.personalNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(v, MobileNumberType.Personal);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<IndividualRegisterProvider>()
                                  .openChangeMobileEmail(change: ChangeData.mobile);
                            },
                            child: getEditIcon(),
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.emailController,
                        textInputAction: TextInputAction.next,
                        // readOnly: value.letChangeEmail ?? false,
                        readOnly: true,
                        //enabled: value.emailController.text.isEmpty,
                        //validator: validateEmail,
                        decoration: InputDecoration(
                            labelStyle:
                                context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            label: Text(S.of(context).hintEmail),
                            suffixIcon: InkWell(
                              onTap: () {
                                context
                                    .read<IndividualRegisterProvider>()
                                    .openChangeMobileEmail(change: ChangeData.email);
                              },
                              child: getEditIcon(),
                            )),
                      ),
                      const Gap(24),
                      Text(
                        S.of(context).titleOptionalInformation,
                        style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.secondaryMobileController,
                        textInputAction: TextInputAction.next,
                        validator: value.secondaryMobileController.text.trim().isNotEmpty ? validateMobileNumber : null,
                        readOnly: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        decoration: InputDecoration(
                          hintText: S.of(context).decSecondaryPhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.secondaryProfileNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(v, MobileNumberType.Secondary);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<IndividualRegisterProvider>()
                                  .openChangeMobileEmail(change: ChangeData.secondaryMobile);
                            },
                            child: getEditIcon(),
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.alternativeMobileController,
                        textInputAction: TextInputAction.next,
                        readOnly: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        validator:
                            value.alternativeMobileController.text.trim().isNotEmpty ? validateMobileNumber : null,
                        decoration: InputDecoration(
                          hintText: S.of(context).decAlternativePhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.alternativeNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(v, MobileNumberType.Alternative);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<IndividualRegisterProvider>()
                                  .openChangeMobileEmail(change: ChangeData.alternativeMobile);
                            },
                            child: getEditIcon(),
                          ),
                        ),
                      ),
                      const Gap(24),
                    ],
                  ),
                )),
          ),
          bottomNavigationBar: BottomAppBar(
            child: Padding(
                padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      value.saveProfile();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child: Text(S.of(context).btnSaveChanges,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                  ),
                )),
          ),
        ),
      ),
    );
  }

  getEditIcon() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: AppImage.asset(
        AppImages.statusIcon,
        color: context.colorScheme.surfaceVariant,
        height: 8,
        width: 8,
      ),
    );
  }
}
