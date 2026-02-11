import 'dart:async';
import 'dart:io';

import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/new_password/new_password_view.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'otp_verify_provider.dart';

class OtpVerifyView extends StatefulWidget {
  const OtpVerifyView({Key? key}) : super(key: key);

  static const String routeName = "otp_verify_view";

  static Widget builder(BuildContext context) {
    var args = context.args as MobileData;

    return ChangeNotifierProvider(
      create: (context) => OtpVerifyProvider(context, mobileData: args),
      child: const OtpVerifyView(),
    );
  }

  @override
  State<OtpVerifyView> createState() => _OtpVerifyViewState();
}

class _OtpVerifyViewState extends State<OtpVerifyView> {
  @override
  void initState() {
    super.initState();
    context.read<OtpVerifyProvider>().timer =
        Timer.periodic(const Duration(seconds: 1), (_) {
      if (context.read<OtpVerifyProvider>().secondsRemaining != 0) {
        setState(() {
          context.read<OtpVerifyProvider>().secondsRemaining--;
        });
      } else {
        setState(() {
          context.read<OtpVerifyProvider>().enableResend = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<OtpVerifyProvider>(context);
    return WillPopScope(
      onWillPop: () async {
        context.read<OtpVerifyProvider>().timer?.cancel();
        Navigator.of(context).pop(true);
        return true;
      },
      child: CommonAuthView(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: context.mediaQueryPadding.top + 12,
              bottom: context.mediaQueryPadding.bottom,
            ),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BackIcon(
                    color: context.colorScheme.onSurfaceVariant,
                    onPressed: () {
                      context.read<OtpVerifyProvider>().timer?.cancel();
                      Navigator.of(context).pop(true);
                    },
                  ),
                  const Gap(12),
                  Center(
                    child: SvgPicture.asset(AppImages.appLogo),
                  ),
                  const Gap(40),
                  Text(
                    S.of(context).titleOtpVerification,
                    style: context.textTheme.headlineMedium,
                  ),
                  const Gap(8),
                  Text(
                    context.read<OtpVerifyProvider>().replaceEmailOrMobile,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(36),
                  Center(
                    child: PinCodeTextField(
                      controller: initialState.otpController,
                      autofocus: true,
                      highlight: true,
                      maxLength:
                          context.read<OtpVerifyProvider>().getPinBoxLength(),
                      pinBoxRadius: 8,
                      pinBoxWidth: 42,
                      pinBoxHeight: 42,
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
                      hasError: context.select<OtpVerifyProvider, bool>(
                          (value) => value.hasError),
                      onTextChanged:
                          context.read<OtpVerifyProvider>().onOtpChange,
                      highlightPinBoxColor: context.colorScheme.secondary,
                      highlightColor: context.colorScheme.primary,
                      hasTextBorderColor: context.colorScheme.primary,
                    ),
                  ),
                  const Gap(36),
                  context.read<OtpVerifyProvider>().enableResend
                      ? Text.rich(
                          TextSpan(
                              style: context.textTheme.labelLarge,
                              children: [
                                TextSpan(
                                    text: S.of(context).textDidntReceiveACode),
                                const TextSpan(text: "  "),
                                TextSpan(
                                  text: S.of(context).tbnResend,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          decoration: TextDecoration.underline,
                                          color: context.colorScheme.primary),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      context
                                          .read<OtpVerifyProvider>()
                                          .resendOtp();
                                    },
                                ),
                              ]),
                        )
                      : Text.rich(
                          TextSpan(
                              style: context.textTheme.labelLarge,
                              children: [
                                TextSpan(text: S.of(context).youCanResendAfter),
                                const TextSpan(text: "  "),
                                TextSpan(
                                  text:
                                      "${context.read<OtpVerifyProvider>().secondsRemaining} second",
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color: context.colorScheme.primary),
                                ),
                              ]),
                        ),
                  const Gap(36),
                  ElevatedButton(
                    onPressed: context
                                .read<OtpVerifyProvider>()
                                .otpController
                                .text
                                .length ==
                            context.read<OtpVerifyProvider>().getPinBoxLength()
                        ? context.read<OtpVerifyProvider>().onVerifyOtp
                        : null,
                    style: ElevatedButton.styleFrom(
                        disabledForegroundColor:
                            AppColor.enable.withOpacity(0.38),
                        disabledBackgroundColor:
                            AppColor.enable.withOpacity(0.12)),
                    child: Text(
                      S.of(context).btnVerify,
                      style: TextStyle(
                          color: context
                                      .read<OtpVerifyProvider>()
                                      .otpController
                                      .text
                                      .length ==
                                  context
                                      .read<OtpVerifyProvider>()
                                      .getPinBoxLength()
                              ? context.colorScheme.onPrimary
                              : AppColor.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

 
}
