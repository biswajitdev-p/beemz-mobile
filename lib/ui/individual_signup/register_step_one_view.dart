import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/location_permission.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact_us_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/individual_signup/change_mobile_email/change_mobile_email_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/individual_signup/permissions/location_permission_view.dart';
import 'package:beemz/ui/individual_signup/register_step_three_view.dart';
import 'package:beemz/ui/individual_signup/register_step_two_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/record_audio/recoed_audio_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:just_audio/just_audio.dart' as ap;
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../common/path_provider.dart';
import '../../common/validator.dart';
import '../../generated/l10n.dart';
import '../../widgets/audio_player.dart';
import '../../widgets/country_picker.dart';
import '../../widgets/image_picker.dart' as common;
import 'permissions/chat_permission_view.dart';
import 'permissions/designation_permission_view.dart';
import 'permissions/visibility_permission_view.dart';
import 'personal_profile_complete/photos_permission_view.dart';

part 'individual_register_provider.dart';

class RegisterStepOneView extends StatefulWidget {
  const RegisterStepOneView({Key? key}) : super(key: key);

  static const String routeName = "/register_step_one_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const RegisterStepOneView(),
    );
  }

  @override
  State<RegisterStepOneView> createState() => _RegisterStepOneViewState();
}

class _RegisterStepOneViewState extends State<RegisterStepOneView> {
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
            title: const Text(""),
          ),
          body: SingleChildScrollView(
            child: Form(
                key: value.formKey,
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
                        S.of(context).titleProfile,
                        style: context.textTheme.headlineMedium,
                      ),
                      const Gap(8),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Step 1 / ${value.totalStep} ', style: context.textTheme.titleLarge),
                            TextSpan(
                                text: '(Optional)',
                                style:
                                    context.textTheme.titleLarge?.copyWith(color: context.colorScheme.surfaceVariant)),
                          ],
                        ),
                      ),
                      const Gap(30),
                      TextFormField(
                        controller: value.userNameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).textUserName),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.fullNameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).textFullName),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.mobileController,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12),
                        ],
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                        validator: validateMobileNumber,
                        decoration: InputDecoration(
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          hintText: S.of(context).decEnterYourPhoneNumber,
                          prefixIcon: CountryPicker(
                            country: value.country,
                            onCountrySelected: (value) {},
                          ),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.userStatusController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).textUserStatus),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.emailController,
                        textInputAction: TextInputAction.next,
                        validator: validateEmail,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).labelEmail),
                        ),
                      ),
                      const Gap(24),
                      TextFormField(
                        controller: value.refereesController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                          label: Text(S.of(context).labelReferees),
                        ),
                      ),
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
                      value.toSecondStep();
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
