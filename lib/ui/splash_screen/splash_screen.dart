import 'dart:convert';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/introduction/intro_screen.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/splash_screen/sample_json_data.dart';
import 'package:core/core.dart';
import 'package:http/http.dart' as http;
import 'package:country_codes/country_codes.dart';

import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';

part 'splash_page_provider.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = "/splash";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SplashPageProvider(context),
      child: const SplashScreen(),
    );
    return const SplashScreen();
  }

  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with AfterLayoutMixin {
  @override
  void initState() {
    getCountryCode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var read = context.read<SplashPageProvider>();

    return Consumer<SplashPageProvider>(builder: (context, value, child) {
      return Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(color: context.colorScheme.primary),
              child: AppImage.asset(
                AppImages.splashGradientBackground,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                fit: BoxFit.fill,
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppImage.asset(
                    AppImages.splashLogo,
                    width: 150,
                    height: 150,
                  ),
                  const Gap(6),
                  const AppImage.asset(AppImages.beemsTextLogo, height: 60),
                  const Gap(10),
                  Text(
                    S.of(context).coupleOfClick,
                    style: context.textTheme.titleMedium?.copyWith(
                        color: context.colorScheme.onPrimary, fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  void afterFirstLayout(BuildContext context) {
    Future.delayed(
      const Duration(seconds: 5),
      () {
        var pref = Singletons.I.pref;
        if (pref.isLogin || pref.isGuestLogin) {
           // context.read<SplashPageProvider>().getPostList(lastId: '', showLoading: true);
          Navigator.of(context).pushReplacementNamed(MainView.routeName);
          // Navigator.of(context).pushReplacementNamed(MyApp.routeName);
        } else {
          if (pref.isFirstTime) {
            Navigator.of(context).pushReplacementNamed(IntroScreen.routeName);
          } else {
            Navigator.of(context).pushReplacementNamed(LoginView.routeName);
          }
        }
      },
    );
  }

  Future<void> getCountryCode() async {
    await CountryCodes.init();
    CountryDetails details = CountryCodes.detailsForLocale();
    //  Log.debug("GetCountryCode: ${details.dialCode}");
    if ((details.dialCode ?? "").isNotEmpty) {
      var code = (details.dialCode ?? "").split("+")[1];
      Singletons.I.pref.myCountryCode = code;
    } else {
      Singletons.I.pref.myCountryCode = "27";
    }
  }
}
