import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact_us_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/version/version_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'app_settings_provider.dart';

class AppSettingsView extends StatefulWidget {
  const AppSettingsView({Key? key}) : super(key: key);

  static const String routeName = "/app_setting_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppSettingsProvider(context),
      child: const AppSettingsView(),
    );
  }

  @override
  State<AppSettingsView> createState() => _AppSettingsViewState();
}

class _AppSettingsViewState extends State<AppSettingsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleAppSettings),
      ),
      body: CommonAuthView(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonProfileTile(
                  title: S.of(context).titleUpdates,
                  /*isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.updates,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<AppSettingsProvider>().checkAppUpdates();
                  },
                  backgroundColor: const Color(0xFFF152FF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).titleVersion,
                  /* isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.versions,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<AppSettingsProvider>().checkVersion();
                  },
                  backgroundColor: const Color(0xFF404EFF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).termsConditions,
                  /* isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.term,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    launchUrlBrowser(AppConstants.termsCondition);
                  },
                  backgroundColor: const Color(0xFFFF5E4B),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).privacyPolicy,
                  /* isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.policy,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    launchUrlBrowser(AppConstants.privacyPolicy);
                  },
                  backgroundColor: const Color(0xFF00CF73),
                ),
                /*const Gap(14),
                const Divider(color: AppColor.lightGrey),
                const Gap(14),
                CommonProfileTile(
                  title: Singletons.I.pref.userData?.status == 0 ? S.of(context).titleActiveAccount : S.of(context).titleInactiveAccount,
                  isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),
                  image: AppImage.asset(
                    AppImages.createBusiness,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    if (Singletons.I.pref.userData?.status == 0) {
                      context.read<AppSettingsProvider>().deleteAccount();
                    } else {
                      showDialog(
                          context: context,
                          builder: (_) {
                            return ChangeNotifierProvider<AppSettingsProvider>.value(
                              value: context.read<AppSettingsProvider>(),
                              child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: InActiveDialog()),
                            );
                          });
                    }
                  },
                  backgroundColor: const Color(0xFFF152FF),
                ),
                const Gap(14),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InActiveDialog extends StatefulWidget {
  const InActiveDialog({Key? key}) : super(key: key);

  @override
  State<InActiveDialog> createState() => _InActiveDialogState();
}

class _InActiveDialogState extends State<InActiveDialog> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 31, bottom: 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).titleInactiveAccount,
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge?.copyWith(fontSize: 18),
          ),
          const Gap(14),
          Text(
            S.of(context).descInactiveAccount,
            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
          ),
          const Gap(14),
          OutlinedButton(
            onPressed: () {
              context.read<AppSettingsProvider>().openDatePicker();
            },
            style: OutlinedButton.styleFrom(
              backgroundColor: context.colorScheme.background,
              foregroundColor: context.colorScheme.surfaceVariant,
              side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(context.watch<AppSettingsProvider>().inActiveDate.isEmpty
                      ? S.of(context).txtSelectDateForInactiveAccount
                      : context.watch<AppSettingsProvider>().inActiveDate),
                ),
                const Gap(8),
                AppImage.asset(
                  AppImages.calendar,
                  fit: BoxFit.cover,
                  height: 20,
                  width: 20,
                  color: context.colorScheme.surfaceVariant,
                ),
              ],
            ),
          ),
          const Gap(31),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColor.lightCard.withOpacity(0.2)),
                  child: FittedBox(
                    child: Text(
                      S.of(context).cancel,
                      style: context.textTheme.headlineLarge?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(16),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<AppSettingsProvider>().deleteAccount(inActiveDate: context.read<AppSettingsProvider>().inActiveDate);
                    Navigator.of(context).pop();
                  },
                  child: FittedBox(
                    fit: BoxFit.fill,
                    child: Text(
                      S.of(context).btnInactive,
                      style: context.textTheme.headlineLarge?.copyWith(
                        color: context.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

