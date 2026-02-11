import 'dart:io';

import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'forgot_password_provider.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({Key? key}) : super(key: key);

  static const String routeName = "/forgot_password_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ForgotPasswordProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const ForgotPasswordView(),
    );
  }

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<ForgotPasswordProvider>(context);

    return CommonAuthView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: context.mediaQueryPadding.top + 12,
            bottom: context.mediaQueryPadding.bottom,
          ),
          child: Form(
            key: context.read<ForgotPasswordProvider>().formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BackIcon(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                const Gap(12),
                Center(
                  child: SvgPicture.asset(AppImages.appLogo),
                ),
                const Gap(40),
                Text(
                  S.of(context).titleResetPassword,
                  style: context.textTheme.headlineMedium,
                ),
                const Gap(8),
                Text(
                  context.read<ForgotPasswordProvider>().isForgotWithMobile ?S.of(context).enterYourMobileNumberToGetOtp:S.of(context).enterYourEmailAddressToGetOtp,
                  style: context.textTheme.labelLarge,
                ),
                const Gap(32),
                if (context.read<ForgotPasswordProvider>().isForgotWithMobile) ...[
                  TextFormField(
                    controller: initialState.mobileController,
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
                        country: context.read<ForgotPasswordProvider>().country,
                        onCountrySelected: context.read<ForgotPasswordProvider>().selectedCountry,
                      ),
                    ),
                  ),
                ] else ...[
                  TextFormField(
                    controller: initialState.emailController,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.emailAddress,
                    validator: validateEmail,
                    decoration: InputDecoration(
                      label: Text(S.of(context).labelEmail),
                    ),
                  ),
                ],
                const Gap(48),
                ElevatedButton(
                    onPressed: () {
                      context.hideKeyboard();
                      context.read<ForgotPasswordProvider>().onNext();
                    },
                    child: Text(S.of(context).btnNext)),
                const Gap(32),
                Center(
                    child: Text(S.of(context).textOr,
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant))),
                const Gap(32),
                OutlinedButton(
                  onPressed: () {
                    context.hideKeyboard();
                    context.read<ForgotPasswordProvider>().forgotPasswordChange();
                  },
                  style: OutlinedButton.styleFrom(backgroundColor: context.colorScheme.onPrimary),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        context.watch<ForgotPasswordProvider>().isForgotWithMobile ? AppImages.email : AppImages.call,
                        height: 20,
                        width: 20,
                      ),
                      const Gap(8),
                      Text(context.watch<ForgotPasswordProvider>().isForgotWithMobile
                          ? S.of(context).btnResetPasswordWithMail
                          : S.of(context).btnResetPasswordMobileNumber),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
