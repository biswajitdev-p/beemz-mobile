import 'dart:io';

import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import 'add_address_provider.dart';

class AddAddressView extends StatefulWidget {
  const AddAddressView({Key? key}) : super(key: key);

  static const String routeName = "add_address_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as AddressArgument;
    return ChangeNotifierProvider(
      create: (context) =>
          AddAddressProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode), addressArgument: args),
      child: const AddAddressView(),
    );
  }

  @override
  State<AddAddressView> createState() => _AddAddressViewState();
}

class _AddAddressViewState extends State<AddAddressView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          context.read<AddAddressProvider>().addressArgument?.type != "updateAddress" ? S.of(context).addNewAddress : S.of(context).businessLocation,
        ),
        onBackTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        child: Form(
          key: context.read<AddAddressProvider>().formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (context.watch<AddAddressProvider>().profileImageServerPath.isNullOrEmpty &&
                    context.watch<AddAddressProvider>().profileImagePath.isNullOrEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                    child: GestureDetector(
                      onTap: () {
                        context.read<AddAddressProvider>().getImage();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: context.colorScheme.surfaceVariant), borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 25, bottom: 25),
                          child: Align(
                            alignment: Alignment.center,
                            child: Column(
                              children: [
                                const AppImage.asset(AppImages.uploadImagePlaceholder),
                                const Gap(7),
                                Text(
                                  S.of(context).uploadYourBusinessLogo,
                                  style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: context.watch<AddAddressProvider>().profileImageServerPath.isNullOrEmpty
                              ? ClipRRect(
                                  clipBehavior: Clip.hardEdge,
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(
                                      context.read<AddAddressProvider>().profileImagePath,
                                    ),
                                    height: 96,
                                    width: 96,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : AppImage.network(
                                  "${Singletons.I.environment.config.imageUrl}${context.watch<AddAddressProvider>().profileImageServerPath}",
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
                                    context.read<AddAddressProvider>().getImage();
                                  },
                                  child: Text(S.of(context).btnChangePhoto))),
                        ),
                      ],
                    ),
                  ),
                const Gap(24),
                if (context.read<AddAddressProvider>().addressArgument?.type == "updateAddress") ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: TextFormField(
                      controller: context.watch<AddAddressProvider>().businessNameController,
                      keyboardType: TextInputType.text,
                      validator: validateBusinessName,
                      readOnly: context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress ? true : false,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: (S.of(context).businessName),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: TextFormField(
                      controller: context.watch<AddAddressProvider>().businessNameController,
                      keyboardType: TextInputType.text,
                      validator: validateBusinessName,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: (S.of(context).businessName),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
                const Gap(24),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: TextFormField(
                    controller: context.watch<AddAddressProvider>().locationNameController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return S.of(context).pleaseEnterBusinessLocationName;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: (S.of(context).businessLocationName),
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                  ),
                ),
                const Gap(24),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: TextFormField(
                    controller: context.watch<AddAddressProvider>().addressController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: validateAddress,
                    decoration: InputDecoration(
                      hintText: (S.of(context).physicalAddress),
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                  ),
                ),
                const Gap(24),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: OutlinedButton(
                    onPressed: () {
                      context.read<AddAddressProvider>().openMap();
                    },
                    style: ButtonStyle(
                      shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
                    ),
                    child: Text(
                      S.of(context).btnSelectAddressFromMap,
                      style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
                ),
                const Gap(24),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: TextFormField(
                    controller: context.watch<AddAddressProvider>().descriptionController,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: validateDesc,
                    decoration: InputDecoration(
                      hintText: (S.of(context).Description),
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                  ),
                ),
                const Gap(24),
                if (context.read<AddAddressProvider>().addressArgument?.type == "updateAddress") ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: TextFormField(
                      controller: context.watch<AddAddressProvider>().emailController,
                      keyboardType: TextInputType.text,
                      readOnly: context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress ? true : false,
                      textInputAction: TextInputAction.next,
                      validator: context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress ? null : validateEmail,
                      decoration: InputDecoration(
                        hintText: (S.of(context).email),
                        fillColor: (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress)
                            ? context.colorScheme.surfaceVariant.withOpacity(0.2)
                            : context.colorScheme.onPrimary,
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: TextFormField(
                      controller: context.watch<AddAddressProvider>().emailController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      validator: validateEmail,
                      decoration: InputDecoration(
                        hintText: (S.of(context).email),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
                const Gap(24),
                if (context.read<AddAddressProvider>().addressArgument?.type == "updateAddress") ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: Container(
                      child: TextFormField(
                        controller: context.watch<AddAddressProvider>().mobileController,
                        textInputAction: TextInputAction.done,
                        readOnly: (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress &&
                                context.read<AddAddressProvider>().addressArgument?.type == "updateAddress")
                            ? true
                            : false,
                        enabled: !(context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        validator: (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress &&
                                context.read<AddAddressProvider>().addressArgument?.type == "updateAddress")
                            ? null
                            : validateMobileNumber,
                        decoration: InputDecoration(
                          hintText: "123 456 7890",
                          fillColor: (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress)
                              ? context.colorScheme.surfaceVariant.withOpacity(0.2)
                              : context.colorScheme.onPrimary,
                          prefixIcon: CountryPicker(
                            country: context.read<AddAddressProvider>().country,
                            onCountrySelected: context.read<AddAddressProvider>().selectedCountry,
                            color: (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress)
                                ? context.colorScheme.surfaceVariant.withOpacity(0.2)
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: TextFormField(
                      controller: context.watch<AddAddressProvider>().mobileController,
                      textInputAction: TextInputAction.done,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(12),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                      validator: validateMobileNumber,
                      decoration: InputDecoration(
                        hintText: "123 456 7890",
                        prefixIcon: CountryPicker(
                          country: context.read<AddAddressProvider>().country,
                          onCountrySelected: context.read<AddAddressProvider>().selectedCountry,
                        ),
                      ),
                    ),
                  ),
                ],
                if (context.read<AddAddressProvider>().addressArgument?.type == "updateAddress" &&
                    (context.read<AddAddressProvider>().addressArgument!.businessAddress!.primaryAddress)) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                    child: Text(
                      "update your contact details in the business profile section",
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
                    ),
                  ),
                ] else ...[
                  const Gap(20),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(right: 20, left: 20, top: 20, bottom: context.mediaQueryPadding.bottom),
        child: ElevatedButton(
          onPressed: () {
            if (context.read<AddAddressProvider>().profileImageServerPath.isNullOrEmpty || !context.read<AddAddressProvider>().profileImagePath.isNullOrEmpty) {
              context.read<AddAddressProvider>().uploadImage();
            } else {
              context.read<AddAddressProvider>().saveAddress();
            }
          },
          child: Text(
            context.read<AddAddressProvider>().addressArgument?.type != "updateAddress" ? S.of(context).saveAddress : S.of(context).updateAddress,
            style: context.textTheme.headlineLarge?.copyWith(
              color: context.colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
