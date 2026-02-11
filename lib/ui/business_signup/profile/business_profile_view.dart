import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/common/video_view_player.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/business_signup/profile/business_profile_provider.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class BusinessProfile extends StatefulWidget {
  const BusinessProfile({Key? key}) : super(key: key);

  static const String routeName = "/businessProfile";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => BusinessProfileProvider(context, args),
      child: const BusinessProfile(),
    );
  }

  @override
  State<BusinessProfile> createState() => _BusinessProfileState();
}

class _BusinessProfileState extends State<BusinessProfile> {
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
          title: Text(S.of(context).businessInformation),
        ),
        body: SingleChildScrollView(
          child: Form(
              key: context.read<BusinessProfileProvider>().businessProfile,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (context
                            .watch<BusinessProfileProvider>()
                            .selectBusinessData !=
                        null) ...[
                      const Gap(24),
                      Text(
                        S.of(context).bannerPicture,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      context
                              .watch<BusinessProfileProvider>()
                              .coverImageServerPath
                              .isNullOrEmpty
                          ? GestureDetector(
                              onTap: () {
                                context
                                    .read<BusinessProfileProvider>()
                                    .getImage(ImagePickerSelection.CoverImage);
                                //   Log.debug("CoverImage :: ");
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color:
                                            context.colorScheme.surfaceVariant),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(8.0))),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 25, bottom: 25),
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Column(
                                      children: [
                                        const AppImage.asset(
                                            AppImages.uploadImagePlaceholder),
                                        const Gap(7),
                                        Text(
                                          S.of(context).uploadYourCoverPicture,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                                  color: context.colorScheme
                                                      .surfaceVariant),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Stack(children: [
                              Container(
                                width: double.infinity,
                                height: context.width * 2 / 4,
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                  Radius.circular(8.0),
                                )),
                                child: AppImage.network(
                                  Singletons.I.environment.config.imageUrl +
                                      context
                                          .watch<BusinessProfileProvider>()
                                          .coverImageServerPath
                                          .toString(),
                                  fit: BoxFit.cover,
                                  radius: 8,
                                  height: 96,
                                  width: 96,
                                  placeHolder: AppImages.placeholderSquare,
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  height: 22,
                                  width: 22,
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.onPrimary,
                                      borderRadius: BorderRadius.circular(100)),
                                  child: InkWell(
                                      onTap: () {
                                        context
                                            .read<BusinessProfileProvider>()
                                            .getImage(ImagePickerSelection
                                                .CoverImage);
                                      },
                                      child: AppImage.asset(
                                        AppImages.statusIcon,
                                        color: context.colorScheme.onBackground,
                                        height: 5,
                                        width: 5,
                                      )),
                                ),
                              ),
                            ]),
                    ],
                    const Gap(24),
                    Text(
                      S.of(context).titleBusinessLogo,
                      style: context.textTheme.labelLarge,
                    ),
                    const Gap(8),
                    context
                                .watch<BusinessProfileProvider>()
                                .profileImageServerPath ==
                            null
                        ? GestureDetector(
                            onTap: () {
                              context
                                  .read<BusinessProfileProvider>()
                                  .getImage(ImagePickerSelection.Profile);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color:
                                          context.colorScheme.surfaceVariant),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(8.0))),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 25, bottom: 25),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Column(
                                    children: [
                                      const AppImage.asset(
                                          AppImages.uploadImagePlaceholder),
                                      const Gap(7),
                                      Text(
                                        S.of(context).uploadYourBusinessLogo,
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                                color: context.colorScheme
                                                    .surfaceVariant),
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
                                  "${Singletons.I.environment.config.imageUrl}${context.watch<BusinessProfileProvider>().profileImageServerPath}",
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
                                          context
                                              .read<BusinessProfileProvider>()
                                              .getImage(
                                                  ImagePickerSelection.Profile);
                                        },
                                        child: Text(
                                            S.of(context).btnChangePhoto))),
                              ),
                            ],
                          ),
                    if (context
                            .watch<BusinessProfileProvider>()
                            .selectBusinessData !=
                        null) ...[
                      const Gap(24),
                      Text(
                        S.of(context).photos,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      postUploadView(
                          mediaPath:
                              context.watch<BusinessProfileProvider>().media,
                          context: context),
                    ],
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .businessNameController,
                      textInputAction: TextInputAction.next,
                      validator: validateBusinessName,
                      readOnly:
                          context.read<BusinessProfileProvider>().letChangeName,

                      //maxLength: 30,
                      decoration: InputDecoration(
                        labelStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        label: Text(S.of(context).decBusinessName),
                        suffixIcon: context
                                .read<BusinessProfileProvider>()
                                .letChangeName
                            ? InkWell(
                                onTap: () {
                                  if (Singletons.I.pref.businessData
                                              ?.isEmailVerified ==
                                          1 ||
                                      Singletons.I.pref.businessData
                                              ?.isMobileVerified ==
                                          1) {
                                    context
                                        .read<BusinessProfileProvider>()
                                        .openChangeMobileEmail(
                                            change: ChangeData.fullName);
                                  } else {
                                    context
                                        .read<BusinessProfileProvider>()
                                        .showMobileEmailVerificationDialog(
                                          change: ChangeData.fullName,
                                        );
                                  }
                                },
                                child: getEditIcon(),
                              )
                            : null,
                      ),
                    ),
                    const Gap(24),
                    GestureDetector(
                      onTap: () {
                        print("i am in the business categroy tab");

                        context
                            .read<BusinessProfileProvider>()
                            .getAllCategoryList();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: context.colorScheme.surfaceVariant),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12.0)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 14, bottom: 14),
                          child: Row(
                            children: [
                              const Gap(16),
                              Expanded(
                                  child: Text(
                                context
                                            .watch<BusinessProfileProvider>()
                                            .selectedCategory ==
                                        null
                                    ? S.of(context).btnBusinessCategory
                                    : context
                                            .watch<BusinessProfileProvider>()
                                            .selectedCategory
                                            ?.name ??
                                        "",
                                style: context.textTheme.bodyLarge?.copyWith(
                                    color: context
                                                .watch<
                                                    BusinessProfileProvider>()
                                                .selectedCategory ==
                                            null
                                        ? context.colorScheme.surfaceVariant
                                        : context.colorScheme.onSecondary),
                              )),
                              const AppImage.asset(AppImages.downArrow),
                              const Gap(10),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .statusController,
                      validator: validateStatus,
                      //maxLength: 20,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        label: Text(S.of(context).titleBusinessStatus),
                        suffixIcon: InkWell(
                          onTap: () {
                            context
                                .read<BusinessProfileProvider>()
                                .showStatusDialog();
                          },
                          child: getEditIcon(),
                        ),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      minLines: 5,
                      maxLength: 1000,
                      maxLines: 5,
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .bioController,
                      validator: validateBio,
                      textAlign: TextAlign.start,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [LengthLimitingTextInputFormatter(1000)],
                      decoration: InputDecoration(
                        alignLabelWithHint: true,
                        labelStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                        label: Text(
                          S.of(context).decBusinessBioMax1000Character,
                        ),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .designationController,
                      validator: validateDesignation,
                      decoration: InputDecoration(
                        label: Text(
                          S.of(context).titleDesignation,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      ),
                    ),
                    const Gap(24),
                    Text(
                      "your working hours",
                      style: context.textTheme.headlineLarge?.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                controller: context
                                    .read<BusinessProfileProvider>()
                                    .startTimeController,
                                readOnly: true,
                                validator: validateStartTime,
                                onTap: () {
                                  context
                                      .read<BusinessProfileProvider>()
                                      .selectTime(type: 'first');
                                },
                                style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.onSurfaceVariant,
                                    fontSize: 12),
                                decoration: InputDecoration(
                                  hintText: S.of(context).decStartTime,
                                  labelStyle: context.textTheme.labelLarge
                                      ?.copyWith(
                                          color: context
                                              .colorScheme.surfaceVariant),
                                  label: const Text(
                                    "start time",
                                  ),
                                  hintStyle:
                                      context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                  ),
                                  // prefixIcon: const SizedBox.shrink(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(10),
                        Flexible(
                          child: TextFormField(
                            controller: context
                                .read<BusinessProfileProvider>()
                                .endTimeController,
                            readOnly: true,
                            validator: validateEndTime,
                            onTap: () {
                              context
                                  .read<BusinessProfileProvider>()
                                  .selectTime(type: 'second');
                            },
                            style: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                                fontSize: 12),
                            decoration: InputDecoration(
                              hintText: S.of(context).decEndTime,
                              labelStyle: context.textTheme.labelLarge
                                  ?.copyWith(
                                      color:
                                          context.colorScheme.surfaceVariant),
                              label: const Text("end time"),
                              hintStyle: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.surfaceVariant,
                              ),
                              // prefixIcon: const SizedBox.shrink(),
                            ),
                          ),
                        )
                      ],
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .read<BusinessProfileProvider>()
                          .emailController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      readOnly: context
                          .read<BusinessProfileProvider>()
                          .letChangeEmail,
                      // validator: validateEmail,
                      decoration: InputDecoration(
                        labelStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        label: Text(S.of(context).decBusinessEmail),
                        suffixIcon: context
                                .read<BusinessProfileProvider>()
                                .letChangeEmail
                            //context.read<BusinessProfileProvider>().emailController.text.trim().isNotEmpty
                            ? Singletons.I.pref.businessData?.isEmailVerified ==
                                    1
                                ? InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .openChangeMobileEmail(
                                              change: ChangeData.email);
                                    },
                                    child: getEditIcon(),
                                  )
                                : InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .showMobileEmailVerificationDialog(
                                              change: ChangeData.verifyEmail);
                                    },
                                    child: getUnverifyIcon(),
                                  )
                            : context
                                        .read<BusinessProfileProvider>()
                                        .emailController
                                        .text
                                        .trim()
                                        .isNotEmpty &&
                                    Singletons.I.pref.businessData != null
                                ? InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .showMobileEmailVerificationDialog(
                                              change: ChangeData.verifyEmail);
                                    },
                                    child: getUnverifyIcon(),
                                  )
                                : null,
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .read<BusinessProfileProvider>()
                          .primaryMobileController,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(12),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: true, decimal: false),
                      readOnly: context
                          .read<BusinessProfileProvider>()
                          .letChangeMobile,
                      //validator: validateMobileNumber,
                      decoration: InputDecoration(
                        hintText: S.of(context).decEnterYourPhoneNumber,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        prefixIcon: CountryPicker(
                          country: context
                              .watch<BusinessProfileProvider>()
                              .personalNumber,
                          onTap: context
                                  .read<BusinessProfileProvider>()
                                  .letChangeMobile
                              ? () {}
                              : null,
                          onCountrySelected: (v) {
                            context
                                .read<BusinessProfileProvider>()
                                .selectedCountry(v, MobileNumberType.Personal);
                          },
                        ),
                        suffixIcon: context
                                .read<BusinessProfileProvider>()
                                .letChangeMobile
                            ?
                            // context.read<BusinessProfileProvider>().primaryMobileController.text.trim().isNotEmpty
                            Singletons.I.pref.businessData?.isMobileVerified ==
                                    1
                                ? InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .openChangeMobileEmail(
                                              change: ChangeData.mobile);
                                    },
                                    child: getEditIcon(),
                                  )
                                : InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .showMobileEmailVerificationDialog(
                                              change: ChangeData.verifyMobile);
                                    },
                                    child: getUnverifyIcon(),
                                  )
                            : context
                                        .read<BusinessProfileProvider>()
                                        .primaryMobileController
                                        .text
                                        .trim()
                                        .isNotEmpty &&
                                    Singletons.I.pref.businessData != null
                                ? InkWell(
                                    onTap: () {
                                      context
                                          .read<BusinessProfileProvider>()
                                          .showMobileEmailVerificationDialog(
                                              change: ChangeData.verifyMobile);
                                    },
                                    child: getUnverifyIcon(),
                                  )
                                : null,
                      ),
                    ),
                    if (context
                        .watch<BusinessProfileProvider>()
                        .addressList
                        .isNotEmpty) ...[
                      const Gap(24),
                      InkWell(
                        onTap: () {
                          context
                              .read<BusinessProfileProvider>()
                              .changePrimaryAddress();
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "change primary address",
                                style:
                                    context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            AppImage.asset(
                              AppImages.statusIcon,
                              color: context.colorScheme.surfaceVariant,
                              height: 18,
                              width: 18,
                            )
                          ],
                        ),
                      ),
                    ],
                    if (context
                        .watch<BusinessProfileProvider>()
                        .addressController
                        .text
                        .isNotEmpty) ...[
                      const Gap(24),
                      TextFormField(
                        controller: context
                            .watch<BusinessProfileProvider>()
                            .addressController,
                        minLines: 1,
                        maxLines: 5,
                        //readOnly: context.watch<BusinessProfileProvider>().selectBusinessData != null,
                        textInputAction: TextInputAction.next,
                        validator: validateAddress,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).primaryBusinessAddress),
                        ),
                      ),
                    ],
                    //if(context.watch<BusinessProfileProvider>().selectBusinessData == null)...[
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: OutlinedButton(
                        onPressed: () {
                          context
                              .read<BusinessProfileProvider>()
                              .openMap(ImagePickerSelection.Profile);
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0))),
                        ),
                        child: Text(
                          S.of(context).selectPrimaryBusinessAddressFromMap,
                          style: context.textTheme.titleMedium?.copyWith(
                              color: context.colorScheme.primary, fontSize: 15),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    //],
                    if (context
                        .watch<BusinessProfileProvider>()
                        .addressController
                        .text
                        .isNotEmpty) ...[
                      const Gap(24),
                      TextFormField(
                        controller: context
                            .watch<BusinessProfileProvider>()
                            .businessLocationName,
                        minLines: 1,
                        maxLines: 5,
                        //readOnly: context.watch<BusinessProfileProvider>().selectBusinessData != null,
                        textInputAction: TextInputAction.next,
                        validator: validateAddress,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).businessLocationName),
                        ),
                      ),
                    ],
                    const Gap(24),
                    //business
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 0),
                          child: CustomCheckBoxListTile(
                            label: "temporary closed ?",
                            onChanged: (bool? value) {
                              context
                                  .read<BusinessProfileProvider>()
                                  .onChangeCheckBox("isTempClose", value!);
                            },
                            value: context
                                .watch<BusinessProfileProvider>()
                                .isTempClose,
                          ),
                        ),
                        if (!context
                            .watch<BusinessProfileProvider>()
                            .isTempClose) ...[
                          const Gap(16),
                          InkWell(
                            onTap: () {
                              context
                                  .read<BusinessProfileProvider>()
                                  .selectBusinessWorkingHours();
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.schedule_rounded,
                                  color: context.colorScheme.onSecondary,
                                  size: 20,
                                ),
                                const Gap(6),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "schedule",
                                      style: context.textTheme.headlineLarge
                                          ?.copyWith(
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      context
                                              .watch<BusinessProfileProvider>()
                                              .selectedSchedule
                                              .isEmpty
                                          ? S
                                              .of(context)
                                              .selectYourBusinessSchedule
                                          : context
                                              .watch<BusinessProfileProvider>()
                                              .selectedSchedule,
                                      style: context.textTheme.titleMedium
                                          ?.copyWith(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          /*const Gap(24),
                          Text(
                            "business working hours",
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                          ),
                          const Gap(12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: TextFormField(
                                  controller: context.read<BusinessProfileProvider>().openTimeController,
                                  readOnly: true,
                                  validator: validateStartTime,
                                  onTap: () {
                                    context.read<BusinessProfileProvider>().selectTime(type: 'open');
                                  },
                                  style: context.textTheme.labelLarge
                                      ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                                  // textAlign: TextAlign.start,
                                  decoration: InputDecoration(
                                    hintText: "open time",
                                    labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant ),
                                    label: const Text("open time"),
                                    hintStyle: context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                    ),
                                    // prefixIcon: const SizedBox.shrink(),
                                  ),
                                ),
                              ),
                              const Gap(10),
                              Flexible(
                                child: TextFormField(
                                  controller: context.read<BusinessProfileProvider>().closeTimeController,
                                  readOnly: true,
                                  validator: validateEndTime,
                                  onTap: () {
                                    context.read<BusinessProfileProvider>().selectTime(type: 'close');
                                  },
                                  style: context.textTheme.labelLarge
                                      ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                                  decoration: InputDecoration(
                                    hintText: 'close time',
                                    labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                    label: const Text("close time"),
                                    hintStyle: context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                    ),
                                    // prefixIcon: const SizedBox.shrink(),
                                  ),
                                ),
                              )
                            ],
                          ),*/
                          if (context
                              .read<BusinessProfileProvider>()
                              .businessHoursList
                              .isNotEmpty) ...[
                            const Gap(24),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                var hoursData = context
                                    .read<BusinessProfileProvider>()
                                    .businessHoursList[index];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 0),
                                      child: CustomCheckBoxListTile(
                                        label: getDayNameFromId(hoursData),
                                        onChanged: (bool? value) {
                                          context
                                              .read<BusinessProfileProvider>()
                                              .changedDaysSelection(index,
                                                  isFromAlways:
                                                      (hoursData.openTime ?? "")
                                                          .isEmpty);
                                        },
                                        value:
                                            (hoursData.openTime ?? "").isEmpty
                                                ? hoursData.isAlwaysOpen == 1
                                                : hoursData.isOpenDay == 1,
                                      ),
                                    ),
                                    if (context
                                        .read<BusinessProfileProvider>()
                                        .isSchedule24Hours) ...[
                                      Text(
                                        hoursData.isAlwaysOpen == 1
                                            ? "open 24 hours"
                                            : "closed",
                                        style: context.textTheme.titleMedium
                                            ?.copyWith(
                                                fontSize: 14,
                                                color: hoursData.isAlwaysOpen ==
                                                        1
                                                    ? context.colorScheme
                                                        .onSurfaceVariant
                                                    : context.colorScheme
                                                        .surfaceVariant),
                                      ),
                                    ] else ...[
                                      if (hoursData.isOpenDay == 0) ...[
                                        Text(
                                          "closed",
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontSize: 14,
                                                  color: context.colorScheme
                                                      .surfaceVariant),
                                        ),
                                      ] else ...[
                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<
                                                        BusinessProfileProvider>()
                                                    .selectTime(
                                                        type: 'selectedStart',
                                                        index: index);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 4,
                                                        horizontal: 12),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                      color: context.colorScheme
                                                          .surfaceVariant),
                                                ),
                                                child: Text(
                                                  // (hoursData.openTime ?? "").toLowerCase(),
                                                  getConvertTime(
                                                      hoursData.openUtcTime ??
                                                          "",
                                                      format: "hh:mm a")
                                                    ..toLowerCase(),
                                                  textAlign: TextAlign.center,
                                                  style: context
                                                      .textTheme.bodyLarge
                                                      ?.copyWith(fontSize: 14),
                                                ),
                                              ),
                                            ),
                                            const Gap(12),
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<
                                                        BusinessProfileProvider>()
                                                    .selectTime(
                                                        type: 'selectedEnd',
                                                        index: index);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 4,
                                                        horizontal: 12),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                      color: context.colorScheme
                                                          .surfaceVariant),
                                                ),
                                                child: Text(
                                                  // (hoursData.closeTime ?? "").toLowerCase(),
                                                  getConvertTime(
                                                      hoursData.closeUtcTime ??
                                                          "",
                                                      format: "hh:mm a")
                                                    ..toLowerCase(),
                                                  textAlign: TextAlign.center,
                                                  style: context
                                                      .textTheme.bodyLarge
                                                      ?.copyWith(fontSize: 14),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  const Gap(12),
                              itemCount: context
                                  .read<BusinessProfileProvider>()
                                  .businessHoursList
                                  .length,
                            ),
                          ],
                        ],
                      ],
                    ),
                    const Gap(24),
                    Text(
                      S.of(context).titleOptionalInformation,
                      style: context.textTheme.headlineLarge
                          ?.copyWith(fontSize: 16),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .secondaryMobileController,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(12),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: true, decimal: false),
                      readOnly: true,
                      validator: context
                              .watch<BusinessProfileProvider>()
                              .secondaryMobileController
                              .text
                              .trim()
                              .isNotEmpty
                          ? validateMobileNumber
                          : null,
                      decoration: InputDecoration(
                        hintText: S.of(context).decSecondaryPhoneNumber,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        prefixIcon: CountryPicker(
                          country: context
                              .watch<BusinessProfileProvider>()
                              .secondaryProfileNumber,
                          onTap: () {},
                          onCountrySelected: (v) {
                            context
                                .read<BusinessProfileProvider>()
                                .selectedCountry(v, MobileNumberType.Secondary);
                          },
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            context
                                .read<BusinessProfileProvider>()
                                .openChangeMobileEmail(
                                    change: ChangeData.secondaryMobile);
                          },
                          child: getEditIcon(),
                        ),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context
                          .watch<BusinessProfileProvider>()
                          .alternativeMobileController,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(12),
                      ],
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: true, decimal: false),
                      readOnly: true,
                      validator: context
                              .watch<BusinessProfileProvider>()
                              .alternativeMobileController
                              .text
                              .trim()
                              .isNotEmpty
                          ? validateMobileNumber
                          : null,
                      decoration: InputDecoration(
                        hintText: S.of(context).decAlternativePhoneNumber,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                        prefixIcon: CountryPicker(
                          country: context
                              .watch<BusinessProfileProvider>()
                              .alternativeNumber,
                          onTap: () {},
                          onCountrySelected: (v) {
                            context
                                .read<BusinessProfileProvider>()
                                .selectedCountry(
                                    v, MobileNumberType.Alternative);
                          },
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            context
                                .read<BusinessProfileProvider>()
                                .openChangeMobileEmail(
                                    change: ChangeData.alternativeMobile);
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
              padding: EdgeInsets.only(
                  left: 15, right: 15, bottom: context.bottomInset + 8),
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    print("i am in saveeeeeeeeeeeeeeeeee");
                    context.read<BusinessProfileProvider>().saveData();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).saveInformation,
                      style: context.textTheme.headlineLarge?.copyWith(
                          fontSize: 16, color: context.colorScheme.surface)),
                ),
              )),
        ),
      ),
    );
  }

  getUnverifyIcon() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: AppImage.asset(
        AppImages.unverify,
        height: 8,
        width: 8,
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

  Widget postUploadView(
      {required BuildContext context,
      List<PhotosVideoData> mediaPath = const []}) {
    return Consumer<BusinessProfileProvider>(builder: (context, value, child) {
      // Log.debug("mediaPath.length: ${mediaPath.length}");
      mediaPath.forEach((element) {
        //Log.debug("GetMediaData: ${element.toJson()}");
      });
      return GridView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
        children: [
          ...mediaPath.mapIndexed<Widget>(
            (element, index) => Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 100,
                    width: 100,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: context.colorScheme.surfaceVariant),
                    ),
                    child: (mediaPath[index].image ?? "").isNotEmpty
                        ? InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OpenImage(
                                      userImage: mediaPath[index].image ?? ""),
                                ),
                              );
                            },
                            child: AppImage.network(
                              Singletons.I.environment.config.imageUrl +
                                  (mediaPath[index].image ?? ""),
                              fit: BoxFit.cover,
                              radius: 8,
                            ),
                          )
                        : AppImage.network(
                            Singletons.I.environment.config.imageUrl +
                                (mediaPath[index].thumb ?? ""),
                            fit: BoxFit.cover,
                            radius: 8,
                          ),
                  ),
                ),

                ///Video play icon
                if ((mediaPath[index].image ?? "").isEmpty &&
                    (mediaPath[index].video ?? "").isNotEmpty) ...[
                  Align(
                    alignment: Alignment.center,
                    child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OpenVideoView(
                                userVideo: VideoResponse(
                                  thumbnail: mediaPath[index].thumb ?? "",
                                  video: mediaPath[index].video ?? "",
                                ),
                                baseUrlPath:
                                    Singletons.I.environment.config.imageUrl,
                              ),
                            ),
                          );
                        },
                        child: const CircleAvatar(
                          maxRadius: 12,
                          child: AppImage.asset(
                            AppImages.playIcon,
                            height: 8,
                          ),
                        )),
                  )
                ],
                Positioned(
                  top: 6,
                  right: 6,
                  // alignment: Alignment.topRight,
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: PopupMenuButton(
                      padding: EdgeInsets.zero,
                      elevation: 10,
                      offset: const Offset(-10, 30),
                      icon: Container(
                        height: 22,
                        width: 22,
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            color: context.colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(100)),
                        child: InkWell(
                            onTap: () {
                              //value.getImage(ImagePickerSelection.CoverImage);
                            },
                            child: AppImage.asset(
                              AppImages.menuIcon,
                              color: context.colorScheme.onBackground,
                              height: 5,
                              width: 5,
                            )),
                      ),
                      //shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: const BorderSide(color: AppColor.border)),
                      onSelected: (PopupMenuData item) {
                        //  Log.debug(item.id);
                        context
                            .read<BusinessProfileProvider>()
                            .setProfileAndBanner(
                              popupId: item.id,
                              photosVideoData: mediaPath[index],
                            );
                      },
                      itemBuilder: (ctx) =>
                          ((mediaPath[index].image ?? "").isNotEmpty
                                  ? context
                                      .read<BusinessProfileProvider>()
                                      .popUpImageMenu
                                  : context
                                      .read<BusinessProfileProvider>()
                                      .popUpVideoMenu)
                              .map(
                                (e) => PopupMenuItem(
                                  enabled: true,
                                  value: e,
                                  child: Row(
                                    children: [
                                      Text(
                                        e.name,
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                                fontSize: 14,
                                                color: context.colorScheme
                                                    .onSurfaceVariant,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (mediaPath.length < 5) ...[
            Material(
              color: AppColor.pink.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.hardEdge,
              child: GestureDetector(
                onTap: () {
                  value.getImage(ImagePickerSelection.MultipleImage);
                },
                child: Container(
                  height: 20,
                  width: 20,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: context.colorScheme.surfaceVariant),
                  ),
                  child: const AppImage.asset(
                    AppImages.uploadImagePlaceholder,
                  ),
                ),
              ),
            ),
          ]
        ],
      );
    });
  }
}
