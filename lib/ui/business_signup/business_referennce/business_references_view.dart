import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import 'business_references_provider.dart';

class BusinessReferencesView extends StatefulWidget {
  const BusinessReferencesView({Key? key}) : super(key: key);

  static const String routeName = "/businessReferences";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => BusinessReferencesProvider(context,args),
      child: const BusinessReferencesView(),
    );
  }

  @override
  State<BusinessReferencesView> createState() => _BusinessReferencesViewState();
}

class _BusinessReferencesViewState extends State<BusinessReferencesView> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
        appBar: CommonAppBar(title: const Text("")),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: context.watch<BusinessReferencesProvider>().referenceFromKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(44),
                  Text(
                    S.of(context).titleReferences,
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(10),
                  Text(
                    S.of(context).decAddYourReferences,
                    style: context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(30),
                  ReferenceItem(
                      provider: context.watch<BusinessReferencesProvider>(),
                      title: S.of(context).title1stReference,
                      nameController: context.watch<BusinessReferencesProvider>().firstReferenceNameController,
                      mobileNumberController:
                          context.watch<BusinessReferencesProvider>().firstReferenceNumberController,
                      emailController: context.watch<BusinessReferencesProvider>().firstReferenceEmailController,
                      country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode),
                      index: 1),
                  const Gap(24),
                  ReferenceItem(
                      provider: context.watch<BusinessReferencesProvider>(),
                      title: S.of(context).title2ndReference,
                      nameController: context.watch<BusinessReferencesProvider>().secondReferenceNameController,
                      mobileNumberController:
                          context.watch<BusinessReferencesProvider>().secondReferenceNumberController,
                      emailController: context.watch<BusinessReferencesProvider>().secondReferenceEmailController,
                      country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode),
                      index: 2),
                  const Gap(24),
                  ReferenceItem(
                      provider: context.watch<BusinessReferencesProvider>(),
                      title: S.of(context).title3rdReference,
                      nameController: context.watch<BusinessReferencesProvider>().thirdReferenceNameController,
                      mobileNumberController:
                          context.watch<BusinessReferencesProvider>().thirdReferenceNumberController,
                      emailController: context.watch<BusinessReferencesProvider>().thirdReferenceEmailController,
                      country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode),
                      index: 3),
                  const Gap(30),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
              padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<BusinessReferencesProvider>().saveReference();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).btnSubmit,
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                ),
              )),
        ),
      ),
    );
  }
}

class ReferenceItem extends StatefulWidget {
  final String title;
  final Country country;
  final BusinessReferencesProvider provider;
  final TextEditingController nameController;
  final TextEditingController mobileNumberController;
  final TextEditingController emailController;
  final int index;

  const ReferenceItem(
      {required this.provider,
      required this.title,
      required this.nameController,
      required this.mobileNumberController,
      required this.emailController,
      required this.country,
      required this.index,
      Key? key})
      : super(key: key);

  @override
  State<ReferenceItem> createState() => _ReferenceItemState();
}

class _ReferenceItemState extends State<ReferenceItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.onSecondary),
        ),
        const Gap(12),
        TextFormField(
          controller: widget.nameController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
            label: Text(S.of(context).textUserName),
          ),
        ),
        const Gap(24),
        TextFormField(
          controller: widget.mobileNumberController,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(12),
          ],
          keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
          validator: validateMobileNumber,
          decoration: InputDecoration(
            hintText: S.of(context).decPhoneNumber,
            hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
            prefixIcon: CountryPicker(
              country: widget.country,
              onCountrySelected: (value) {
                widget.provider.selectedCountryFroReference(value, widget.index);
              },
            ),
          ),
        ),
        const Gap(24),
        TextFormField(
          controller: widget.emailController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
            label: Text(S.of(context).labelEmail),
          ),
        ),
      ],
    );
  }
}
