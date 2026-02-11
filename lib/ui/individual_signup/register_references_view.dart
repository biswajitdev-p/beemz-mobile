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

class RegistrationReferencesView extends StatefulWidget {
  const RegistrationReferencesView({Key? key}) : super(key: key);

  static const String routeName = "/register_references_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const RegistrationReferencesView(),
    );
  }

  @override
  State<RegistrationReferencesView> createState() => _RegistrationReferencesViewState();
}

class _RegistrationReferencesViewState extends State<RegistrationReferencesView> {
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
        appBar: CommonAppBar(
          title: Text(S.of(context).titleReferences),
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: context.watch<IndividualRegisterProvider>().referenceFromKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*const Gap(44),
                  Text(
                    S.of(context).titleReferences,
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(10),
                  Text(
                    S.of(context).decAddYourReferences,
                    style: context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onSecondary),
                  ),*/
                  const Gap(24),
                  ReferenceItem(
                    provider: context.watch<IndividualRegisterProvider>(),
                    title: S.of(context).title1stReference,
                    nameController: context.watch<IndividualRegisterProvider>().firstReferenceNameController,
                    mobileNumberController: context.watch<IndividualRegisterProvider>().firstReferenceNumberController,
                    emailController: context.watch<IndividualRegisterProvider>().firstReferenceEmailController,
                    country: context.watch<IndividualRegisterProvider>().firstCountry,
                    endorsedStatus: context.watch<IndividualRegisterProvider>().firstEndorsedStatus,
                    index: 1,
                  ),
                  const Gap(24),
                  ReferenceItem(
                    provider: context.watch<IndividualRegisterProvider>(),
                    title: S.of(context).title2ndReference,
                    nameController: context.watch<IndividualRegisterProvider>().secondReferenceNameController,
                    mobileNumberController: context.watch<IndividualRegisterProvider>().secondReferenceNumberController,
                    emailController: context.watch<IndividualRegisterProvider>().secondReferenceEmailController,
                    country: context.watch<IndividualRegisterProvider>().secondCountry,
                    endorsedStatus: context.watch<IndividualRegisterProvider>().secondEndorsedStatus,
                    index: 2,
                  ),
                  const Gap(24),
                  ReferenceItem(
                    provider: context.watch<IndividualRegisterProvider>(),
                    title: S.of(context).title3rdReference,
                    nameController: context.watch<IndividualRegisterProvider>().thirdReferenceNameController,
                    mobileNumberController: context.watch<IndividualRegisterProvider>().thirdReferenceNumberController,
                    emailController: context.watch<IndividualRegisterProvider>().thirdReferenceEmailController,
                    country: context.watch<IndividualRegisterProvider>().thirdCountry,
                    endorsedStatus: context.watch<IndividualRegisterProvider>().thirdEndorsedStatus,
                    index: 3,
                  ),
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
                    context.read<IndividualRegisterProvider>().saveReference();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).btnSaveChanges,
                      style:
                          context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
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
  final IndividualRegisterProvider provider;
  final TextEditingController nameController;
  final TextEditingController mobileNumberController;
  final TextEditingController emailController;
  final int index;
  final int endorsedStatus;

  const ReferenceItem(
      {required this.provider,
      required this.title,
      required this.nameController,
      required this.mobileNumberController,
      required this.emailController,
      required this.country,
      required this.index,
      required this.endorsedStatus,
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
        Row(
          children: [
            Expanded(
              child: Text(
                widget.title,
                style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.onSecondary),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                  color: context.read<IndividualRegisterProvider>().getEndorsedStatusColor(widget.endorsedStatus),
                  borderRadius: BorderRadius.circular(36)),
              child: Text(
                context.read<IndividualRegisterProvider>().getEndorsedStatus(widget.endorsedStatus),
                style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, color: context.colorScheme.background),
              ),
            ),
          ],
        ),
        const Gap(12),
        TextFormField(
          controller: widget.nameController,
          textInputAction: TextInputAction.next,
          readOnly: widget.endorsedStatus == 2,
          decoration: InputDecoration(
            labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
            label: Text(S.of(context).textUserName),
          ),
          onChanged: (value) {},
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
                //Log.debug("SelectValue: $value");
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
