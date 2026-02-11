import 'dart:io';

import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/group_info/group_info_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/utils/firebase_utils.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:firebase_auth/firebase_auth.dart' as fbauth;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

part 'register_provider.dart';

class RegisterView extends StatefulWidget {
  static const String routeName = "/register_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RegisterProvider(context,
          country: CountryPickerUtils.getCountryByPhoneCode(
              Singletons.I.pref.myCountryCode)),
      child: const RegisterView(),
    );
  }

  const RegisterView({Key? key}) : super(key: key);

  @override
  State<RegisterView> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<RegisterProvider>(context);
    return CommonAuthView(
      padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: context.mediaQueryPadding.top + 40,
          bottom: context.mediaQueryPadding.bottom),
      child: ValueListenableBuilder(
          valueListenable: context.read<RegisterProvider>().isLoading,
          builder: (context, isLoading, _) {
            return Stack(
              children: [
                Scaffold(
                  backgroundColor: Colors.transparent,
                  // backgroundColor: Colors.amber,
                  body: SingleChildScrollView(
                    child: Form(
                      key: initialState.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: SvgPicture.asset(AppImages.appLogo),
                          ),
                          const Gap(5),
                          Center(
                            child: SvgPicture.asset(
                                AppImages.beemsTextLogoBlack,
                                height: 30),
                          ),
                          const Gap(5),
                          Center(
                            child: Text(
                              S.of(context).coupleOfClick,
                              style: context.textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const Gap(16),
                          /*Text(
                          S.of(context).textSignUpToContinue,
                          style: context.textTheme.titleLarge,
                        ),
                        const Gap(32),*/
                          TextFormField(
                            controller: initialState.fullNameController,
                            textInputAction: TextInputAction.next,
                            autovalidateMode:
                                context.read<RegisterProvider>().autoValidate,
                            keyboardType: TextInputType.name,
                            validator: validateName,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp("[a-zA-Z ]"))
                            ],
                            //maxLength: 30,
                            decoration: InputDecoration(
                              label: Text(S.of(context).textFullName),
                            ),
                            textCapitalization: TextCapitalization.words,
                          ),
                          // if (context
                          //     .watch<RegisterProvider>()
                          //     .isSignUpWithMobile) ...[
                          //   const Gap(18),
                          //   TextFormField(
                          //     controller: initialState.mobileController,
                          //     textInputAction: TextInputAction.next,
                          //     autovalidateMode:
                          //         context.read<RegisterProvider>().autoValidate,
                          //     inputFormatters: [
                          //       FilteringTextInputFormatter.digitsOnly,
                          //       LengthLimitingTextInputFormatter(12),
                          //     ],
                          //     keyboardType:
                          //         const TextInputType.numberWithOptions(
                          //             signed: true, decimal: false),
                          //     validator: validateMobileNumber,
                          //     decoration: InputDecoration(
                          //       hintText: "123 456 7890",
                          //       prefixIcon: CountryPicker(
                          //         country:
                          //             context.read<RegisterProvider>().country,
                          //         onCountrySelected: context
                          //             .read<RegisterProvider>()
                          //             .selectedCountry,
                          //       ),
                          //     ),
                          //   ),
                          // ] else ...[
                            const Gap(18),
                            TextFormField(
                              controller: initialState.emailController,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.emailAddress,
                              autovalidateMode:
                                  context.read<RegisterProvider>().autoValidate,
                              validator: validateEmail,
                              decoration: InputDecoration(
                                label: Text(S.of(context).labelEmail),
                              ),
                            ),
                          // ],
                          const Gap(18),
                          TextFormField(
                            controller: initialState.passwordController,
                            textInputAction: TextInputAction.next,
                            obscuringCharacter: "∗",
                            validator: validatePassword,
                            autovalidateMode:
                                context.read<RegisterProvider>().autoValidate,
                            obscureText: context.select<RegisterProvider, bool>(
                                (value) => !value.isShow),
                            decoration: InputDecoration(
                              label: Text(S.of(context).labelPassword),
                              suffixIcon: Selector<RegisterProvider, bool>(
                                  selector: (context, provider) =>
                                      provider.isShow,
                                  builder: (context, isShow, child) {
                                    return Padding(
                                      padding:
                                          const EdgeInsetsDirectional.all(12),
                                      child: InkWell(
                                          onTap: context
                                              .read<RegisterProvider>()
                                              .hideShowPassword,
                                          child: SvgPicture.asset(
                                              isShow
                                                  ? AppImages.eyeShow
                                                  : AppImages.eyeHide,
                                              color:
                                                  context.colorScheme.primary)),
                                    );
                                  }),
                            ),
                          ),
                          const Gap(4),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                                "your password must be min. 6 characters in length",
                                style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.onTertiary,
                                    fontSize: 12)),
                          ),
                          const Gap(18),
                          TextFormField(
                            controller: initialState.confirmPasswordController,
                            textInputAction: TextInputAction.done,
                            autovalidateMode:
                                context.read<RegisterProvider>().autoValidate,
                            validator: (value) {
                              //      print("value => $value");
                              return validateConfirmPassword(
                                  value,
                                  initialState.passwordController.text
                                      .toString());
                            },
                            obscuringCharacter: "∗",
                            obscureText: context.select<RegisterProvider, bool>(
                                (value) => !value.isShowConfirm),
                            decoration: InputDecoration(
                              label: Text(S.of(context).labelConfirmPassword),
                              suffixIcon: Selector<RegisterProvider, bool>(
                                  selector: (context, provider) =>
                                      provider.isShowConfirm,
                                  builder: (context, isShowConfirm, child) {
                                    return Padding(
                                      padding:
                                          const EdgeInsetsDirectional.all(12),
                                      child: InkWell(
                                          onTap: context
                                              .read<RegisterProvider>()
                                              .hideShowConfirmPassword,
                                          child: SvgPicture.asset(
                                              isShowConfirm
                                                  ? AppImages.eyeShow
                                                  : AppImages.eyeHide,
                                              color:
                                                  context.colorScheme.primary)),
                                    );
                                  }),
                            ),
                          ),
                          const Gap(16),
                          Row(
                            children: [
                              Selector<RegisterProvider, bool>(
                                selector: (context, provider) =>
                                    provider.isTermSelect,
                                builder: (context, value, child) {
                                  return SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: Checkbox(
                                        side: BorderSide(
                                          color: context.theme
                                              .primaryColorDark, // Set the border color to purple
                                        ),
                                        fillColor: MaterialStateProperty
                                            .resolveWith<Color?>(
                                                (Set<MaterialState> states) {
                                          if (states.contains(
                                              MaterialState.selected)) {
                                            return context
                                                .theme.primaryColorDark;
                                          }
                                          return context.colorScheme.surface;
                                        }),
                                        value: value,
                                        onChanged: (value) {
                                          context
                                              .read<RegisterProvider>()
                                              .onChangeCheckBox(value);
                                        }),
                                  );
                                },
                              ),
                              const Gap(4),
                              Center(
                                child: Text.rich(
                                  TextSpan(
                                      style: context.textTheme.displayMedium,
                                      children: [
                                        TextSpan(
                                            text:
                                                S.of(context).textIAcceptAllThe,
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                                    color: context.colorScheme
                                                        .onTertiary)),
                                        const TextSpan(text: "  "),
                                        TextSpan(
                                            text: S
                                                .of(context)
                                                .textTermsConditions,
                                            style: context
                                                .textTheme.displayMedium
                                                ?.copyWith(
                                                    decoration: TextDecoration
                                                        .underline,
                                                    color: context
                                                        .colorScheme.primary),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                launchUrlBrowser(AppConstants
                                                    .termsCondition);
                                              })
                                      ]),
                                ),
                              )
                            ],
                          ),
                          const Gap(44),
                          ElevatedButton(
                              onPressed: () {
                                context.read<RegisterProvider>().onSignUp();
                              },
                              child: Text(S.of(context).btnSignUp)),
                          // const Gap(32),
                          // Center(
                          //     child: Text(S.of(context).textOr,
                          //         style: context.textTheme.labelLarge?.copyWith(
                          //             color:
                          //                 context.colorScheme.surfaceVariant))),
                          // const Gap(32),
                          // OutlinedButton(
                          //   onPressed: () {
                          //     context.hideKeyboard();
                          //     context.read<RegisterProvider>().signupChange();
                          //   },
                          //   style: OutlinedButton.styleFrom(
                          //       backgroundColor: context.colorScheme.onPrimary),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       SvgPicture.asset(
                          //         context
                          //                 .watch<RegisterProvider>()
                          //                 .isSignUpWithMobile
                          //             ? AppImages.email
                          //             : AppImages.call,
                          //         height: 20,
                          //         width: 20,
                          //       ),
                          //       const Gap(8),
                          //       Text(context
                          //               .watch<RegisterProvider>()
                          //               .isSignUpWithMobile
                          //           ? S.of(context).btnSignUpWithMail
                          //           : S.of(context).btnSignUpWithMobileNumber),
                          //     ],
                          //   ),
                          // ),
                          const Gap(16),
                          Center(
                              child: Text(S.of(context).textOr,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      color:
                                          context.colorScheme.surfaceVariant))),
                          const Gap(16),
                          Center(
                              child: Text("sign up with social",
                                  style: context.textTheme.labelLarge?.copyWith(
                                      color:
                                          context.colorScheme.surfaceVariant))),
                          const Gap(16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  context
                                      .read<RegisterProvider>()
                                      .signInWithGoogle();
                                },
                                child: SvgPicture.asset(
                                  AppImages.iconGoogle,
                                  height: 36,
                                  width: 36,
                                ),
                              ),
                              //* Disable facebook login
                              // InkWell(
                              //   onTap: () {
                              //     context
                              //         .read<RegisterProvider>()
                              //         .signInWithFacebook();
                              //   },
                              //   child: SvgPicture.asset(
                              //     AppImages.iconFaceBook,
                              //     height: 36,
                              //     width: 36,
                              //   ),
                              // ),
                              if (Platform.isIOS) ...[
                                InkWell(
                                  onTap: () {
                                    context
                                        .read<RegisterProvider>()
                                        .signInWithApple();
                                  },
                                  child: SvgPicture.asset(
                                    AppImages.iconApple,
                                    height: 36,
                                    width: 36,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const Gap(32),
                          Center(
                            child: Text.rich(
                              TextSpan(
                                  style: context.textTheme.labelLarge,
                                  children: [
                                    TextSpan(
                                        text: S
                                            .of(context)
                                            .textAlreadyHaveAnAccount),
                                    const TextSpan(text: "  "),
                                    TextSpan(
                                      text: S.of(context).textLogIn,
                                      style: context.textTheme.displayMedium
                                          ?.copyWith(
                                              decoration:
                                                  TextDecoration.underline,
                                              color:
                                                  context.colorScheme.primary),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.of(context).pop();
                                        },
                                    ),
                                  ]),
                            ),
                          ),
                          const Gap(8),
                        ],
                      ),
                    ),
                  ),
                ),
                //* Display a loading indicator if the login process is in progress
                if (context.read<RegisterProvider>().isLoading.value)
                  const Center(child: CircularProgressIndicator()),
              ],
            );
          }),
    );
  }
}
