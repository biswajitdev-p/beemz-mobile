rimport 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:beemz/app/app.dart';
import 'package:beemz/common/firebase_otp.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/forgot_password/forgot_password_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/sign_up/register_view.dart';
import 'package:beemz/utils/firebase_utils.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:beemz/widgets/login_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart' as fbauth;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

part 'login_provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  static const String routeName = "/login_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LoginProvider(context,
          country: CountryPickerUtils.getCountryByPhoneCode(
              Singletons.I.pref.myCountryCode)),
      child: const LoginView(),
    );
  }

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<LoginProvider>(context);
    return CommonAuthView(
      child: ValueListenableBuilder(
          valueListenable: context.read<LoginProvider>().isLoading,
          builder: (context, isLoading, _) {
            return Stack(
              children: [
                Scaffold(
                  backgroundColor: Colors.transparent,
                  body: SingleChildScrollView(
                    padding: EdgeInsets.only(
                        left: 24,
                        right: 24,
                        top: context.mediaQueryPadding.top + 40,
                        bottom: context.mediaQueryPadding.bottom),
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
                          Text(
                            // context.read<LoginProvider>().isLoginWithMobile
                            //     ? S.of(context).hintEnterMobileNumber
                            //     : 
                                S.of(context).hintEnterEmail,
                            style: context.textTheme.titleLarge,
                          ),
                          // const Gap(32),
                          // if (context
                          //     .watch<LoginProvider>()
                          //     .isLoginWithMobile) ...[
                          //   TextFormField(
                          //     controller: initialState.mobileController,
                          //     textInputAction: TextInputAction.next,
                          //     inputFormatters: [
                          //       FilteringTextInputFormatter.digitsOnly,
                          //       LengthLimitingTextInputFormatter(12),
                          //     ],
                          //     keyboardType:
                          //         const TextInputType.numberWithOptions(
                          //             signed: true, decimal: false),
                          //     autovalidateMode:
                          //         context.read<LoginProvider>().autoValidate,
                          //     validator: validateMobileNumber,
                          //     decoration: InputDecoration(
                          //       hintText: "123 456 7890",
                          //       prefixIcon: CountryPicker(
                          //         country:
                          //             context.read<LoginProvider>().country,
                          //         onCountrySelected: context
                          //             .read<LoginProvider>()
                          //             .selectedCountry,
                          //       ),
                          //     ),
                          //   ),
                          // ] else ...[
                            TextFormField(
                              controller: initialState.emailController,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.emailAddress,
                              autovalidateMode:
                                  context.read<LoginProvider>().autoValidate,
                              validator: validateEmail,
                              inputFormatters: [
                                FilteringTextInputFormatter.deny(
                                  RegExp(" "),
                                ),
                              ],
                              decoration: InputDecoration(
                                label: Text(S.of(context).labelEmail),
                              ),
                            ),
                          // ],
                          const Gap(18),
                          TextFormField(
                            controller: initialState.passwordController,
                            textInputAction: TextInputAction.done,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(12),
                              FilteringTextInputFormatter.deny(
                                RegExp(" "),
                              ),
                            ],
                            validator: validatePassword,
                            obscuringCharacter: "∗",
                            obscureText: context.select<LoginProvider, bool>(
                                (value) => !value.isShow),
                            decoration: InputDecoration(
                              label: Text(S.of(context).labelPassword),
                              suffixIcon: Selector<LoginProvider, bool>(
                                  selector: (context, provider) =>
                                      provider.isShow,
                                  builder: (context, isShow, child) {
                                    return Padding(
                                      padding:
                                          const EdgeInsetsDirectional.all(12),
                                      child: InkWell(
                                        onTap: context
                                            .read<LoginProvider>()
                                            .hideShowPassword,
                                        child: SvgPicture.asset(
                                            isShow
                                                ? AppImages.eyeShow
                                                : AppImages.eyeHide,
                                            color: context.colorScheme.primary),
                                      ),
                                    );
                                  }),
                            ),
                          ),
                          const Gap(16),
                          Row(
                            children: [
                              /*Selector<LoginProvider, bool>(
                              selector: (context, provider) => provider.isRemember,
                              builder: (context, value, child) {
                                return SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: Checkbox(
                                      value: value,
                                      onChanged: (value) {
                                        context.read<LoginProvider>().onChangeCheckBox(value);
                                      }),
                                );
                              },
                            ),
                            const Gap(4),
                            Text(
                              S.of(context).textRememberMe,
                              style: context.textTheme.labelLarge,
                            ),*/
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  context
                                      .read<LoginProvider>()
                                      .forgotPassword();
                                },
                                child: Text(
                                  S.of(context).textForgetPassword,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          color: context.colorScheme.primary,
                                          decoration: TextDecoration.underline),
                                ),
                              ),
                            ],
                          ),
                          const Gap(44),
                          ElevatedButton(
                              onPressed: () {
                                context.read<LoginProvider>().userLogin();
                              },
                              child: Text(S.of(context).btnLogIn)),
                          // const Gap(22),
                          // Center(
                          //     child: Text(S.of(context).textOr,
                          //         style: context.textTheme.labelLarge?.copyWith(
                          //             color:
                          //                 context.colorScheme.surfaceVariant))),
                          // const Gap(22),
                          // OutlinedButton(
                          //   onPressed: () {
                          //     context.hideKeyboard();
                          //     context.read<LoginProvider>().loginChange();
                          //   },
                          //   style: OutlinedButton.styleFrom(
                          //       backgroundColor: context.colorScheme.onPrimary),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       SvgPicture.asset(
                          //         context
                          //                 .watch<LoginProvider>()
                          //                 .isLoginWithMobile
                          //             ? AppImages.email
                          //             : AppImages.call,
                          //         height: 20,
                          //         width: 20,
                          //       ),
                          //       const Gap(8),
                          //       Text(context
                          //               .watch<LoginProvider>()
                          //               .isLoginWithMobile
                          //           ? S.of(context).btnLogWithMail
                          //           : S.of(context).btnLogWithMobileNumber),
                          //     ],
                          //   ),
                          // ),
                          /*const Gap(8),
                        OutlinedButton(
                          onPressed: () {
                            context.read<LoginProvider>().guestLogin();
                          },
                          style: OutlinedButton.styleFrom(backgroundColor: context.colorScheme.onPrimary),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppImages.guest,
                                height: 20,
                                width: 20,
                              ),
                              const Gap(8),
                              Text(S.of(context).btnContinueAsAGuest),
                            ],
                          ),
                        ),*/
                          const Gap(16),
                          Center(
                              child: Text(S.of(context).textOr,
                                  style: context.textTheme.labelLarge?.copyWith(
                                      color:
                                          context.colorScheme.surfaceVariant))),
                          const Gap(16),
                          Center(
                              child: Text("login with social",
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
                                      .read<LoginProvider>()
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
                              //     context.read<LoginProvider>().signInWithFacebook();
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
                                        .read<LoginProvider>()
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
                                            .textDontHaveAnAccount),
                                    const TextSpan(text: "  "),
                                    TextSpan(
                                      text: S.of(context).textSignUp,
                                      style: context.textTheme.displayMedium
                                          ?.copyWith(
                                              decoration:
                                                  TextDecoration.underline,
                                              color:
                                                  context.colorScheme.primary),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          context
                                              .read<LoginProvider>()
                                              .register();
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
                if (context.read<LoginProvider>().isLoading.value)
                  const Center(child: CircularProgressIndicator()),
              ],
            );
          }),
    );
  }
}
