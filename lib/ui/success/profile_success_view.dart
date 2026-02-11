import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';
import '../../generated/l10n.dart';

class ProfileSuccessView extends StatefulWidget {
  const ProfileSuccessView({Key? key}) : super(key: key);

  static const String routeName = "profile_success_view";

  static Widget builder(BuildContext context) {
    return const ProfileSuccessView();
  }

  @override
  State<ProfileSuccessView> createState() => _ProfileSuccessViewState();
}

class _ProfileSuccessViewState extends State<ProfileSuccessView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppImage.asset(
                AppImages.successImage,
                height: 150,
                width: 150,
              ),
              const Gap(28),
              Text(
                S.of(context).profileSuccess,
                style: context.textTheme.headlineMedium,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                S.of(context).createdSuccessfully,
                style: context.textTheme.titleMedium,
              ),
              const Gap(26),
              ElevatedButton(
                  onPressed: () {
                      Navigator.of(context).pushNamed(LinkedContactView.routeName);
                  },
                  child: Text(S.of(context).continueSuccess))
            ],
          ),
        ),
      ),
    );
  }
}
