import 'dart:io';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/group_info/group_info_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'group_details_provider.dart';

class GroupDetailsView extends StatefulWidget {
  const GroupDetailsView({Key? key}) : super(key: key);

  static const String routeName = "group_details_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute
        .of(context)!
        .settings
        .arguments as GroupArgument?;
    return ChangeNotifierProvider(
      create: (context) => GroupDetailsProvider(context, args),
      child: const GroupDetailsView(),
    );
  }

  @override
  State<GroupDetailsView> createState() => _GroupDetailsViewState();
}

class _GroupDetailsViewState extends State<GroupDetailsView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GroupDetailsProvider>(
      builder: (context, value, child) =>
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: context.colorScheme.background,
              image: const DecorationImage(
                  image: AssetImage(
                    AppImages.bottomBg,
                  ),
                  alignment: Alignment.bottomRight),
            ),
            child: Scaffold(
              appBar: CommonAppBar(
                title: Text(S
                    .of(context)
                    .groupDetails),
                /*actions: [
                  InkWell(onTap: () {
                    if (context
                        .read<GroupDetailsProvider>()
                        .formKey
                        .currentState!
                        .validate()) {
                      context.read<GroupDetailsProvider>().onNext(context);
                    }
                  }, child: const AppImage.asset(AppImages.addbtn, width: 40, height: 40),)
                ],*/
              ),
              bottomNavigationBar: Padding(
                padding:  EdgeInsets.only(right: 24,left: 24,bottom: context.bottomPadding,top: 8),
                child: ElevatedButton(
                  onPressed: () {
                    if (context
                        .read<GroupDetailsProvider>()
                        .formKey
                        .currentState!
                        .validate()) {
                      context.read<GroupDetailsProvider>().onNext(context);
                    }
                  },
                  child: Text("create group",style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface),),
                ),
              ),
              /*floatingActionButton: FloatingActionButton(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 20,
                onPressed: () {
                  if (context
                      .read<GroupDetailsProvider>()
                      .formKey
                      .currentState!
                      .validate()) {
                    context.read<GroupDetailsProvider>().onNext(context);
                  }
                },
                child: const AppImage.asset(AppImages.addbtn, width: 100, height: 100),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,*/
              body: SingleChildScrollView(
                child: Form(
                  key: context
                      .read<GroupDetailsProvider>()
                      .formKey,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 24,
                      right: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(30),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Text(S
                              .of(context)
                              .uploadgroupicon, style: context.textTheme.labelLarge?.copyWith(color: AppColor.textPrimary)),
                        ),
                        const Gap(10),
                        value.profileImagePath == null && value.argument!.name == Groups.Create.name
                            ? GestureDetector(
                          onTap: () {
                            value.getImage(ImagePickerSelection.Profile);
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
                                      S
                                          .of(context)
                                          .uploadPhoto,
                                      style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                            : Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (value.profileImagePath == null && value.argument!.name == Groups.Update.name) ...[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: AppImage.network(
                                  Singletons.I.environment.config.imageUrl + (value.profileImage ?? ""),
                                  fit: BoxFit.cover,
                                  radius: 8,
                                  height: 96,
                                  width: 96,
                                  placeHolder: AppImages.placeholderSquare,
                                ),
                              ),
                            ] else
                              ...[
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.file(
                                    File(value.profileImagePath ?? ""),
                                    fit: BoxFit.cover,
                                    height: 96,
                                    width: 96,
                                  ),
                                ),
                              ],
                            Padding(
                              padding: const EdgeInsets.only(left: 14),
                              child: SizedBox(
                                width: 155,
                                child: ElevatedButton(
                                    onPressed: () {
                                      value.getImage(ImagePickerSelection.Profile);
                                    },
                                    child: Text(S
                                        .of(context)
                                        .btnChangePhoto)),
                              ),
                            ),
                          ],
                        ),
                        const Gap(24),
                        TextFormField(
                          controller: value.groupNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "please enter group name";
                            }
                          },
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            label: Text(S
                                .of(context)
                                .groupName),
                          ),
                        ),
                        const Gap(24),
                        TextFormField(
                          controller: value.groupDescController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return S
                                  .of(context)
                                  .pleaseEnterGroupDescription;
                            }
                          },
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            label: Text(S
                                .of(context)
                                .groupDesc),
                          ),
                        ),
                        const Gap(24),
                        TextFormField(
                          controller: value.addressController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return S
                                  .of(context)
                                  .pleaseEnterAddress;
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            labelStyle: context.textTheme.labelLarge?.copyWith(color: AppColor.textPrimary),
                            label: Text(S
                                .of(context)
                                .decAddress),
                          ),
                        ),
                        const Gap(24),
                        OutlinedButton(
                          onPressed: () {
                            value.openMap(ImagePickerSelection.Profile);
                          },
                          style: OutlinedButton.styleFrom(backgroundColor: context.colorScheme.onPrimary),
                          child: Text(S
                              .of(context)
                              .selectAddfromMap, style: context.textTheme.titleMedium?.copyWith(color: AppColor.beige)),
                        ),
                        const Gap(24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).makingGrpPrivate(context.watch<GroupDetailsProvider>().isPrivate?"private":'public'),
                              style: context.textTheme.headlineLarge?.copyWith(color: AppColor.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            CustomSwitch(
                              onChanged: (bool value) {
                                context.read<GroupDetailsProvider>().onTapPrivateGroup();
                              },
                              value: context
                                  .watch<GroupDetailsProvider>()
                                  .isPrivate,
                              disabledThumbColor: context.colorScheme.primary,
                              disabledTrackColor: AppColor.lightCard,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
