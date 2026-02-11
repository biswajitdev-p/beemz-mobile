import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:flutter/services.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/business_signup/business_referennce/business_references_view.dart';
import 'package:beemz/ui/business_signup/id_verification/business_id_verification_view.dart';
import 'package:beemz/ui/individual_signup/home_address/home_address_view.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/individual_signup/selfie_verification/selfie_verification_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:local_auth/local_auth.dart';
import 'package:network/network.dart';

// import 'package:local_authentication/local_authentication.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'trust_setting_provider.dart';

class TrustSettingView extends StatefulWidget {
  const TrustSettingView({Key? key}) : super(key: key);

  static const String routeName = "/trust_setting";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TrustSettingProvider(context),
      child: const TrustSettingView(),
    );
  }

  @override
  State<TrustSettingView> createState() => _TrustSettingViewState();
}

class _TrustSettingViewState extends State<TrustSettingView> {
  @override
  Widget build(BuildContext context) {
    //Log.debug("ReferenceStatus: ${context.watch<TrustSettingProvider>().userData?.trustDetails?.reference}");
    return Scaffold(
      extendBody: true,
      appBar: CommonAppBar(
        title: Text(
          Singletons.I.pref.isBusinessSelect
              ? S.of(context).titleBusinessDocument
              : S.of(context).titleTrustSettings,
        ),
      ),
      body: CommonAuthView(
        child: Builder(builder: (context) {
          return Padding(
            padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 20,
                bottom: context.bottomPadding + 14),
            // padding:  const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: ListView(
              clipBehavior: Clip.hardEdge,
              shrinkWrap: true,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!Singletons.I.pref.isBusinessSelect) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColor.trailingColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).yourTrustLevel,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.primary,
                                fontSize: 14,
                              ),
                            ),
                            const Gap(12),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    context
                                        .read<TrustSettingProvider>()
                                        .getTrustLevel(),
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                      color: AppColor.green,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),

                                RatingBarIndicator(
                                  itemBuilder: (context, index) =>
                                      const AppImage.asset(
                                    AppImages.fullRating,
                                    height: 15,
                                    width: 15,
                                  ),
                                  itemSize: 15,
                                  itemCount: 5,
                                  itemPadding: const EdgeInsets.all(2),
                                  rating: context
                                          .read<TrustSettingProvider>()
                                          .userData
                                          ?.trust
                                          .toDouble() ??
                                      0,
                                  unratedColor: AppColor.grey,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      const Gap(20),
                      Text(
                        S.of(context).trustDefination,
                        style: context.textTheme.headlineLarge?.copyWith(
                            color: context.colorScheme.onSecondary,
                            fontSize: 16),
                      ),
                      const Gap(20),
                      ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            var trustDefinition = context
                                .read<TrustSettingProvider>()
                                .trustDefinitionList[index];
                            return Row(
                              children: [
                                Expanded(
                                  child: RatingBarIndicator(
                                    itemBuilder: (context, index) =>
                                        const AppImage.asset(
                                      AppImages.fullRating,
                                      height: 15,
                                      width: 15,
                                    ),
                                    itemSize: 15,
                                    itemCount: 5,
                                    rating:
                                        trustDefinition.trustLevel.toDouble(),
                                    unratedColor: AppColor.grey,
                                    itemPadding: const EdgeInsets.all(2),
                                  ),
                                ),
                                Text(
                                  trustDefinition.trustName,
                                  style: context.textTheme.labelLarge,
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) {
                            return index ==
                                    context
                                            .read<TrustSettingProvider>()
                                            .trustDefinitionList
                                            .length -
                                        1
                                ? const Gap(0)
                                : const Gap(10);
                          },
                          itemCount: context
                              .read<TrustSettingProvider>()
                              .trustDefinitionList
                              .length),
                    ],
                    // if (Platform.isIOS) ...[
                    const Gap(20),
                    // ],
                    CommonProfileTile(
                      title: Singletons.I.pref.isBusinessSelect
                          ? S.of(context).titleBusinessValidation
                          : S.of(context).titleIdVerification,
                      /*isPrefixRequired: false,
                      padding: const EdgeInsets.all(18),*/
                      image: AppImage.asset(
                        AppImages.idVerification,
                        color: context.colorScheme.surface,
                      ),
                      onTap: () {
                        context
                            .read<TrustSettingProvider>()
                            .openIdVerification();
                      },
                      backgroundColor: const Color(0xFFF152FF),
                      isSuffix: !Singletons.I.pref.isBusinessSelect,
                      suffixIcon: context
                          .read<TrustSettingProvider>()
                          .getVerificationIcon(
                              status: context
                                      .read<TrustSettingProvider>()
                                      .userData
                                      ?.trustDetails
                                      ?.id ??
                                  0),
                    ),
                    if (!Singletons.I.pref.isBusinessSelect) ...[
                      const Gap(14),
                      CommonProfileTile(
                        title: S.of(context).titleSelfieVerification,
                        /*isPrefixRequired: false,
                        padding: const EdgeInsets.all(18),*/
                        image: AppImage.asset(
                          AppImages.selfieVerification,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          context
                              .read<TrustSettingProvider>()
                              .openSelfieVerification();
                        },
                        backgroundColor: const Color(0xFFFF5E4B),
                        isSuffix: true,
                        suffixIcon: context
                            .read<TrustSettingProvider>()
                            .getVerificationIcon(
                                status: context
                                        .read<TrustSettingProvider>()
                                        .userData
                                        ?.trustDetails
                                        ?.image ??
                                    0),
                      ),
                      const Gap(14),
                      CommonProfileTile(
                        title: S.of(context).decHomeAddress,
                        /*isPrefixRequired: false,
                        padding: const EdgeInsets.all(18),*/
                        image: AppImage.asset(
                          AppImages.map,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          context
                              .read<TrustSettingProvider>()
                              .openHomeAddress();
                        },
                        backgroundColor: const Color(0xFF404EFF),
                        isSuffix: true,
                        suffixIcon: context
                            .read<TrustSettingProvider>()
                            .getVerificationIcon(
                                status: context
                                        .read<TrustSettingProvider>()
                                        .userData
                                        ?.trustDetails
                                        ?.address ??
                                    0),
                      ),
                      const Gap(14),
                      CommonProfileTile(
                        title: S.of(context).titleReferences,
                        /*isPrefixRequired: false,
                        padding: const EdgeInsets.all(18),*/
                        image: AppImage.asset(
                          AppImages.reference,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          context.read<TrustSettingProvider>().openReference();
                        },
                        backgroundColor: const Color(0xFFFF70AD),
                        isSuffix: true,
                        suffixIcon: context
                            .read<TrustSettingProvider>()
                            .getVerificationIcon(
                                status: context
                                        .watch<TrustSettingProvider>()
                                        .userData
                                        ?.trustDetails
                                        ?.reference ??
                                    0),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: !Singletons.I.pref.isBusinessSelect
          ? ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                child: Opacity(
                  opacity: 1,
                  child: BottomAppBar(
                    child: Padding(
                        padding: EdgeInsets.only(
                            left: 15,
                            right: 15,
                            bottom: context.bottomInset + 8),
                        child: Text(
                          "note: ${S.of(context).descLocationGet}",
                          style: context.textTheme.displayMedium,
                        )),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
