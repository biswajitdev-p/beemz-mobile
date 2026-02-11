import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../generated/l10n.dart';

class RegistrationIdVerificationView extends StatefulWidget {
  const RegistrationIdVerificationView({Key? key}) : super(key: key);

  static const String routeName = "/register_id_verification_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context,
          country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode), type: 1),
      child: const RegistrationIdVerificationView(),
    );
  }

  @override
  State<RegistrationIdVerificationView> createState() => _RegistrationIdVerificationViewState();
}

class _RegistrationIdVerificationViewState extends State<RegistrationIdVerificationView> {
  @override
  void initState() {
    // context.read<IndividualRegisterProvider>().getCountryData();
    super.initState();
  }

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
          title: Text(S.of(context).titleIdVerification),
          actions: [
            //if (context.read<IndividualRegisterProvider>().selectedSearchIndex == SearchMode.contacts.index) ...[
            IconButton(
              onPressed: () {
                context.read<IndividualRegisterProvider>().nameController.text = "";
                context.read<IndividualRegisterProvider>().contactEmailController.text = "";
                context.read<IndividualRegisterProvider>().mobileController.text = "";
                context.read<IndividualRegisterProvider>().country =
                    CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

                showDialog(
                    context: context,
                    builder: (_) {
                      return ChangeNotifierProvider.value(
                        value: context.read<IndividualRegisterProvider>(),
                        child: Consumer<IndividualRegisterProvider>(builder: (context, provider, _) {
                          provider.nameController.text = "";
                          provider.mobileController.text = "";
                          provider.contactEmailController.text = "";
                          return AddPhoneContactView(
                            formKey: provider.formKey,
                            nameController: provider.nameController,
                            mobileController: provider.mobileController,
                            contactEmailController: provider.contactEmailController,
                            country: provider.country,
                            selectedCountry: provider.selectedAddContactCountry,
                            onTap: () {
                              if (provider.formKey.currentState!.validate()) {
                                Navigator.of(context).pop();
                                provider.addContact();
                              }
                            },
                          );
                        }),
                      );
                    });
              },
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: AppImage.asset(
                AppImages.addAddress,
                color: context.colorScheme.background,
                fit: BoxFit.cover,
              ),
            )
            // ]
          ],
        ),
        body: Column(
          children: [
            CommonTrustSettingSnackBar(
                status: Singletons.I.pref.userData?.trustDetails?.id ?? 0, from: S.of(context).titleIdVerification),
            if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) == 0) ...[
              const Gap(12),
              Text(S.of(context).descIdVerification, style: context.textTheme.displayMedium),
            ],
            if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3) ...[
              if (context.read<IndividualRegisterProvider>().isUpdateLimitOver) ...[
                const Gap(12),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24, right: 24),
                    child: Text.rich(
                      TextSpan(style: context.textTheme.displayMedium, children: [
                        TextSpan(text: S.of(context).idVerificationFailed),
                        const TextSpan(text: "  "),
                        TextSpan(
                          text: S.of(context).titleContactUs,
                          style: context.textTheme.displayMedium
                              ?.copyWith(decoration: TextDecoration.underline, color: context.colorScheme.primary),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.read<IndividualRegisterProvider>().openContactUs();
                            },
                        ),
                        const TextSpan(text: "  "),
                        TextSpan(text: S.of(context).ifYouHaveAQuery),
                      ]),
                    ),
                  ),
                ),
              ]
            ],
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: context.read<IndividualRegisterProvider>().referenceFromKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(16),
                        Text(
                          !context.read<IndividualRegisterProvider>().isAlreadyAdded
                              ? S.of(context).titleSelectGender
                              : S.of(context).titleGender,
                          style: context.textTheme.labelLarge,
                        ),
                        const Gap(8),
                        /*DropdownButtonFormField<GenderData>(
                          style: const TextStyle(color: AppColor.primary, fontSize: 14),
                          icon: AppImage.squareAsset(
                            AppImages.iconsDownArrow,
                            color: context.colorScheme.surfaceVariant,
                            size: 16,
                          ),
                          items: context.read<IndividualRegisterProvider>().genderDataList.map(
                            (map) {
                              return DropdownMenuItem(
                                value: map,
                                child: Text(
                                  map.genderName,
                                  style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                ),
                              );
                            },
                          ).toList(),
                          onChanged: (GenderData? val) {
                            context.read<IndividualRegisterProvider>().setSelectGender(val);
                          },
                          value: context.read<IndividualRegisterProvider>().selectedGender,
                        ),*/
                        if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                            !context.read<IndividualRegisterProvider>().isUpdateLimitOver) ...[
                          DropdownButtonFormField<GenderData>(
                            style: const TextStyle(color: AppColor.primary, fontSize: 14),
                            icon: AppImage.squareAsset(
                              AppImages.iconsDownArrow,
                              color: context.colorScheme.surfaceVariant,
                              size: 16,
                            ),
                            items: context.read<IndividualRegisterProvider>().genderDataList.map(
                              (map) {
                                return DropdownMenuItem(
                                  value: map,
                                  child: Text(
                                    map.genderName,
                                    style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                  ),
                                );
                              },
                            ).toList(),
                            onChanged: (GenderData? val) {
                              context.read<IndividualRegisterProvider>().setSelectGender(val);
                            },
                            value: context.read<IndividualRegisterProvider>().selectedGender,
                          ),
                        ] else ...[
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: context.colorScheme.background,
                              foregroundColor: context.colorScheme.surfaceVariant,
                              side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(context.read<IndividualRegisterProvider>().selectedGender!.genderName),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const Gap(24),
                        Text(
                          S.of(context).titleDateOfBirth,
                          style: context.textTheme.labelLarge,
                        ),
                        const Gap(8),
                        OutlinedButton(
                          onPressed: () {
                            // if (!context.read<IndividualRegisterProvider>().isAlreadyAdded) {
                            if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                                !context.read<IndividualRegisterProvider>().isUpdateLimitOver) {
                              context.read<IndividualRegisterProvider>().openDatePicker();
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: context.colorScheme.background,
                            foregroundColor: context.colorScheme.surfaceVariant,
                            side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(context.read<IndividualRegisterProvider>().dateOfBirth.isEmpty
                                    ? S.of(context).dateOfBirth
                                    : context.read<IndividualRegisterProvider>().dateOfBirth),
                              ),
                              const Gap(8),
                              AppImage.asset(
                                AppImages.calendar,
                                fit: BoxFit.cover,
                                height: 20,
                                width: 20,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ],
                          ),
                        ),
                        if (!context.watch<IndividualRegisterProvider>().isApiLoading) ...[
                          if (context.watch<IndividualRegisterProvider>().dateOfBirth.isNotEmpty) ...[
                            if (context.watch<IndividualRegisterProvider>().isParentRequired) ...[
                              // if (!context.read<IndividualRegisterProvider>().isAlreadyAdded) ...[
                              const Gap(24),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      S.of(context).searchYourParentguardian,
                                      style: context.textTheme.labelLarge,
                                    ),
                                  ),
                                  if ((context.read<IndividualRegisterProvider>().selectedSearchIndex ==
                                              SearchMode.linkList.index &&
                                          context.read<IndividualRegisterProvider>().linkedListSearchData.isNotEmpty) ||
                                      (context.read<IndividualRegisterProvider>().selectedSearchIndex ==
                                              SearchMode.contacts.index &&
                                          context.read<IndividualRegisterProvider>().beemzSearchList.isNotEmpty)) ...[
                                    InkWell(
                                      onTap: () {
                                        if (context.read<IndividualRegisterProvider>().selectedSearchIndex ==
                                            SearchMode.linkList.index) {
                                          context.read<IndividualRegisterProvider>().showLinkListDialog(
                                              context.read<IndividualRegisterProvider>().linkedListSearchData);
                                        } else if (context.read<IndividualRegisterProvider>().selectedSearchIndex ==
                                            SearchMode.contacts.index) {
                                          context
                                              .read<IndividualRegisterProvider>()
                                              .showContactListDialog(context.read<IndividualRegisterProvider>().beemzSearchList);
                                        }
                                      },
                                      child: Text(
                                        S.of(context).showAll,
                                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.primary),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const Gap(8),
                              TextFormField(
                                controller: context.read<IndividualRegisterProvider>().searchController,
                                textInputAction: TextInputAction.search,
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                onChanged: context.read<IndividualRegisterProvider>().changeSearch,
                                inputFormatters: [
                                  context.watch<IndividualRegisterProvider>().selectedSearchIndex ==
                                          SearchMode.mobile
                                              .index /*||
                                        context.watch<IndividualRegisterProvider>().selectedSearchIndex == SearchMode.contacts.index*/
                                      ? FilteringTextInputFormatter.digitsOnly
                                      : FilteringTextInputFormatter.singleLineFormatter,
                                ],
                                keyboardType: context.read<IndividualRegisterProvider>().selectedSearchIndex !=
                                        SearchMode.mobile
                                            .index /*||
                                      context.watch<IndividualRegisterProvider>().selectedSearchIndex != SearchMode.contacts.index*/
                                    ? TextInputType.emailAddress
                                    : const TextInputType.numberWithOptions(signed: true, decimal: false),
                                // validator: context.read<IndividualRegisterProvider>().selectedSearchIndex == 0 ? validateEmail : validateMobileNumber,
                                onFieldSubmitted: context.read<IndividualRegisterProvider>().searchUser,
                                decoration: InputDecoration(
                                  prefixIcon: context.read<IndividualRegisterProvider>().selectedSearchIndex ==
                                          SearchMode.mobile
                                              .index /* ||
                                        context.watch<IndividualRegisterProvider>().selectedSearchIndex == SearchMode.contacts.index*/
                                      ? CountryPicker(
                                          country: context.read<IndividualRegisterProvider>().parentCountry,
                                          onCountrySelected: context.read<IndividualRegisterProvider>().selectedParentCountry,
                                        )
                                      : null,
                                  suffixIcon: InkWell(
                                    onTap: () {
                                      context.read<IndividualRegisterProvider>().changeSearchMode();
                                    },
                                    child: IntrinsicHeight(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(right: 10),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const VerticalDivider(
                                                  color: Colors.grey,
                                                ),
                                                const Gap(10),
                                                Text(
                                                  context.watch<IndividualRegisterProvider>().searchMode,
                                                  style: context.textTheme.labelLarge?.copyWith(
                                                      color: context.colorScheme.onSecondary,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12),
                                                ),
                                                const Gap(10),
                                                const AppImage.asset(AppImages.iconsDownArrow, width: 10, height: 10),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  hintText: S.of(context).searchHere,
                                  hintStyle: context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.surfaceVariant, fontWeight: FontWeight.w500, fontSize: 12),
                                ),
                              ),
                              // ],
                              const Gap(24),
                              if ((context.watch<IndividualRegisterProvider>().documentParentData?.id ?? "").isNotEmpty) ...[
                                Text(
                                  S.of(context).titleParentData,
                                  style: context.textTheme.labelLarge,
                                ),
                                const Gap(8),
                                Container(
                                  decoration: BoxDecoration(
                                    color: context.colorScheme.onPrimary,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                                        blurRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ListTile(
                                        horizontalTitleGap: 12,
                                        leading: AppImage.circleNetwork(
                                          context
                                                      .read<IndividualRegisterProvider>()
                                                      .documentParentData
                                                      ?.permissions
                                                      ?.visibility
                                                      .picture ??
                                                  true
                                              ? Singletons.I.environment.config.imageUrl +
                                                  (context.read<IndividualRegisterProvider>().documentParentData?.profilePic ??
                                                      "")
                                              : "",
                                          size: 46,
                                          fit: BoxFit.cover,
                                          placeHolder: AppImages.userProfilePlaceHolder,
                                        ),
                                        title: Text(
                                          context.read<IndividualRegisterProvider>().documentParentData?.fullName ??
                                              context.read<IndividualRegisterProvider>().documentParentData?.userName ??
                                              "",
                                          style: context.textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                                        ),
                                        subtitle: Text(
                                          "@${context.read<IndividualRegisterProvider>().documentParentData?.userName ?? context.read<IndividualRegisterProvider>().documentParentData?.fullName ?? ""}",
                                          style: context.textTheme.bodyMedium?.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: context.colorScheme.surfaceVariant,
                                              overflow: TextOverflow.ellipsis),
                                        ),
                                        trailing:
                                            context.read<IndividualRegisterProvider>().documentParentData?.isProfileComplete ==
                                                        1 &&
                                                    context.read<IndividualRegisterProvider>().isAlreadyAdded
                                                ? Singletons.I.pref.userData?.document?.isVerify == 0
                                                    ? InkWell(
                                                        //onTap: context.read<IndividualRegisterProvider>().showMobileEmailVerificationDialog,
                                                        onTap: () {},
                                                        child: const AppImage.asset(
                                                          AppImages.unverify,
                                                        ),
                                                      )
                                                    : const AppImage.asset(
                                                        AppImages.verify,
                                                      )
                                                : null,
                                      ),
                                      if (context.read<IndividualRegisterProvider>().documentParentData?.isProfileComplete ==
                                          0) ...[
                                        Padding(
                                          padding: const EdgeInsetsDirectional.only(start: 12, end: 12, bottom: 12),
                                          child: Text(
                                            S.of(context).parentguardianProfileIsNotCompletePleaseAskHimToComplete,
                                            maxLines: 2,
                                            style: context.textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                              overflow: TextOverflow.ellipsis,
                                              color: AppColor.orange,
                                            ),
                                          ),
                                        )
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                              const Gap(24),
                            ] else ...[
                              const Gap(24),
                              Text(
                                S.of(context).titleSelectCountry,
                                style: context.textTheme.labelLarge,
                              ),
                              const Gap(8),

                              ///CountryDropDown
                              if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                                  !context.read<IndividualRegisterProvider>().isUpdateLimitOver) ...[
                                DropdownButtonFormField<String>(
                                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                                  icon: AppImage.squareAsset(
                                    AppImages.iconsDownArrow,
                                    color: context.colorScheme.surfaceVariant,
                                    size: 16,
                                  ),
                                  items: context
                                      .read<IndividualRegisterProvider>()
                                      .countryList
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (String? val) {
                                    context.read<IndividualRegisterProvider>().setSelectedCountry(val ?? "");
                                  },
                                  value: context.read<IndividualRegisterProvider>().selectedDocsCountry,
                                ),
                              ] else ...[
                                OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: context.colorScheme.background,
                                    foregroundColor: context.colorScheme.surfaceVariant,
                                    side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(context.read<IndividualRegisterProvider>().selectedDocsCountry),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              const Gap(24),
                              Text(
                                S.of(context).titleSelectDocumentDocument,
                                style: context.textTheme.labelLarge,
                              ),
                              const Gap(8),

                              ///DocsDropDown
                              if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                                  !context.read<IndividualRegisterProvider>().isUpdateLimitOver) ...[
                                DropdownButtonFormField<String>(
                                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                                  icon: AppImage.squareAsset(
                                    AppImages.iconsDownArrow,
                                    color: context.colorScheme.surfaceVariant,
                                    size: 16,
                                  ),
                                  items: context
                                      .read<IndividualRegisterProvider>()
                                      .countryDocList
                                      .map(
                                        (e) => DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e,
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (String? val) {
                                    context.read<IndividualRegisterProvider>().setSelectedDocs(val ?? "");
                                  },
                                  value: context.read<IndividualRegisterProvider>().selectedDocsName,
                                ),
                              ] else ...[
                                OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: context.colorScheme.background,
                                    foregroundColor: context.colorScheme.surfaceVariant,
                                    side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(context.read<IndividualRegisterProvider>().selectedDocsName),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              if (context.read<IndividualRegisterProvider>().selectedDocsType == "3") ...[
                                const Gap(24),
                                TextFormField(
                                  controller: context.watch<IndividualRegisterProvider>().docsNameController,
                                  textInputAction: TextInputAction.next,
                                  readOnly: (Singletons.I.pref.userData?.trustDetails?.id ?? 0) == 3,
                                  //validator: validateIdNumber,
                                  decoration: InputDecoration(
                                    labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                    label: Text(S.of(context).labelDocumentName),
                                  ),
                                ),
                              ],
                              const Gap(24),
                              TextFormField(
                                controller: context.watch<IndividualRegisterProvider>().idNumberController,
                                textInputAction: TextInputAction.next,
                                readOnly: (Singletons.I.pref.userData?.trustDetails?.id ?? 0) == 3 ||
                                    context.read<IndividualRegisterProvider>().isUpdateLimitOver,
                                // readOnly: (Singletons.I.pref.userData?.document?.idNumber ?? "").isNotEmpty,
                                //validator: validateIdNumber,
                                decoration: InputDecoration(
                                  labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                  label: Text(S.of(context).decIdNumber),
                                ),
                              ),

                              const Gap(24),
                              Text(
                                S.of(context).btnIdVerification,
                                style: context.textTheme.labelLarge,
                              ),
                              const Gap(8),
                              (context.watch<IndividualRegisterProvider>().idImageServerPath ?? "").isEmpty
                                  ? GestureDetector(
                                      onTap: () {
                                        context.read<IndividualRegisterProvider>().getImage(ImagePickerSelection.Id);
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
                                                  S.of(context).decUploadYourId,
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
                                            context.read<IndividualRegisterProvider>().idImageServerPath ?? "",
                                            fit: BoxFit.cover,
                                            height: 96,
                                            width: 96,
                                            radius: 8,
                                            placeHolder: AppImages.placeholderSquare,
                                          ),
                                        ),
                                        if ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                                            !context.read<IndividualRegisterProvider>().isUpdateLimitOver) ...[
                                          Padding(
                                            padding: const EdgeInsets.only(left: 14),
                                            child: SizedBox(
                                                width: 155,
                                                child: ElevatedButton(
                                                    onPressed: () {
                                                      context
                                                          .read<IndividualRegisterProvider>()
                                                          .getImage(ImagePickerSelection.Id);
                                                    },
                                                    child: Text(S.of(context).btnChangePhoto))),
                                          ),
                                        ],
                                      ],
                                    ),
                              const Gap(24),
                            ],
                          ]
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
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: (context.read<IndividualRegisterProvider>().dateOfBirth).isNotEmpty &&
                    !(context.read<IndividualRegisterProvider>().isApiLoading) &&
                    ((Singletons.I.pref.userData?.trustDetails?.id ?? 0) != 3 &&
                        !context.read<IndividualRegisterProvider>().isUpdateLimitOver)
                ? context.read<IndividualRegisterProvider>().isParentRequired
                    ? context.read<IndividualRegisterProvider>().documentParentData != null &&
                            context.read<IndividualRegisterProvider>().documentParentData?.isProfileComplete == 1 &&
                            Singletons.I.pref.userData?.document?.isVerify == 0
                        /*&&!context.read<IndividualRegisterProvider>().isAlreadyAdded*/
                        ? ElevatedButton(
                            onPressed: () {
                              context.read<IndividualRegisterProvider>().verifyId();
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                            ),
                            child: Text(S.of(context).btnSaveChanges,
                                style:
                                    context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                          )
                        : null
                    : ElevatedButton(
                        onPressed: () {
                          context.read<IndividualRegisterProvider>().verifyId();
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        ),
                        child: Text(S.of(context).btnSaveChanges,
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                      )
                : const SizedBox.shrink(),
          ),
        ),
      
      ),
    );
  }
}

class CommonTrustSettingSnackBar extends StatelessWidget {
  const CommonTrustSettingSnackBar({
    Key? key,
    required this.status,
    required this.from,
  }) : super(key: key);

  final int status;
  final String from;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      width: double.infinity,
      decoration: BoxDecoration(
        color: getTrustVerificationColor(
          status: status,
        ),
        borderRadius: BorderRadius.circular(0),
      ),
      child: Text(
        getVerificationStatus(status: status, from: from),
        textAlign: TextAlign.center,
        style: context.textTheme.displayMedium?.copyWith(
          color: context.colorScheme.background,
        ),
      ),
    );
  }
}
