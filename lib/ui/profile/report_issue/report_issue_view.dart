import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/args_models/report_issue_args_model.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/event_ui/show_verify_email_dialog.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart' as prefix;
import 'package:layout/layout.dart';
import 'package:mime/mime.dart' as mime;
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'report_issue_provider.dart';

class ReportIssueView extends StatefulWidget {
  const ReportIssueView({Key? key}) : super(key: key);

  static const String routeName = "report_issue";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as ReportTypeArgsModel;

    return ChangeNotifierProvider(
      create: (context) => ReportIssueProvider(context, reportTypeArgs: argument),
      child: const ReportIssueView(),
    );
  }

  @override
  State<ReportIssueView> createState() => _ReportIssueViewState();
}

class _ReportIssueViewState extends State<ReportIssueView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleReportAnIssue),
      ),
      body: CommonAuthView(
        child: Padding(
          padding: EdgeInsets.only(left: 24, right: 24, top: 20, bottom: context.bottomPadding),
          child: SingleChildScrollView(
            child: Form(
              key: context.read<ReportIssueProvider>().formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "subject",
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  Selector<ReportIssueProvider, List<ReportSubjectData>>(
                      selector: (p0, p1) => p1.subjectTypeList,
                      builder: (context, value, child) {
                        return value.isNotEmpty
                            ? DropdownButtonFormField<ReportSubjectData>(
                                validator: (data) {
                                  if (data != value.first) {
                                    return null;
                                  }
                                  return S.of(context).subjectIsRequired;
                                },
                                style: const TextStyle(color: AppColor.primary, fontSize: 14),
                                isExpanded: true,
                                icon: AppImage.squareAsset(
                                  AppImages.downArrow,
                                  color: context.colorScheme.surfaceVariant,
                                  size: 16,
                                ),
                                items: value.map(
                                  (map) {
                                    return DropdownMenuItem(
                                      value: map,
                                      child: Text(
                                        map.subject,
                                        style:
                                            context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                      ),
                                    );
                                  },
                                ).toList(),
                                onChanged: (val) {
                                  context.read<ReportIssueProvider>().setSelectedSubject(val!);
                                },
                                value: context.watch<ReportIssueProvider>().selectedSubject,
                              )
                            : const SizedBox.shrink();
                      }),
                  /*TextFormField(
                    controller: context.read<ReportIssueProvider>().subjectController,
                    decoration:  InputDecoration(
                      hintText: S.of(context).subject,
                    ),
                    validator: validateDesc,
                  ),*/
                  const Gap(16),
                  Text(
                    "message",
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  TextFormField(
                    controller: context.read<ReportIssueProvider>().messageController,
                    textInputAction: TextInputAction.newline,
                    decoration: InputDecoration(
                      hintText: S.of(context).description,
                    ),
                    maxLines: 5,
                    validator: validateDesc,
                    minLines: 5,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).attachment,
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  Consumer<ReportIssueProvider>(
                    builder: (context, value, child) {
                      return GridView.builder(
                        itemBuilder: (context, index) {
                          var file = value.files[index];
                          return index == 0
                              ? InkWell(
                                  onTap: () {
                                    context.read<ReportIssueProvider>().openDocumentSheet();
                                  },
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
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.add),
                                        const Gap(3),
                                        Text(
                                          S.of(context).addDocument,
                                          style: context.textTheme.labelMedium?.copyWith(fontSize: 10),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              : (file.extension!.toLowerCase() == "jpeg" ||
                                      file.extension!.toLowerCase() == "png" ||
                                      file.extension!.toLowerCase() == "jpg")
                                  ? Stack(
                                      children: [
                                        SizedBox(
                                          height: 115,
                                          width: 120,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(8.0),
                                            child: Image.file(
                                              File(file.path ?? ""),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: InkWell(
                                            onTap: () {
                                              context.read<ReportIssueProvider>().deleteAttachment(index);
                                            },
                                            child: const CircleAvatar(
                                              radius: 12,
                                              child: Padding(
                                                padding: EdgeInsets.all(5.0),
                                                child: AppImage.asset(AppImages.delete, color: AppColor.white),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    )
                                  : Container(
                                      height: 100,
                                      width: 95,
                                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                      decoration:
                                          BoxDecoration(borderRadius: BorderRadius.circular(12), color: AppColor.chatBackGround),
                                      child: Column(
                                        children: [
                                          Align(
                                            alignment: AlignmentDirectional.topEnd,
                                            child: InkWell(
                                              onTap: () {
                                                context.read<ReportIssueProvider>().deleteAttachment(index);
                                              },
                                              child: const CircleAvatar(
                                                radius: 12,
                                                child: Padding(
                                                  padding: EdgeInsets.all(5.0),
                                                  child: AppImage.asset(AppImages.delete, color: AppColor.white),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const Gap(3),
                                          AppImage.asset(
                                            AppImages.docsChat,
                                            fit: BoxFit.cover,
                                            color: context.colorScheme.primary,
                                            height: 30,
                                            width: 30,
                                          ),
                                          const Gap(3),
                                          Text(
                                            file.name,
                                            style: context.textTheme.labelMedium?.copyWith(fontSize: 10),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                          )
                                        ],
                                      ),
                                    );
                        },
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3, crossAxisSpacing: 6, mainAxisSpacing: 6),
                        itemCount: value.files.length,
                      );
                    },
                  ) /*SizedBox(
                          height: 100,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    context.read<ReportIssueProvider>().pickFile();
                                  },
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
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.add),
                                        const Gap(3),
                                        Text(
                                          S.of(context).addDocument,
                                          style: context.textTheme.labelMedium?.copyWith(fontSize: 10),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                const Gap(10),
                                ListView.separated(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      var file = context.read<ReportIssueProvider>().files[index];
                                      return (file.extension!.toLowerCase() == "jpeg" ||
                                              file.extension!.toLowerCase() == "png" ||
                                              file.extension!.toLowerCase() == "jpg")
                                          ? Stack(
                                              children: [
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(8.0),
                                                  child: Image.file(
                                                    File(file.path ?? ""),
                                                    fit: BoxFit.cover,
                                                    height: 96,
                                                    width: 96,
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 5,
                                                  right: 5,
                                                  child: InkWell(
                                                    onTap: () {
                                                      context.read<ReportIssueProvider>().deleteAttachment(index);
                                                    },
                                                    child: const CircleAvatar(
                                                      radius: 12,
                                                      child: Padding(
                                                        padding: EdgeInsets.all(5.0),
                                                        child: AppImage.asset(AppImages.delete, color: AppColor.white),
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            )
                                          : Container(
                                              width: 100,
                                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: AppColor.chatBackGround),
                                              child: Column(
                                                children: [
                                                  Align(
                                                    alignment: AlignmentDirectional.topEnd,
                                                    child: InkWell(
                                                      onTap: () {
                                                        context.read<ReportIssueProvider>().deleteAttachment(index);
                                                      },
                                                      child: const CircleAvatar(
                                                        radius: 12,
                                                        child: Padding(
                                                          padding: EdgeInsets.all(5.0),
                                                          child: AppImage.asset(AppImages.delete, color: AppColor.white),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const Gap(3),
                                                  AppImage.asset(
                                                    AppImages.docsChat,
                                                    fit: BoxFit.cover,
                                                    color: context.colorScheme.primary,
                                                    height: 30,
                                                    width: 30,
                                                  ),
                                                  const Gap(3),
                                                  Text(
                                                    file.name,
                                                    style: context.textTheme.labelMedium?.copyWith(fontSize: 10),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                    textAlign: TextAlign.center,
                                                  )
                                                ],
                                              ),
                                            );
                                    },
                                    separatorBuilder: (context, index) {
                                      return const Gap(10);
                                    },
                                    itemCount: context.watch<ReportIssueProvider>().files.length),
                              ],
                            ),
                          ),
                        )*/
                  ,
                  const Gap(12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ReportIssueProvider>().submitReportAnIssue();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    ),
                    child: Text(S.of(context).submitReportAnIssue,
                        style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DocumentPicker extends StatefulWidget {
  const DocumentPicker({Key? key}) : super(key: key);

  static Widget builder(BuildContext context, index) {
    return ChangeNotifierProvider(
      create: (context) => ReportIssueProvider(context, reportTypeArgs: ReportTypeArgsModel(reportToTypeId: ReportToType.none.index)),
      child: const DocumentPicker(),
    );
  }

  @override
  State<DocumentPicker> createState() => _DocumentPickerState();
}

class _DocumentPickerState extends State<DocumentPicker> {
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
                      context.read<ReportIssueProvider>().getImage(imageSource: prefix.ImageSource.gallery);
                    }),
              ),
              const Gap(20),
              Expanded(
                child: UploadDocument(
                    title: S.of(context).document,
                    image: AppImages.docsChat,
                    onTap: () {
                      context.read<ReportIssueProvider>().pickFile();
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
