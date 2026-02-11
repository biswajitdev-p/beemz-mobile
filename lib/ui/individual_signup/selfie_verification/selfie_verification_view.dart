import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/group_details/group_details_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../register_id_verification_view.dart';

part 'selfie_verification_provider.dart';

class SelfieVerificationView extends StatefulWidget {
  const SelfieVerificationView({Key? key}) : super(key: key);

  static const String routeName = "/selfie_verification_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SelfieVerificationProvider(context),
      child: const SelfieVerificationView(),
    );
  }

  @override
  State<SelfieVerificationView> createState() => _SelfieVerificationViewState();
}

class _SelfieVerificationViewState extends State<SelfieVerificationView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleSelfieVerification),
      ),
      body:  Column(
        children: [
          CommonTrustSettingSnackBar(status: Singletons.I.pref.userData?.trustDetails?.image ?? 0,from: S.of(context).titleSelfieVerification),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                context.watch<SelfieVerificationProvider>().selfieImagePath == null && context.watch<SelfieVerificationProvider>().selfieImageServerPath == null ?
                GestureDetector(
                  onTap: () {
                    context.read<SelfieVerificationProvider>().getCameraImage(imageSource: prefix.ImageSource.camera);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: context.colorScheme.surfaceVariant),
                        borderRadius: const BorderRadius.all(Radius.circular(8.0))),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 36, bottom: 36),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            const AppImage.asset(AppImages.uploadImagePlaceholder,height: 26,width: 26,fit: BoxFit.cover,),
                            const Gap(12),
                            Text(
                              S.of(context).titleUploadYourSelfie,
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.surfaceVariant,fontSize: 16),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ) :
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child:(context.read<SelfieVerificationProvider>().selfieImagePath ?? "").isNotEmpty ? Image.file(
                        File(context.read<SelfieVerificationProvider>().selfieImagePath ?? ""),
                        fit: BoxFit.cover,
                        height: 150,
                        width: 150,
                      ) : AppImage.network(
                          "${Singletons.I.environment.config.imageUrl}${context.read<SelfieVerificationProvider>().selfieImageServerPath.toString()}",
                        fit: BoxFit.cover,
                        radius: 8,
                        height: 150,
                        width: 150,
                        placeHolder: AppImages.placeholderSquare,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 14),
                      child: SizedBox(
                          width: 155,
                          child: ElevatedButton(
                              onPressed: () {
                                context.read<SelfieVerificationProvider>().getCameraImage(imageSource: prefix.ImageSource.camera);
                              },
                              child: Text(S.of(context).btnChangePhoto))),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
     /* bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  context.read<SelfieVerificationProvider>().verifySelfie();
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                ),
                child: Text(S.of(context).btnUploadSelfie,
                    style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
              ),
            )),
      ),*/
    );
  }
}
