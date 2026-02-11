import 'dart:io';

import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'new_password_provider.dart';

class NewPasswordView extends StatefulWidget {
  const NewPasswordView({Key? key}) : super(key: key);

  static const String routeName = "/new_password_view";

  static Widget builder(BuildContext context) {
    var args = context.args as VerifyOtpResponse;
    return ChangeNotifierProvider(
      create: (context) => NewPasswordProvider(context, verifyOtpResponse: args),
      child: const NewPasswordView(),
    );
  }

  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<NewPasswordProvider>(context);

    return CommonAuthView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: context.mediaQueryPadding.top + 12,
              bottom: context.mediaQueryPadding.bottom,
            ),
            child: Form(
              key: context.read<NewPasswordProvider>().formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      context.read<NewPasswordProvider>().onBackClick();
                    },
                    child: Padding(
                      padding: const EdgeInsetsDirectional.all(8),
                      child: SvgPicture.asset(AppImages.backArrow),
                    ),
                  ),
                  const Gap(12),
                  Center(
                    child: SvgPicture.asset(AppImages.appLogo),
                  ),
                  const Gap(40),
                  Text(
                    S.of(context).titleCreateNewPassword,
                    style: context.textTheme.headlineMedium,
                  ),
                  const Gap(8),
                  Text(
                    S.of(context).descNewPassword,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(32),
                  TextFormField(
                    controller: initialState.passwordController,
                    textInputAction: TextInputAction.next,
                    obscuringCharacter: "∗",
                    validator: validatePassword,
                    obscureText: context.select<NewPasswordProvider, bool>((value) => !value.isShowPassword),
                    decoration: InputDecoration(
                      label: Text(S.of(context).labelPassword),
                      suffixIcon: Selector<NewPasswordProvider, bool>(
                          selector: (context, provider) => provider.isShowPassword,
                          builder: (context, isShow, child) {
                            return Padding(
                              padding: const EdgeInsetsDirectional.all(12),
                              child: InkWell(
                                onTap: context.read<NewPasswordProvider>().hideShowPassword,
                                child: SvgPicture.asset(
                                  isShow ? AppImages.eyeShow : AppImages.eyeHide,
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            );
                          }),
                    ),
                  ),
                  const Gap(18),
                  TextFormField(
                    controller: initialState.confirmPasswordController,
                    textInputAction: TextInputAction.done,
                    obscuringCharacter: "∗",
                    validator: (value) {
               //       print("value => $value");
                      return validateConfirmPassword(value, initialState.passwordController.text.toString());
                    },
                    obscureText: context.select<NewPasswordProvider, bool>((value) => !value.isShowConfirmPassword),
                    decoration: InputDecoration(
                      label: Text(S.of(context).labelConfirmPassword),
                      suffixIcon: Selector<NewPasswordProvider, bool>(
                          selector: (context, provider) => provider.isShowConfirmPassword,
                          builder: (context, isShowConfirmPassword, child) {
                            return Padding(
                              padding: const EdgeInsetsDirectional.all(12),
                              child: InkWell(
                                onTap: context.read<NewPasswordProvider>().hideShowConfirmPassword,
                                child: SvgPicture.asset(
                                  isShowConfirmPassword ? AppImages.eyeShow : AppImages.eyeHide,
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            );
                          }),
                    ),
                  ),
                  const Gap(48),
                  ElevatedButton(
                      onPressed: () {
                        context.read<NewPasswordProvider>().resetPassword();
                      },
                      child: Text(S.of(context).btnResetPassword)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
