import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/group_info/group_info_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/widgets/dots_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart'as carousel_slider;
import 'package:core/core.dart';
// import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:flutter/material.dart' hide CarouselController;


part 'intro_provider.dart';

class IntroScreen extends StatefulWidget {
  static const String routeName = "/intro";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<IntroProvider>(
        create: (context) => IntroProvider(context),
        builder: (context, child) => const IntroScreen());
  }

  const IntroScreen({Key? key}) : super(key: key);

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<IntroProvider>(
      builder: (context, value, child) => Scaffold(
        body: SafeArea(
          child: Stack(children: [
            value.introList.isNotEmpty
                ? Column(
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SvgPicture.asset(AppImages.introBackground,
                                height: MediaQuery.of(context).size.width /
                                    0.9 /*,width: context.mediaQuery.size.width,*/),
                          ],
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
            Container(
              margin: const EdgeInsetsDirectional.only(top: 100),
              alignment: AlignmentDirectional.center,
              child: PageView.builder(
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        AppImage.asset(
                          value.introList[value.index].image,
                          height: 250,
                          width: 250,
                        ),
                        Gap(context.height / 7),
                        Align(
                          child: Text(value.introList[value.index].title,
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 24,
                                  color: context.colorScheme.onSecondary)),
                        ),
                        const Gap(8),
                        Text(value.introList[value.index].des,
                            textAlign: TextAlign.center,
                            style: context.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                                color: context.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  );
                },
                controller: value.pageController,
                itemCount: value.introList.length,
                onPageChanged: (values) {
                  value.onPageChange(values);
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: context.height * 0.040, right: context.width * 0.17),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /*value.index != 0
                      ? GestureDetector(
                          child: SvgPicture.asset(
                            AppImages.backArrow,
                            color: context.colorScheme.primary,
                          ),
                          onTap: () {
                            value.onPreviousPage();
                          },
                        )
                      : const SizedBox.shrink(),*/
                  Container(),
                  value.index != 2
                      ? GestureDetector(
                          onTap: () {
                            value.onSkip();
                          },
                          child: Text(S.of(context).btnSkip,
                              style: context.textTheme.labelLarge?.copyWith(
                                  fontSize: 16,
                                  color: context.colorScheme.primary)),
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          ]),
        ),
        bottomNavigationBar: BottomAppBar(
          elevation: 0,
          child: Padding(
              padding: EdgeInsets.only(
                  left: 15, right: 15, bottom: context.bottomInset + 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DotsIndicator(
                    itemCount: value.introList.length,
                    selectedIndex: value.index,
                    color: AppColor.primary,
                    height: 10,
                    width: 10,
                    selectedHeight: 7,
                    selectedWidth: 20,
                    gap: 5,
                  ),
                  const Gap(50),
                  ElevatedButton(
                    onPressed: () {
                      value.onNextPage();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child: Text(value.introList[value.index].btnTitle,
                        style: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 16, color: context.colorScheme.surface)),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
