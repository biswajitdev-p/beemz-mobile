import 'package:beemz/common/validator.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/business_signup/business_ads/business_ads_provider.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class BusinessAdsView extends StatefulWidget {
  const BusinessAdsView({Key? key}) : super(key: key);

  static const String routeName = "/businessAds";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => BusinessAdsProvider(context,args),
      child: const BusinessAdsView(),
    );
  }

  @override
  State<BusinessAdsView> createState() => _BusinessAdsViewState();
}

class _BusinessAdsViewState extends State<BusinessAdsView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: context.colorScheme.background,
          image: const DecorationImage(
              image: AssetImage(
                AppImages.bottomBg,
              ),
              alignment: Alignment.bottomRight)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CommonAppBar(title: const Text(""),),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: context.read<BusinessAdsProvider>().idVerificationKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(44),
                  Text(
                    S.of(context).titleBusinessAdvertisement,
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(10),
                  Text(
                    S.of(context).decSubmitYourBusinessAdvertisementnaudioVideoImage,
                    style: context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(30),
                  TextFormField(
                    controller: context.watch<BusinessAdsProvider>().adMessageController,
                    textInputAction: TextInputAction.next,
                    validator: validateMessage,
                    decoration: InputDecoration(
                      labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                      label: Text(S.of(context).decAdvertisementMessage),
                    ),
                  ),
                  const Gap(24),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(
                      S.of(context).titleAdvertisementVideoPhoto,
                      style: context.textTheme.labelLarge,
                    ),
                  ),
                  const Gap(8),
                  context.watch<BusinessAdsProvider>().idImageServerPath == null
                      ? GestureDetector(
                          onTap: () {
                            context.read<BusinessAdsProvider>().pickMedia();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: context.colorScheme.surfaceVariant),
                                borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 25, bottom: 25),
                              child: Align(
                                alignment: Alignment.center,
                                child: Column(
                                  children: [
                                    const AppImage.asset(AppImages.uploadImagePlaceholder),
                                    const Gap(7),
                                    Text(
                                      S.of(context).btnUploadMedia,
                                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: AppImage.network(
                                context.read<BusinessAdsProvider>().idImageServerPath ?? "",
                                fit: BoxFit.cover,
                                height: 96,
                                width: 96,
                                radius: 8,
                                placeHolder: AppImages.placeholderSquare,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 14),
                              child: Container(
                                constraints: const BoxConstraints(minWidth: 155,maxWidth: 170),
                                child: ElevatedButton(
                                    onPressed: () {
                                      context.read<BusinessAdsProvider>().pickMedia();
                                    },
                                    child: Text(S.of(context).btnChangeMedia)),
                              ),
                            ),
                          ],
                        ),
                  const Gap(24),
                  context.watch<BusinessAdsProvider>().audioPath.isNullOrEmpty == true
                      ? GestureDetector(
                          onTap: () {
                            context.read<BusinessAdsProvider>().onRecordAudio();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: context.colorScheme.surfaceVariant),
                                borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 15, bottom: 15, left: 20),
                              child: Align(
                                alignment: Alignment.center,
                                child: Row(
                                  children: [
                                    const AppImage.asset(AppImages.mic),
                                    const Gap(10),
                                    Text(
                                      S.of(context).decRecordAudio,
                                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSecondary),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(S.of(context).introAudio,
                                style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.onSecondary)),
                            GestureDetector(
                              onTap: () {
                                context.read<BusinessAdsProvider>().onPlayTap();
                              },
                              child: const Padding(
                                padding: EdgeInsets.all(10),
                                child: AppImage.asset(
                                  AppImages.playRecordedAudio,
                                  width: 12,
                                  height: 16,
                                ),
                              ),
                            )
                          ],
                        ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
              padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<BusinessAdsProvider>().submit();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).btnSubmit,
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                ),
              )),
        ),
      ),
    );
  }
}
