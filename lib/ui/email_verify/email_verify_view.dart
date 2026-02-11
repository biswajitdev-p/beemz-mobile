import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/new_password/new_password_view.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'email_verify_provider.dart';

class EmailVerifyView extends StatefulWidget {
  const EmailVerifyView({Key? key}) : super(key: key);

  static const String routeName = "email_verify_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EmailVerifyProvider(context),
      child: const EmailVerifyView(),
    );
  }

  @override
  State<EmailVerifyView> createState() => _EmailVerifyViewState();
}

class _EmailVerifyViewState extends State<EmailVerifyView> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: CommonAuthView(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: context.mediaQueryPadding.top + 20,
              bottom: context.mediaQueryPadding.bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    context.read<EmailVerifyProvider>().onBackClick();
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
                  S.of(context).titleCheckYourEmail,
                  style: context.textTheme.headlineMedium,
                ),
                const Gap(8),
                Text(
                  S.of(context).descEmailVerify,
                  style: context.textTheme.labelLarge,
                ),
                const Gap(60),
                Center(child: SvgPicture.asset(AppImages.emailVerify)),
                const Gap(48),
                ElevatedButton(
                    onPressed: () {
                      context.read<EmailVerifyProvider>().onNext();
                    },
                    child: Text(S.of(context).btnNext)),
                const Gap(40),
                Center(
                  child: InkWell(
                    onTap: context.read<EmailVerifyProvider>().onBackClick,
                    child: Text(
                      S.of(context).textSkipIWillConfirmLater,
                      style: context.textTheme.labelLarge,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
