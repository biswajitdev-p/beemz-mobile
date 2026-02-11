import 'dart:io';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/ui/individual_signup/register_step_three_view.dart';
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

class BusinessRegistrationStepTwo extends StatefulWidget {
  const BusinessRegistrationStepTwo({Key? key}) : super(key: key);

  static const String routeName = "/business_registration_step_two";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const BusinessRegistrationStepTwo(),
    );
  }

  @override
  State<BusinessRegistrationStepTwo> createState() => _BusinessRegistrationStepTwoState();
}

class _BusinessRegistrationStepTwoState extends State<BusinessRegistrationStepTwo> {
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
          appBar: AppBar(
            leading: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const AppImage.asset(AppImages.backArrow)),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(RegisterStepThreeView.routeName);
                },
                child: Text(
                  S.of(context).btnSkip,
                  style: context.textTheme.headlineLarge
                      ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Form(
                key: value.businessSecondStepFormKey,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 24,
                    right: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(44),
                      Text(
                        S.of(context).titleBusinessRegistration,
                        style: context.textTheme.headlineMedium,
                      ),
                      const Gap(8),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                                text: 'Step 2 / ${value.totalStep} ',
                                style: context.textTheme.titleLarge),
                            TextSpan(
                                text: S.of(context).optional,
                                style: context.textTheme.titleLarge
                                    ?.copyWith(color: context.colorScheme.surfaceVariant)),
                          ],
                        ),
                      ),
                      const Gap(30),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          S.of(context).titleBusinessPicture,
                          style: context.textTheme.labelLarge,
                        ),
                      ),
                      const Gap(8),
                      value.businessProfileImagePath == null
                          ? GestureDetector(
                              onTap: () {
                                value.getImage(ImagePickerSelection.BusinessProfile);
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
                                  child: Image.file(
                                    File(value.businessProfileImagePath ?? ""),
                                    fit: BoxFit.cover,
                                    height: 96,
                                    width: 95,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 14),
                                  child: SizedBox(
                                      width: 155,
                                      child: ElevatedButton(
                                          onPressed: () {
                                            value.getImage(ImagePickerSelection.BusinessProfile);
                                          },
                                          child: Text(S.of(context).btnChangePhoto))),
                                ),
                              ],
                            ),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessSecondaryMobileController,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        validator: validateMobileNumber,
                        decoration: InputDecoration(
                          hintText: S.of(context).decSecondaryPhoneNumber,
                          hintStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.country,
                            onCountrySelected: (value) {},
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessAlternativeMobileController,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        validator: validateMobileNumber,
                        decoration: InputDecoration(
                          hintText: S.of(context).decAlternativePhoneNumber,
                          hintStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.country,
                            onCountrySelected: (value) {},
                          ),
                        ),
                      ),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 24),
                            child: TextFormField(
                              controller: value.addressControllerList[index].controller,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelStyle: context.textTheme.labelLarge
                                    ?.copyWith(color: context.colorScheme.surfaceVariant),
                                label: Text(S.of(context).decHomeAddress),
                              ),
                            ),
                          );
                        },
                        itemCount: value.addressControllerList.length,
                      ),
                      value.addressControllerList.first.controller.text.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: SizedBox(
                                  width: 155,
                                  child: ElevatedButton(
                                      onPressed: () {
                                        value.addAddress();
                                      },
                                      child: Text(S.of(context).btnAddMore))),
                            )
                          : const SizedBox.shrink(),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessRegistrationNumberController,
                        textInputAction: TextInputAction.next,
                        validator: validateEmail,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decBusinessRegistrationNumber),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessAccountNumberController,
                        textInputAction: TextInputAction.next,
                        validator: validateEmail,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decBankAccountNumber),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessDebitCardNumberController,
                        textInputAction: TextInputAction.next,
                        validator: validateEmail,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decCreditDebitCardNumber),
                        ),
                      ),
                      const Gap(24),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: value.businessCardExpiryDateController,
                              textInputAction: TextInputAction.next,
                              validator: validateEmail,
                              decoration: InputDecoration(
                                labelStyle: context.textTheme.labelLarge
                                    ?.copyWith(color: context.colorScheme.surfaceVariant),
                                label: Text(S.of(context).decCardExpiryDate),
                              ),
                            ),
                          ),
                          const Gap(17),
                          Expanded(
                            child: TextFormField(
                              controller: value.businessCardCVVDateController,
                              textInputAction: TextInputAction.next,
                              validator: validateEmail,
                              decoration: InputDecoration(
                                labelStyle: context.textTheme.labelLarge
                                    ?.copyWith(color: context.colorScheme.surfaceVariant),
                                label: Text(S.of(context).decCardCVV),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.businessAdvertisementMessageController,
                        textInputAction: TextInputAction.next,
                        validator: validateEmail,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decAdvertisementMessage),
                        ),
                      ),
                      const Gap(30),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          S.of(context).titleAdvertisementVideoPhoto,
                          style: context.textTheme.labelLarge,
                        ),
                      ),
                      const Gap(8),
                      value.businessAdvertisementFilePathThumb == null
                          ? GestureDetector(
                              onTap: () {
                                value.pickMedia();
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
                                          S.of(context).btnUploadMedia,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(color: context.colorScheme.surfaceVariant),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : SizedBox(
                              width: 96,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.file(
                                      File(value.businessAdvertisementFilePathThumb ?? ""),
                                      fit: BoxFit.cover,
                                      height: 96,
                                      width: 95,
                                    ),
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        value.removeAdvertisementMedia();
                                      },
                                      child: Align(
                                          alignment: Alignment.topRight,
                                          child: AppImage.asset(
                                            color: context.colorScheme.primary,
                                            AppImages.btnClose,
                                            width: 30,
                                            height: 30,
                                          ))),
                                ],
                              ),
                            ),
                      const Gap(24),
                      value.audioPath.isNullOrEmpty == true
                          ? GestureDetector(
                              onTap: () {
                                value.onRecordAudio();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: context.colorScheme.surfaceVariant),
                                    borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 15, bottom: 15, left: 20),
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Row(
                                      children: [
                                        const AppImage.asset(AppImages.mic),
                                        const Gap(10),
                                        Text(
                                          S.of(context).decRecordAudio,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(color: context.colorScheme.onSecondary),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(S.of(context).introAudio,
                                    style: context.textTheme.headlineLarge?.copyWith(
                                        fontSize: 16, color: context.colorScheme.onSecondary)),
                                GestureDetector(
                                  onTap: () {
                                    value.onPlayTap();
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: AppImage.asset(
                                      AppImages.playRecordedAudio,
                                      width: 12,
                                      height: 16,
                                    ),
                                  ),
                                )
                              ],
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
                      value.toThirdStep();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child: Text(S.of(context).btnNext,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                  ),
                )),
          ),
        ),
      ),
    );
  }
}
