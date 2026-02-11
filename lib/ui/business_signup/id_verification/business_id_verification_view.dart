import 'dart:developer';

import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/business_signup/id_verification/business_id_verification_provider.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class BusinessIdVerification extends StatefulWidget {
  const BusinessIdVerification({Key? key}) : super(key: key);

  static const String routeName = "/businessIdVerification";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => BusinessIdVerificationProvider(context, args),
      child: const BusinessIdVerification(),
    );
  }

  @override
  State<BusinessIdVerification> createState() => _BusinessIdVerificationState();
}

class _BusinessIdVerificationState extends State<BusinessIdVerification> {
  @override
  void initState() {
    context.read<BusinessIdVerificationProvider>().getCountryData();
    super.initState();
  }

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
        appBar: CommonAppBar(
          title: Text(S.of(context).titleBusinessValidation),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 24,
              left: 24,
              right: 24,
            ),
            child: Form(
              key: context.read<BusinessIdVerificationProvider>().idVerificationKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*const Gap(44),
                  Text(
                    S.of(context).titleVerification,
                    style: context.textTheme.headlineMedium?.copyWith(color: context.colorScheme.onSecondary),
                  ),
                  const Gap(10),
                  Text(
                    S.of(context).titleVerifyBusinessDocuments,
                    style: context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onSecondary),
                  ),*/
                  Text(
                    S.of(context).uploadIncorporationregistrationlicenseDocument,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(8),
                  Consumer<BusinessIdVerificationProvider>(
                    builder: (context, value, child) {

                      print("businessssssssssssssssssssssssssssss validationsssssssssssssssssssssssssssssssssss");
                     // inspect(value);
                      return value.idImageServerPath == null
                          ? GestureDetector(
                              onTap: () {
                                context.read<BusinessIdVerificationProvider>().openDocumentSheet();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: value.isImageEmpty ? context.colorScheme.error : context.colorScheme.surfaceVariant),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(8.0),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 25, bottom: 25),
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Column(
                                      children: [
                                        const AppImage.asset(AppImages.uploadImagePlaceholder),
                                        const Gap(7),
                                        Text(
                                          S.of(context).uploadDocuments,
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
                                if (value.idImageServerPath!.split(".").last.toLowerCase() == "pdf" ||
                                    value.idImageServerPath!.split(".").last.toLowerCase() == "doc" ||
                                    value.idImageServerPath!.split(".").last.toLowerCase() == "docx") ...[
                                  Container(
                                    height: 96,
                                    width: 96,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.rectangle,
                                      border: Border.all(color: AppColor.border, width: 1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsetsDirectional.all(16),
                                    child: AppImage.asset(
                                      AppImages.docsChat,
                                      fit: BoxFit.cover,
                                      color: context.colorScheme.primary,
                                      height: 30,
                                      width: 30,
                                    ),
                                  ),
                                ] else ...[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: AppImage.network(
                                      value.idImageServerPath ?? "",
                                      fit: BoxFit.cover,
                                      height: 96,
                                      width: 96,
                                      radius: 8,
                                      placeHolder: AppImages.placeholderSquare,
                                    ),
                                  )
                                ],
                                if (context.read<BusinessIdVerificationProvider>().isAbleToUpload()) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(left: 14),
                                    child: SizedBox(
                                      width: 100,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          context.read<BusinessIdVerificationProvider>().openDocumentSheet();
                                        },
                                        child: Text(S.of(context).upload),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            );
                    },
                  ),
                  const Gap(24),
                  TextFormField(
                    controller: context.watch<BusinessIdVerificationProvider>().idNumberController,
                    textInputAction: TextInputAction.next,
                    validator: validateIdNumber,
                    decoration: InputDecoration(
                      labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                      label: Text(S.of(context).businessLicenseregistrationNumber),
                    ),
                  ),
                  const Gap(24),
                  Text(
                    S.of(context).titleSelectCountry,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(8),
                  DropdownButtonFormField<String>(
                    style: const TextStyle(color: AppColor.primary, fontSize: 14),
                    icon: AppImage.squareAsset(
                      AppImages.iconsDownArrow,
                      color: context.colorScheme.surfaceVariant,
                      size: 16,
                    ),
                    items: context
                        .read<BusinessIdVerificationProvider>()
                        .countryList
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(
                              e,
                              style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (String? val) {
                      context.read<BusinessIdVerificationProvider>().setSelectedCountry(val ?? "");
                    },
                    value: context.read<BusinessIdVerificationProvider>().selectedDocsCountry,
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: context.read<BusinessIdVerificationProvider>().isAbleToUpload()
              ? Padding(
                  padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<BusinessIdVerificationProvider>().verifyId();
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                      ),
                      child: Text(S.of(context).saveInformation,
                          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                    ),
                  ),
                )
              : Singletons.I.pref.businessData?.docsUploadStatus == BusinessDocsUploadStatus.pending.value
                  ? Text(
                      "your uploaded documents are under verification",
                      textAlign: TextAlign.center,
                      style: context.textTheme.displayMedium?.copyWith(color: AppColor.orange),
                    )
                  : Singletons.I.pref.businessData?.docsUploadStatus == BusinessDocsUploadStatus.accept.value
                      ? Text(
                          "your uploaded documents are verified",
                          textAlign: TextAlign.center,
                          style: context.textTheme.displayMedium?.copyWith(color: AppColor.green),
                        )
                      : const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class IdDocumentPicker extends StatefulWidget {
  const IdDocumentPicker({Key? key}) : super(key: key);

  @override
  State<IdDocumentPicker> createState() => _IdDocumentPickerState();
}

class _IdDocumentPickerState extends State<IdDocumentPicker> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.only(top: (20 + context.topPadding), start: 26, end: 26, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            S.of(context).uploadDocument,
            style: context.textTheme.labelMedium?.copyWith(fontSize: 18),
          ),
          const Gap(20),
          const Divider(
            thickness: 1,
          ),
          const Gap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: UploadDocument(
                    title: S.of(context).gallery,
                    image: AppImages.gallery,
                    onTap: () {
                      context.read<BusinessIdVerificationProvider>().getImage();
                      Navigator.of(context).pop();
                    }),
              ),
              const Gap(20),
              Expanded(
                child: UploadDocument(
                    title: S.of(context).document,
                    image: AppImages.docsChat,
                    onTap: () {
                      context.read<BusinessIdVerificationProvider>().pickFile();
                      Navigator.of(context).pop();
                    }),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class UploadDocument extends StatelessWidget {
  String image;
  String title;
  VoidCallback onTap;

  UploadDocument({Key? key, required this.image, required this.title, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 100,
        width: 95,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          border: Border.all(color: AppColor.border, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppImage.squareAsset(image, size: 20, fit: BoxFit.cover),
            const Gap(8),
            Text(
              title,
              style: context.textTheme.labelMedium?.copyWith(fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
