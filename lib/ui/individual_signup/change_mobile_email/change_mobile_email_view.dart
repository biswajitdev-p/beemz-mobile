import 'dart:io';

import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:provider/provider.dart';

part 'change_mobile_email_provider.dart';

class ChangeMobileEmailView extends StatefulWidget {
  const ChangeMobileEmailView({Key? key}) : super(key: key);

  static const String routeName = "/change_mobile_email_view";

  static Widget builder(BuildContext context) {
    var args = context.args as ChangeMobileEmailData;
    //Log.debug("CheckChangeDataArgs: ${args.email},${args.mobile},${args.changeData}");
    return ChangeNotifierProvider(
      create: (context) => ChangeMobileEmailProvider(context, changeData: args),
      child: const ChangeMobileEmailView(),
    );
  }

  @override
  State<ChangeMobileEmailView> createState() => _ChangeMobileEmailViewState();
}

class _ChangeMobileEmailViewState extends State<ChangeMobileEmailView> {
  @override
  Widget build(BuildContext context) {
    //Log.debug("ChangeMobileData: ${context.read<ChangeMobileEmailProvider>().changeData.changeData}");
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(context.read<ChangeMobileEmailProvider>().getTitleName()),
        onBackTap: () {
          if (context.read<ChangeMobileEmailProvider>().changeData.isBusiness) {
            Navigator.of(context).pushNamed(MainView.routeName);
          } else {
            Navigator.of(context).pop();
          }
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            children: [
              if (context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.mobile ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.secondaryMobile ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.alternativeMobile) ...[
                TextFormField(
                  controller: context
                      .read<ChangeMobileEmailProvider>()
                      .newMobileController,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                  ],
                  keyboardType: const TextInputType.numberWithOptions(
                      signed: true, decimal: false),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (String val) {
                    context
                        .read<ChangeMobileEmailProvider>()
                        .checkOtpEnable(val: val, change: ChangeData.mobile);
                  },
                  validator: validateMobileNumber,
                  readOnly: context.read<ChangeMobileEmailProvider>().isSentOtp,
                  decoration: InputDecoration(
                    hintText: "123 456 7890",
                    prefixIcon: CountryPicker(
                      country:
                          context.watch<ChangeMobileEmailProvider>().newCountry,
                      onCountrySelected: context
                          .watch<ChangeMobileEmailProvider>()
                          .selectedNewCountry,
                    ),
                  ),
                ),
              ] else if (context
                      .read<ChangeMobileEmailProvider>()
                      .changeData
                      .changeData ==
                  ChangeData.email) ...[
                TextFormField(
                  controller: context
                      .read<ChangeMobileEmailProvider>()
                      .newEmailController,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.emailAddress,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: validateEmail,
                  readOnly: context.read<ChangeMobileEmailProvider>().isSentOtp,
                  onChanged: (String val) {
                    context
                        .read<ChangeMobileEmailProvider>()
                        .checkOtpEnable(val: val, change: ChangeData.email);
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                      RegExp(" "),
                    ),
                  ],
                  decoration: InputDecoration(
                    label: Text(S.of(context).labelEmail),
                  ),
                ),
              ] else if (context
                      .read<ChangeMobileEmailProvider>()
                      .changeData
                      .changeData ==
                  ChangeData.fullName) ...[
                TextFormField(
                  controller: context
                      .read<ChangeMobileEmailProvider>()
                      .newFullNameController,
                  textInputAction: TextInputAction.done,
                  validator: validateFullName,
                  readOnly: context.read<ChangeMobileEmailProvider>().isSentOtp,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (String val) {
                    context
                        .read<ChangeMobileEmailProvider>()
                        .checkOtpEnable(val: val, change: ChangeData.fullName);
                  },
                  //maxLength: 30,
                  decoration: InputDecoration(
                    label: (context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .isBusiness)
                        ? Text(S.of(context).businessName)
                        : Text(S.of(context).textFullName),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
              ],
              if (context.read<ChangeMobileEmailProvider>().isSentOtp ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.parentEmailVerify ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.parentMobileVerify ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.verifyMobile ||
                  context
                          .read<ChangeMobileEmailProvider>()
                          .changeData
                          .changeData ==
                      ChangeData.verifyEmail) ...[
                const Gap(36),
                Text(
                  context.read<ChangeMobileEmailProvider>().getOtpSentDesc(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelLarge?.copyWith(
                      color: context.colorScheme.onSecondary, fontSize: 14),
                ),
                const Gap(5),
                Center(
                  child: PinCodeTextField(
                    controller:
                        context.read<ChangeMobileEmailProvider>().otpController,
                    highlight: true,
                    pinBoxRadius: 8,
                    maxLength: context
                        .read<ChangeMobileEmailProvider>()
                        .getPinBoxLength(),
                    pinBoxWidth: 46,
                    pinBoxHeight: 46,
                    pinBoxOuterPadding: const EdgeInsets.all(4),
                    pinBoxBorderWidth: 1.5,
                    errorBorderColor: context.colorScheme.error,
                    defaultBorderColor: context.colorScheme.surfaceVariant,
                    wrapAlignment: WrapAlignment.center,
                    pinBoxDecoration:
                        ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                    pinTextStyle: TextStyle(
                        fontSize: 18,
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600),
                    pinTextAnimatedSwitcherTransition:
                        ProvidedPinBoxTextAnimation.scalingTransition,
                    pinTextAnimatedSwitcherDuration:
                        const Duration(milliseconds: 300),
                    keyboardType: TextInputType.number,
                    onTextChanged:
                        context.read<ChangeMobileEmailProvider>().onOtpChange,
                    hasError: context.select<ChangeMobileEmailProvider, bool>(
                        (value) => value.hasError),
                    highlightPinBoxColor: context.colorScheme.secondary,
                    highlightColor: context.colorScheme.primary,
                    hasTextBorderColor: context.colorScheme.primary,
                  ),
                ),
                const Gap(18),
              ],
              const Gap(18),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(
                left: 15, right: 15, bottom: context.bottomInset + 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (context.read<ChangeMobileEmailProvider>().isSentOtp ||
                    context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .changeData ==
                        ChangeData.parentEmailVerify ||
                    context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .changeData ==
                        ChangeData.parentMobileVerify ||
                    context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .changeData ==
                        ChangeData.verifyMobile ||
                    context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .changeData ==
                        ChangeData.verifyEmail) ...[
                  Text.rich(
                    TextSpan(style: context.textTheme.labelLarge, children: [
                      TextSpan(text: S.of(context).textDidntReceiveACode),
                      const TextSpan(text: "  "),
                      TextSpan(
                        text: S.of(context).tbnResend,
                        style: context.textTheme.displayMedium?.copyWith(
                            decoration: TextDecoration.underline,
                            color: context.colorScheme.primary),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.read<ChangeMobileEmailProvider>().getOtp();
                          },
                      ),
                    ]),
                  ),
                  const Gap(10),
                ],
                getButton()
              ],
            )),
      ),
    );
  }

  getButton() {
    return Column(
      children: [
        context.read<ChangeMobileEmailProvider>().isSentOtp ||
                context
                        .read<ChangeMobileEmailProvider>()
                        .changeData
                        .changeData ==
                    ChangeData.parentEmailVerify ||
                context
                        .read<ChangeMobileEmailProvider>()
                        .changeData
                        .changeData ==
                    ChangeData.parentMobileVerify ||
                context
                        .read<ChangeMobileEmailProvider>()
                        .changeData
                        .changeData ==
                    ChangeData.verifyMobile ||
                context
                        .read<ChangeMobileEmailProvider>()
                        .changeData
                        .changeData ==
                    ChangeData.verifyEmail
            ? ElevatedButton(
                onPressed: () {
                  if (!context.read<ChangeMobileEmailProvider>().hasError) {
                    if (context.read<ChangeMobileEmailProvider>().isSentOtp) {
                      context.read<ChangeMobileEmailProvider>().verifyOtp();
                    } else if (context
                                .read<ChangeMobileEmailProvider>()
                                .changeData
                                .changeData ==
                            ChangeData.parentEmailVerify ||
                        context
                                .read<ChangeMobileEmailProvider>()
                                .changeData
                                .changeData ==
                            ChangeData.parentMobileVerify ||
                        context
                                .read<ChangeMobileEmailProvider>()
                                .changeData
                                .changeData ==
                            ChangeData.verifyMobile ||
                        context
                                .read<ChangeMobileEmailProvider>()
                                .changeData
                                .changeData ==
                            ChangeData.verifyEmail) {
                      context
                          .read<ChangeMobileEmailProvider>()
                          .verifyCreateOtp();
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      context.watch<ChangeMobileEmailProvider>().hasError
                          ? context.colorScheme.surfaceVariant
                          : context.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0)),
                ),
                child: Text(S.of(context).btnVerify,
                    style: context.textTheme.headlineLarge?.copyWith(
                        fontSize: 16, color: context.colorScheme.background)),
              )
            : context.read<ChangeMobileEmailProvider>().changeData.changeData ==
                    ChangeData.fullName
                ? Row(
                    children: [
                      if (Singletons.I.pref.isBusinessSelect) ...[
                        if (Singletons.I.pref.businessData?.isEmailVerified ==
                            1) ...[
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (context
                                    .read<ChangeMobileEmailProvider>()
                                    .isGetOtpEnable) {
                                  context
                                      .read<ChangeMobileEmailProvider>()
                                      .getOtp(
                                          isNameChange: true,
                                          loginSignup: LoginSignUpVerify.email);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context
                                        .watch<ChangeMobileEmailProvider>()
                                        .isGetOtpEnable
                                    ? context.colorScheme.primary
                                    : context.colorScheme.surfaceVariant,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                              ),
                              child: Text(S.of(context).emailOtp,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          fontSize: 16,
                                          color:
                                              context.colorScheme.background)),
                            ),
                          ),
                        ],
                        if (Singletons.I.pref.businessData?.isMobileVerified ==
                            1) ...[
                          const Gap(4),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (context
                                    .read<ChangeMobileEmailProvider>()
                                    .isGetOtpEnable) {
                                  context
                                      .read<ChangeMobileEmailProvider>()
                                      .getOtp(
                                          isNameChange: true,
                                          loginSignup:
                                              LoginSignUpVerify.mobile);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context
                                        .watch<ChangeMobileEmailProvider>()
                                        .isGetOtpEnable
                                    ? context.colorScheme.primary
                                    : context.colorScheme.surfaceVariant,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                              ),
                              child: Text(S.of(context).mobileOtp,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          fontSize: 16,
                                          color:
                                              context.colorScheme.background)),
                            ),
                          ),
                        ],
                      ] else ...[
                        if ((context
                                    .read<ChangeMobileEmailProvider>()
                                    .changeData
                                    .email ??
                                "")
                            .isNotEmpty) ...[
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (context
                                    .read<ChangeMobileEmailProvider>()
                                    .isGetOtpEnable) {
                                  context
                                      .read<ChangeMobileEmailProvider>()
                                      .getOtp(
                                          isNameChange: true,
                                          loginSignup: LoginSignUpVerify.email);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context
                                        .watch<ChangeMobileEmailProvider>()
                                        .isGetOtpEnable
                                    ? context.colorScheme.primary
                                    : context.colorScheme.surfaceVariant,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                              ),
                              child: Text(S.of(context).emailOtp,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          fontSize: 16,
                                          color:
                                              context.colorScheme.background)),
                            ),
                          ),
                        ],
                        if ((context
                                    .read<ChangeMobileEmailProvider>()
                                    .changeData
                                    .mobile ??
                                "")
                            .isNotEmpty) ...[
                          const Gap(4),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (context
                                    .read<ChangeMobileEmailProvider>()
                                    .isGetOtpEnable) {
                                  context
                                      .read<ChangeMobileEmailProvider>()
                                      .getOtp(
                                          isNameChange: true,
                                          loginSignup:
                                              LoginSignUpVerify.mobile);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context
                                        .watch<ChangeMobileEmailProvider>()
                                        .isGetOtpEnable
                                    ? context.colorScheme.primary
                                    : context.colorScheme.surfaceVariant,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0)),
                              ),
                              child: Text(S.of(context).mobileOtp,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          fontSize: 16,
                                          color:
                                              context.colorScheme.background)),
                            ),
                          ),
                        ],
                      ],
                    ],
                  )
                : context
                            .read<ChangeMobileEmailProvider>()
                            .changeData
                            .changeData ==
                        ChangeData.createBusiness
                    ? Container()
                    : ElevatedButton(
                        onPressed: () {
                          if (context
                              .read<ChangeMobileEmailProvider>()
                              .isGetOtpEnable) {
                            context.read<ChangeMobileEmailProvider>().getOtp();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context
                                  .watch<ChangeMobileEmailProvider>()
                                  .isGetOtpEnable
                              ? context.colorScheme.primary
                              : context.colorScheme.surfaceVariant,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0)),
                        ),
                        child: Text(S.of(context).btnGetOtp,
                            style: context.textTheme.headlineLarge?.copyWith(
                                fontSize: 16,
                                color: context.colorScheme.background)),
                      ),
      ],
    );
  }
}
