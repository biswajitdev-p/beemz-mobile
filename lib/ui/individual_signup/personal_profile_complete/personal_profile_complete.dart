import 'dart:io';

import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/video_view_player.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact_us_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/feed/feed_view.dart';
import 'package:beemz/ui/individual_signup/change_mobile_email/change_mobile_email_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/individual_signup/personal_profile_complete/photos_permission_view.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/ui/individual_signup/register_step_three_view.dart';
import 'package:beemz/ui/individual_signup/register_step_two_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/record_audio/recoed_audio_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/image_picker.dart' as common;
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:just_audio/just_audio.dart' as ap;
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_compress_v2/video_compress_v2.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../../common/path_provider.dart';
import '../../../common/validator.dart';
import '../../../l10n/l10n.dart';
import '../../../widgets/audio_player.dart';
import '../../../widgets/country_picker.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:path/path.dart' as path;
import 'package:resources/resources.dart';

part 'personal_profile_complete_provider.dart';

class PersonalProfileComplete extends StatefulWidget {
  const PersonalProfileComplete({Key? key}) : super(key: key);

  static const String routeName = "personal_profile_complete";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PersonalProfileCompleteProvider(context,
          country: CountryPickerUtils.getCountryByPhoneCode("27")),
      child: const PersonalProfileComplete(),
    );
  }

  @override
  State<PersonalProfileComplete> createState() =>
      _PersonalProfileCompleteState();
}

class _PersonalProfileCompleteState extends State<PersonalProfileComplete> {
  @override
  Widget build(BuildContext context) {
    return Consumer<PersonalProfileCompleteProvider>(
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

                      const Gap(24),
                      Text(
                        S.of(context).bannerPicture,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      value.userImageImagePath.isNullOrEmpty
                          ? GestureDetector(
                              onTap: () {
                                value.getImage(ImagePickerSelection.CoverImage);
                                //Log.debug("CoverImage :: ");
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
                                          "upload your banner picture",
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
                                      value.userImageImagePath.toString(),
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
                                        value.getImage(
                                            ImagePickerSelection.CoverImage);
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
                      const Gap(24),
                      Text(
                        S.of(context).textProfilePicture,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      value.profileImageServerPath.isNullOrEmpty
                          ? GestureDetector(
                              onTap: () {
                                value.getImage(ImagePickerSelection.Profile);
                                //Log.debug("PROFILE :: ");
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
                                          S.of(context).uploadPhoto,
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
                                    Singletons.I.environment.config.imageUrl +
                                        value.profileImageServerPath.toString(),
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
                                        value.getImage(
                                            ImagePickerSelection.Profile);
                                      },
                                      child: Text(S.of(context).btnChangePhoto),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                      const Gap(24),
                      Text(
                        S.of(context).photos,
                        style: context.textTheme.labelLarge,
                      ),
                      const Gap(8),
                      /*SizedBox(
                        height: context.watch<PersonalProfileCompleteProvider>().media.length > 2
                            ? 240
                            : 120,
                        width: double.infinity,
                        child: postUploadView(
                            mediaPath: context.watch<PersonalProfileCompleteProvider>().media,
                            context: context),
                      ),*/
                      postUploadView(
                          mediaPath: context
                              .watch<PersonalProfileCompleteProvider>()
                              .media,
                          context: context),
                      // ],

                      TextFormField(
                        minLines: 5,
                        // maxLength: 1000,
                        maxLines: 5,
                        controller: value.bioController,
                        //validator: validateBio,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1000)
                        ],
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decUserBioMax200Character),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.userStatusController,
                        textInputAction: TextInputAction.next,

                        //validator: validateStatus,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).decUserStatus),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<PersonalProfileCompleteProvider>()
                                  .showStatusDialog();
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
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).labelUserName),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.fullNameController,
                        validator: validateFullName,
                        readOnly: value.letChangeFullName,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                              RegExp("[0-9a-zA-Z]")),
                        ],
                        // maxLength: 30,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).hintFullName),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<PersonalProfileCompleteProvider>()
                                  .openChangeMobileEmail(
                                      change: ChangeData.fullName);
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
                        keyboardType: const TextInputType.numberWithOptions(
                            signed: true, decimal: false),
                        //readOnly: value.letChangeMobile ?? false,
                        readOnly: true,
                        //validator: validateMobileNumber,
                        decoration: InputDecoration(
                          hintText: S.of(context).hintPhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.personalNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(
                                  v, MobileNumberType.Personal);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<PersonalProfileCompleteProvider>()
                                  .openChangeMobileEmail(
                                      change: ChangeData.mobile);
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
                            labelStyle: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.surfaceVariant),
                            label: Text(S.of(context).hintEmail),
                            suffixIcon: InkWell(
                              onTap: () {
                                context
                                    .read<PersonalProfileCompleteProvider>()
                                    .openChangeMobileEmail(
                                        change: ChangeData.email);
                              },
                              child: getEditIcon(),
                            )),
                      ),
                      const Gap(24),
                      Text(
                        S.of(context).titleOptionalInformation,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(fontSize: 16),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.secondaryMobileController,
                        textInputAction: TextInputAction.next,
                        validator: value.secondaryMobileController.text
                                .trim()
                                .isNotEmpty
                            ? validateMobileNumber
                            : null,
                        readOnly: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(
                            signed: true, decimal: false),
                        decoration: InputDecoration(
                          hintText: S.of(context).decSecondaryPhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.secondaryProfileNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(
                                  v, MobileNumberType.Secondary);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<PersonalProfileCompleteProvider>()
                                  .openChangeMobileEmail(
                                      change: ChangeData.secondaryMobile);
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
                        keyboardType: const TextInputType.numberWithOptions(
                            signed: true, decimal: false),
                        validator: value.alternativeMobileController.text
                                .trim()
                                .isNotEmpty
                            ? validateMobileNumber
                            : null,
                        decoration: InputDecoration(
                          hintText: S.of(context).decAlternativePhoneNumber,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant),
                          prefixIcon: CountryPicker(
                            country: value.alternativeNumber,
                            onTap: () {},
                            onCountrySelected: (v) {
                              value.selectedCountry(
                                  v, MobileNumberType.Alternative);
                            },
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              context
                                  .read<PersonalProfileCompleteProvider>()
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
                      value.saveProfile();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child: Text(S.of(context).btnSaveChanges,
                        style: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 16, color: context.colorScheme.surface)),
                  ),
                )),
          ),
        ),
      ),
    );
  }

  Widget postUploadView(
      {required BuildContext context,
      List<PhotosVideoData> mediaPath = const []}) {
    return Consumer<PersonalProfileCompleteProvider>(
        builder: (context, value, child) {
      //Log.debug("mediaPath.length: ${mediaPath.length}");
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
                        //Log.debug(item.id);
                        context
                            .read<PersonalProfileCompleteProvider>()
                            .setProfileAndBanner(
                              popupId: item.id,
                              photosVideoData: mediaPath[index],
                            );
                      },
                      itemBuilder: (ctx) =>
                          ((mediaPath[index].image ?? "").isNotEmpty
                                  ? context
                                      .read<PersonalProfileCompleteProvider>()
                                      .popUpImageMenu
                                  : context
                                      .read<PersonalProfileCompleteProvider>()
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
