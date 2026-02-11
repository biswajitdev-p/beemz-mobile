import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:package_info_plus/package_info_plus.dart';


part 'version_provider.dart';

class VersionView extends StatefulWidget {
  const VersionView({Key? key}) : super(key: key);
  static const String routeName = "/version";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => VersionProvider(context),
      child: const VersionView(),
    );
  }

  @override
  State<VersionView> createState() => _VersionViewState();
}

class _VersionViewState extends State<VersionView> {
  @override
  Widget build(BuildContext context) {
    return CommonAuthView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CommonAppBar(
          title: Text(S.of(context).titleVersion),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children:  [
              const AppImage.asset(
                AppImages.splashLogo,
                width: 150,
                height: 150,
              ),
             // const Gap(6),
              const AppImage.asset(AppImages.beemsTextLogoBlue, height: 60,),
              const Gap(10),
              Text(
                S.of(context).coupleOfClick,
                style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.onSurface, fontSize: 18),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).versionNumber(context.watch<VersionProvider>().versions ?? ""),
              style: context.textTheme.titleMedium?.copyWith(fontSize: 14),
            ),
            const Gap(10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppImage.asset(AppImages.copyRight,),
                Text(
                 "${DateTime.now().year} ${S.of(context).welcomeText}",
                  style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.primary, fontSize: 14),
                ),
              ],
            ),
            const Gap(8)
          ],
        ),
      ),
    );
  }
}
