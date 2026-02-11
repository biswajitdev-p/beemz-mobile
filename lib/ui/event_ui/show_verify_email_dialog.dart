import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

class ShowVerifyMailDialog {
  static void showVerifyMailDialog(
      BuildContext context, VoidCallback onPressed) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).btnVerifyMail,
                    style: context.textTheme.displayLarge,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).completeVerifyMailDesc,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            onPressed();
                            // var mobileData = const MobileData(
                            //     email: 'test123@yopmail.com',
                            //     loginOrSignUp: LoginSignUpVerify.email,
                            //     userComeFrom: UserComeFrom.login,
                            //     isMobile: false);

                            //   // context.read<OtpVerifyProvider>().onVerifyOtp;

                            // Navigator.of(context)
                            //     .pushReplacementNamed(OtpVerifyView.routeName,arguments: mobileData);
                          },
                          child: Text(S.of(context).verify),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        });
  }
}
